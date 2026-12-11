# Control charting of reference-compound potency.
# Adapted from R/FunCtrlCht.R in QualSci/CtrlChart (commit f3cce35).

# Input checks ---------------------------------------------------------------

check_cc_data <- function(data) {
  if (!is.data.frame(data)) {
    stop("`data` must be a data frame with columns `Run` and `Data`.",
         call. = FALSE)
  }
  missing <- setdiff(c("Run", "Data"), names(data))
  if (length(missing) > 0) {
    stop("`data` is missing column(s): ",
         paste0("`", missing, "`", collapse = ", "), ".", call. = FALSE)
  }
  run <- data[["Run"]]
  if (!(inherits(run, "Date") || inherits(run, "POSIXct") || is.numeric(run))) {
    stop("`Run` must be a Date, date-time or number so runs can be put in ",
         "order. Convert text run IDs first, for example with as.Date().",
         call. = FALSE)
  }
  if (!is.numeric(data[["Data"]])) {
    stop("`Data` must be numeric.", call. = FALSE)
  }
  keep <- !is.na(data[["Run"]]) & !is.na(data[["Data"]])
  if (any(!keep)) {
    message("Dropped ", sum(!keep), " row(s) with a missing `Run` or `Data`.")
  }
  data <- data[keep, c("Run", "Data"), drop = FALSE]
  if (any(data[["Data"]] <= 0)) {
    stop("`Data` must be positive: potencies are analysed on the log10 scale.",
         call. = FALSE)
  }
  data <- data[order(data[["Run"]]), , drop = FALSE]
  if (length(unique(data[["Run"]])) < 2) {
    stop("At least 2 runs are needed for a control chart.", call. = FALSE)
  }
  tibble::as_tibble(data)
}

#' Choose the control-chart report for a data set
#'
#' Applies the rule used by the AGM Control Charting web tool. If every run
#' has one replicate, or more than 49% of runs have one replicate, only the
#' Individuals report is made. If every run has two or more replicates, only
#' the Replicates report is made. Otherwise both are made.
#'
#' @param data A data frame with columns `Run` (a Date, date-time or number
#'   identifying the run) and `Data` (the positive potency of the reference
#'   compound, one row per replicate).
#' @return One of `"individuals"`, `"replicates"` or `"both"`.
#' @export
#' @examples
#' cc_report_type(cc_single)
#' cc_report_type(cc_constant)
#' cc_report_type(cc_variable)
cc_report_type <- function(data) {
  data <- check_cc_data(data)
  reps <- as.vector(table(data[["Run"]]))
  if (max(reps) == 1 || mean(reps == 1) > 0.49) {
    "individuals"
  } else if (min(reps) > 1) {
    "replicates"
  } else {
    "both"
  }
}

# Control chart statistics ----------------------------------------------------

# Run qicharts2::qic() on log10 potency and return its data frame.
run_qic <- function(data, chart) {
  qicharts2::qic(
    x = data[["Run"]],
    y = log10(data[["Data"]]),
    chart = chart,
    return.data = TRUE
  )
}

# Control chart table with per-run Mean Shift flags.
#
# Center line and control limits for each run come from the chart of all
# runs, as in qicharts2 (so limits vary with the number of replicates).
# The Mean Shift flag is evaluated run by run: for run k the chart is
# recomputed from runs 1..k, and the flag is TRUE when the longest run on
# one side of the center line exceeds the maximum for the whole data set,
# or the number of crossings is below the minimum for runs 1..k. This
# replaces qicharts2's runs.signal, which marks every run once any run
# triggers it.
cc_table <- function(data, chart) {
  runs <- unique(data[["Run"]])
  full <- run_qic(data, chart)

  prefix <- lapply(seq_along(runs), function(k) {
    # qicharts2 warns on one- or two-run charts; those rows are expected.
    q <- suppressWarnings(
      run_qic(data[data[["Run"]] <= runs[k], , drop = FALSE], chart)
    )
    last <- q[nrow(q), ]
    c(
      longest.run = last$longest.run,
      n.crossings = last$n.crossings,
      n.crossings.min = last$n.crossings.min
    )
  })
  prefix <- do.call(rbind, prefix)

  longest_run <- prefix[, "longest.run"]
  longest_run[is.na(longest_run)] <- 1
  crossings <- prefix[, "n.crossings"]
  crossings[is.na(crossings)] <- 0
  crossings_min <- prefix[, "n.crossings.min"]
  longest_max <- full$longest.run.max[nrow(full)]

  value <- 10^full$y
  lcl <- 10^full$lcl
  ucl <- 10^full$ucl

  tibble::tibble(
    Run = runs,
    n = as.integer(full$y.length),
    Data = value,
    CL = 10^full$cl,
    LCL = lcl,
    UCL = ucl,
    sigma.signal = value > ucl | value < lcl,
    longest.run = as.integer(longest_run),
    longest.run.max = as.integer(longest_max),
    n.crossings = as.integer(crossings),
    n.crossings.min = as.integer(crossings_min),
    runs.signal = longest_run > longest_max | crossings < crossings_min
  )
}

# Rename the internal columns to the report names.
cc_rename <- function(tbl, value_name) {
  names(tbl) <- c(
    "Run", "n", value_name, "Center Line", "LCL", "UCL", "Outside Limits",
    "Longest Run", "Maximum Run", "Actual Crossings", "Minimum Crossings",
    "Mean Shift"
  )
  tbl
}

#' Individuals and Moving Range control charts
#'
#' Charts the first replicate of each run: an Individuals chart of potency
#' and a fold Moving Range chart. Use this when runs have a single
#' replicate of the reference compound. Calculations are on log10 potency
#' and results are back-transformed, so the moving range is a fold change.
#'
#' Each table has one row per run with the plotted value, `n`, the
#' `Center Line`, `LCL` and `UCL` (99% control limits), and two flags.
#' `Outside Limits` is TRUE when the value is outside its control limits.
#' `Mean Shift` is TRUE when, using the runs up to and including that run,
#' the longest series of points on one side of the center line
#' (`Longest Run`) exceeds `Maximum Run`, or the line crosses the center
#' line fewer than `Minimum Crossings` times (`Actual Crossings`).
#'
#' @inheritParams cc_report_type
#' @param title Text added to the chart titles.
#' @return A list with elements `IChartData` and `MRChartData` (tibbles) and
#'   `IChart` and `MRChart` (ggplot objects).
#' @seealso [cc_replicates()], [cc_msr()], [cc_report()]
#' @export
#' @examples
#' res <- cc_individuals(cc_single, "Single replicate example")
#' res$IChartData
#' res$IChart
cc_individuals <- function(data, title = "") {
  data <- check_cc_data(data)
  data <- data[!duplicated(data[["Run"]]), , drop = FALSE]

  i_tbl <- cc_table(data, "i")
  mr_tbl <- cc_table(data, "mr")

  i_chart <- cc_plot(i_tbl) +
    ggplot2::labs(title = chart_title("Individuals Chart", title),
                  y = "Potency")
  mr_chart <- cc_plot(mr_tbl) +
    ggplot2::labs(title = chart_title("Fold Moving Range Chart", title),
                  y = "Fold Moving Range")

  list(
    IChartData = cc_rename(i_tbl, "Potency"),
    IChart = i_chart,
    MRChartData = cc_rename(mr_tbl, "MR(fold)"),
    MRChart = mr_chart
  )
}

#' Xbar and S control charts
#'
#' Charts runs with replicates: an Xbar chart of the geometric mean potency
#' of each run and an S chart of the fold standard deviation within each
#' run. Control limits depend on the number of replicates in each run;
#' runs with a single replicate have no standard deviation, so their S chart
#' value and Xbar limits are `NA`. Calculations are on log10 potency and
#' results are back-transformed.
#'
#' The table columns are as described in [cc_individuals()].
#'
#' @inheritParams cc_individuals
#' @return A list with elements `XbarChartData` and `SChartData` (tibbles)
#'   and `XbarChart` and `SChart` (ggplot objects).
#' @seealso [cc_individuals()], [cc_msr()], [cc_report()]
#' @export
#' @examples
#' res <- cc_replicates(cc_constant, "Constant replicates example")
#' res$XbarChartData
#' res$XbarChart
cc_replicates <- function(data, title = "") {
  data <- check_cc_data(data)

  xbar_tbl <- cc_table(data, "xbar")
  s_tbl <- cc_table(data, "s")
  singlets <- sum(is.na(s_tbl$Data))

  xbar_chart <- cc_plot(xbar_tbl) +
    ggplot2::labs(title = chart_title("Xbar Chart", title), y = "Potency")
  s_chart <- cc_plot(s_tbl) +
    ggplot2::labs(
      title = chart_title("S Chart", title),
      y = "Fold Std. Dev.",
      subtitle = paste("*", singlets,
                       "missing values from runs with a single replicate.")
    )

  list(
    XbarChartData = cc_rename(xbar_tbl, "Geo.Mean (Potency)"),
    XbarChart = xbar_chart,
    SChartData = cc_rename(s_tbl, "Std.Dev. (fold)"),
    SChart = s_chart
  )
}

# MSR ----------------------------------------------------------------------

#' Minimum Significant Ratio over time
#'
#' Calculates, after each run, the cumulative MSR from all replicates in
#' that run and every earlier run, and the moving MSR from the replicates in
#' the last `window` runs, where MSR = 10^(2 * sqrt(2) * sd) and sd is the
#' standard deviation of log10 potency. This combines within-run and
#' between-run variability. It is not a control chart, so there are no
#' limits or flags. Values start at run number `window`.
#'
#' @inheritParams cc_individuals
#' @param window Number of runs in the moving MSR, and the minimum number of
#'   runs needed. Default 6.
#' @return A list with `MSRData`, a tibble with columns `Run`,
#'   `Cumulative MSR` and `Last <window> Runs MSR` (3 significant figures),
#'   and `MSRChart`, a ggplot object.
#' @export
#' @examples
#' res <- cc_msr(cc_constant, "Constant replicates example")
#' res$MSRData
#' res$MSRChart
cc_msr <- function(data, title = "", window = 6) {
  data <- check_cc_data(data)
  if (!is.numeric(window) || length(window) != 1 || is.na(window) ||
      window < 2 || window != round(window)) {
    stop("`window` must be a whole number of at least 2.", call. = FALSE)
  }
  runs <- unique(data[["Run"]])
  if (length(runs) < window) {
    stop("At least ", window, " runs are required to calculate MSR.",
         call. = FALSE)
  }
  logs <- log10(data[["Data"]])
  msr <- function(x) 10^(2 * sqrt(2) * stats::sd(x))
  run_index <- match(data[["Run"]], runs)

  cumulative <- vapply(seq_along(runs), function(k) {
    msr(logs[run_index <= k])
  }, numeric(1))
  moving <- vapply(seq_along(runs), function(k) {
    msr(logs[run_index <= k & run_index > k - window])
  }, numeric(1))

  keep <- seq_along(runs) >= window
  window_name <- paste0("Last ", window, " Runs MSR")
  msr_data <- tibble::tibble(
    Run = runs[keep],
    cumulative = signif(cumulative[keep], 3),
    moving = signif(moving[keep], 3)
  )
  names(msr_data) <- c("Run", "Cumulative MSR", window_name)

  plot_data <- data.frame(
    Run = rep(msr_data$Run, 2),
    MSR = c(msr_data[["Cumulative MSR"]], msr_data[[window_name]]),
    MSR_type = rep(c("Cumulative", paste0("Last ", window, " Runs")),
                   each = nrow(msr_data))
  )
  msr_chart <- ggplot2::ggplot(
    plot_data,
    ggplot2::aes(x = .data$Run, y = .data$MSR, group = .data$MSR_type,
                 color = .data$MSR_type)
  ) +
    ggplot2::geom_line() +
    ggplot2::labs(title = "MSR Chart", subtitle = title, y = "MSR", x = "Run",
                  color = "MSR_type") +
    ggplot2::theme_linedraw() +
    ggplot2::theme(legend.position = "right")

  list(MSRData = msr_data, MSRChart = msr_chart)
}

# Full report --------------------------------------------------------------

#' Control-chart report for a reference compound
#'
#' Runs the analyses that the AGM Control Charting web tool runs for a data
#' set: the report type is chosen by [cc_report_type()], and the MSR chart
#' is added when there are at least `msr_window` runs.
#'
#' @inheritParams cc_msr
#' @param msr_window Passed to [cc_msr()] as `window`.
#' @return A list with elements `type` (from [cc_report_type()]),
#'   `individuals` ([cc_individuals()] result or `NULL`), `replicates`
#'   ([cc_replicates()] result or `NULL`) and `msr` ([cc_msr()] result, or
#'   `NULL` with a message when there are too few runs).
#' @export
#' @examples
#' rep <- cc_report(cc_variable, "Variable replicates example")
#' rep$type
#' rep$replicates$XbarChart
#' rep$individuals$IChart
cc_report <- function(data, title = "", msr_window = 6) {
  data <- check_cc_data(data)
  type <- cc_report_type(data)
  n_runs <- length(unique(data[["Run"]]))
  msr <- if (n_runs >= msr_window) {
    cc_msr(data, title, msr_window)
  } else {
    message("At least ", msr_window, " runs are required to calculate MSR.")
    NULL
  }
  list(
    type = type,
    individuals = if (type %in% c("individuals", "both")) {
      cc_individuals(data, title)
    },
    replicates = if (type %in% c("replicates", "both")) {
      cc_replicates(data, title)
    },
    msr = msr
  )
}

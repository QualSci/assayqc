#' Simulate reference-compound potencies for control charting
#'
#' Generates log-normal potencies for a series of runs, for teaching and
#' testing. log10 potency is drawn from a normal distribution with mean
#' `log10(potency)` and standard deviation `log10(msr) / (2 * sqrt(2))`, so
#' that the MSR of the simulated data is `msr` (the MSR is
#' 10^(2 * sqrt(2) * sd)). Unlike [sim_msr()], it adds no extra teaching
#' spread, so it can be used to check the analysis.
#'
#' @param n_runs Number of runs.
#' @param potency True potency (positive).
#' @param msr True minimum significant ratio (greater than 1).
#' @param min_reps,max_reps Replicates per run. When they differ, each run
#'   gets a random number of replicates between them.
#' @param dates If `TRUE` (the default), runs are weekly dates starting at
#'   `start`; if `FALSE`, runs are numbered `1:n_runs`.
#' @param start First run date, used when `dates = TRUE`.
#' @return A tibble with columns `Run` and `Data`, one row per replicate.
#' @export
#' @examples
#' set.seed(1)
#' sim <- sim_ctrlchart(20, potency = 50, msr = 3, min_reps = 2, max_reps = 6)
#' head(sim)
#' cc_report_type(sim)
sim_ctrlchart <- function(n_runs, potency, msr, min_reps = 1,
                          max_reps = min_reps, dates = TRUE,
                          start = as.Date("2025-01-01")) {
  check_count(n_runs, "n_runs")
  check_count(min_reps, "min_reps")
  check_count(max_reps, "max_reps")
  check_positive(potency, "potency")
  if (!is.numeric(msr) || length(msr) != 1 || is.na(msr) || msr <= 1) {
    stop("`msr` must be a single number greater than 1.", call. = FALSE)
  }
  if (max_reps < min_reps) {
    stop("`max_reps` must be at least `min_reps`.", call. = FALSE)
  }
  run_ids <- if (isTRUE(dates)) {
    as.Date(start) + 7 * (seq_len(n_runs) - 1)
  } else {
    seq_len(n_runs)
  }
  reps <- if (max_reps > min_reps) {
    sample(min_reps:max_reps, n_runs, replace = TRUE)
  } else {
    rep(min_reps, n_runs)
  }
  sd <- log10(msr) / (2 * sqrt(2))
  tibble::tibble(
    Run = rep(run_ids, reps),
    Data = 10^stats::rnorm(sum(reps), mean = log10(potency), sd = sd)
  )
}

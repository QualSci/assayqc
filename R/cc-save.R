#' Save control-chart results to files
#'
#' Writes every table in a result from [cc_report()], [cc_individuals()],
#' [cc_replicates()] or [cc_msr()] to a CSV file and every chart to a PNG
#' file (6 x 4 in), named after the list element (for example
#' `XbarChartData.csv` and `XbarChart.png`).
#'
#' @param report A list returned by one of the `cc_` analysis functions.
#' @param dir Folder to write to. It is created if it does not exist.
#' @return The paths of the files written, invisibly.
#' @export
#' @examples
#' rep <- cc_report(cc_constant, "Example")
#' out_dir <- file.path(tempdir(), "cc-example")
#' cc_save(rep, out_dir)
#' list.files(out_dir)
#' unlink(out_dir, recursive = TRUE)
cc_save <- function(report, dir) {
  if (!is.character(dir) || length(dir) != 1 || is.na(dir) || !nzchar(dir)) {
    stop("`dir` must be a single folder path.", call. = FALSE)
  }
  items <- flatten_report(report)
  if (length(items) == 0) {
    stop("`report` must be a list returned by cc_report(), ",
         "cc_individuals(), cc_replicates() or cc_msr().", call. = FALSE)
  }
  if (!dir.exists(dir)) {
    dir.create(dir, recursive = TRUE)
  }
  paths <- character(0)
  for (name in names(items)) {
    item <- items[[name]]
    if (inherits(item, "ggplot")) {
      path <- file.path(dir, paste0(name, ".png"))
      ggplot2::ggsave(filename = path, plot = item,
                      height = 4, width = 6, units = "in")
    } else {
      path <- file.path(dir, paste0(name, ".csv"))
      utils::write.csv(item, path, row.names = FALSE)
    }
    paths <- c(paths, path)
  }
  invisible(paths)
}

# Collect the tibbles and ggplots in a (possibly nested) result list.
flatten_report <- function(x) {
  out <- list()
  if (!is.list(x) || inherits(x, "ggplot") || is.data.frame(x)) {
    return(out)
  }
  for (name in names(x)) {
    item <- x[[name]]
    if (inherits(item, "ggplot") || is.data.frame(item)) {
      out[[name]] <- item
    } else if (is.list(item)) {
      out <- c(out, flatten_report(item))
    }
  }
  out
}

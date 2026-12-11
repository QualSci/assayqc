test_that("report type follows the web-tool rule", {
  expect_equal(cc_report_type(cc_single), "individuals")
  expect_equal(cc_report_type(cc_constant), "replicates")
  expect_equal(cc_report_type(cc_variable), "both")
  half <- data.frame(Run = c(1, 2, 2, 3, 4, 4), Data = c(1, 2, 3, 4, 5, 6))
  expect_equal(cc_report_type(half), "individuals")
})

test_that("cc_report returns the parts for its type", {
  r <- suppressWarnings(cc_report(cc_variable, "V"))
  expect_equal(r$type, "both")
  expect_named(r$individuals, c("IChartData", "IChart", "MRChartData", "MRChart"))
  expect_named(r$replicates, c("XbarChartData", "XbarChart", "SChartData", "SChart"))
  expect_named(r$msr, c("MSRData", "MSRChart"))
  r1 <- cc_report(cc_constant)
  expect_null(r1$individuals)
  short <- cc_constant[cc_constant$Run <= as.Date("2023-01-29"), ]
  expect_message(r2 <- cc_report(short), "6 runs")
  expect_null(r2$msr)
})

test_that("tables have the documented columns and types", {
  x <- cc_replicates(cc_constant)$XbarChartData
  expect_named(x, c("Run", "n", "Geo.Mean (Potency)", "Center Line", "LCL",
                    "UCL", "Outside Limits", "Longest Run", "Maximum Run",
                    "Actual Crossings", "Minimum Crossings", "Mean Shift"))
  expect_s3_class(x$Run, "Date")
  expect_type(x$n, "integer")
  expect_type(x[["Mean Shift"]], "logical")
  expect_equal(nrow(x), length(unique(cc_constant$Run)))
})

test_that("individuals use the first replicate of each run", {
  i <- cc_individuals(cc_constant)$IChartData
  first <- cc_constant[!duplicated(cc_constant$Run), ]
  expect_equal(i$Potency, first$Data)
  expect_true(all(i$n == 1L))
})

test_that("runs are sorted and numeric run IDs work", {
  d <- cc_single
  d$Run <- seq_len(nrow(d))
  shuffled <- d[rev(seq_len(nrow(d))), ]
  expect_equal(cc_individuals(shuffled)$IChartData,
               cc_individuals(d)$IChartData)
})

test_that("MSR window is configurable and labelled", {
  m <- cc_msr(cc_constant, window = 4)$MSRData
  expect_named(m, c("Run", "Cumulative MSR", "Last 4 Runs MSR"))
  expect_equal(nrow(m), length(unique(cc_constant$Run)) - 3)
  expect_error(cc_msr(cc_constant, window = 1), "window")
  expect_error(cc_msr(cc_constant[1:12, ]), "6 runs")
})

test_that("inputs are checked", {
  expect_error(cc_report_type(1:3), "data frame")
  expect_error(cc_report_type(data.frame(Run = 1:3)), "Data")
  expect_error(cc_report_type(data.frame(Run = c("a", "b"), Data = 1:2)),
               "Date")
  expect_error(cc_report_type(data.frame(Run = 1:3, Data = c(1, 0, 2))),
               "positive")
  expect_error(cc_report_type(data.frame(Run = c(1, 1), Data = 1:2)),
               "2 runs")
  expect_message(
    cc_report_type(data.frame(Run = c(1, 2, 3), Data = c(1, NA, 2))),
    "Dropped 1"
  )
})

test_that("charts build and captions report flags", {
  r <- cc_replicates(cc_mean_shift)
  expect_s3_class(r$XbarChart, "ggplot")
  expect_no_error(suppressWarnings(ggplot2::ggplot_build(r$XbarChart)))
  expect_match(r$XbarChart$labels$caption, "shift in the center line")
  expect_match(cc_replicates(cc_constant)$SChart$labels$caption, "^Pass")
  expect_equal(r$XbarChart$labels$title, "Xbar Chart")
  expect_equal(cc_msr(cc_single, "A")$MSRChart$labels$subtitle, "A")
})

test_that("cc_save writes every table and chart", {
  r <- suppressWarnings(cc_report(cc_variable, "V"))
  dir <- file.path(withr::local_tempdir(), "out")
  paths <- suppressWarnings(cc_save(r, dir))
  expect_setequal(basename(paths), c(
    "IChartData.csv", "IChart.png", "MRChartData.csv", "MRChart.png",
    "XbarChartData.csv", "XbarChart.png", "SChartData.csv", "SChart.png",
    "MSRData.csv", "MSRChart.png"
  ))
  expect_true(all(file.exists(paths)))
  expect_error(cc_save(list(a = 1), dir), "report")
  expect_error(cc_save(r, ""), "dir")
})

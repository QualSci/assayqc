# Expected values come from two sources:
# * source parity: ind_charts(), xbars_charts() and msr_calc() in
#   QualSci/CtrlChart R/FunCtrlCht.R (commit f3cce35) run on the same data;
# * web-tool parity: the AGM web tool's report CSVs for the same data, in
#   QualSci/CtrlChart Reports/ (refreshed 2026-06-12).

test_that("Xbar chart matches the source code and web tool (constant reps)", {
  x <- cc_replicates(cc_constant)$XbarChartData
  expect_equal(
    unname(unlist(x[1, 3:6])),
    c(58.787314, 50.042412, 31.803936, 78.740033),
    tolerance = 1e-7
  )
  flagged <- x[x[["Outside Limits"]], ]
  expect_equal(flagged$Run, as.Date("2023-05-21"))
  expect_equal(flagged[["Geo.Mean (Potency)"]], 31.255347682325844)
  expect_false(any(x[["Mean Shift"]], na.rm = TRUE))
})

test_that("Moving Range chart matches the source code (single rep)", {
  mr <- cc_individuals(cc_single)$MRChartData
  expect_equal(
    unname(unlist(mr[5, 3:6])),
    c(1.0466182, 1.353151, 1, 2.6860137),
    tolerance = 1e-7
  )
})

test_that("Mean Shift is flagged only from the triggering run", {
  x <- cc_replicates(cc_mean_shift)$XbarChartData
  expect_equal(which(x[["Mean Shift"]]), 34:35)
  expect_equal(which(x[["Outside Limits"]]), c(23L, 25L))
  expect_equal(x[["Longest Run"]][34], 9L)
  expect_equal(x[["Maximum Run"]][34], 8L)
})

test_that("MSR matches the source code and web tool", {
  m <- cc_msr(cc_single)$MSRData
  expect_equal(m[["Cumulative MSR"]][1:3], c(1.69, 1.62, 1.74))
  expect_equal(m[["Last 6 Runs MSR"]][1:3], c(1.69, 1.64, 1.7))
  v <- cc_msr(cc_variable)$MSRData
  expect_equal(v[["Cumulative MSR"]][1:3], c(3.31, 3.28, 3.28))
  expect_equal(v[["Last 6 Runs MSR"]][1:3], c(3.31, 3.57, 3.82))
})

test_that("limits vary with replicates, as in the web tool (variable reps)", {
  r <- cc_replicates(cc_variable)
  x <- r$XbarChartData
  expect_equal(x$LCL[1:3], c(28.039853166900997, 31.85168216913191,
                             19.074938446176468), tolerance = 1e-9)
  expect_equal(x$UCL[1:3], c(94.71422744072615, 83.3793648998604,
                             139.2283932002292), tolerance = 1e-9)
  expect_true(is.na(x$LCL[7]))
  s <- r$SChartData
  expect_equal(s$UCL[1:3], c(2.3328612826550965, 2.0881765087428885,
                             3.3909074712602187), tolerance = 1e-9)
  expect_true(is.na(s[["Std.Dev. (fold)"]][7]))
})

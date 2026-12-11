test_that("sim_ctrlchart has the requested shape", {
  withr::local_seed(1)
  s <- sim_ctrlchart(10, potency = 50, msr = 3, min_reps = 2, max_reps = 4)
  expect_named(s, c("Run", "Data"))
  expect_s3_class(s$Run, "Date")
  expect_equal(length(unique(s$Run)), 10)
  reps <- as.vector(table(s$Run))
  expect_true(all(reps >= 2 & reps <= 4))
  n <- sim_ctrlchart(5, 10, 3, dates = FALSE)
  expect_equal(n$Run, 1:5)
})

test_that("sim_ctrlchart reproduces the requested MSR and potency", {
  withr::local_seed(42)
  s <- sim_ctrlchart(400, potency = 50, msr = 3, min_reps = 5)
  msr <- 10^(2 * sqrt(2) * stats::sd(log10(s$Data)))
  expect_equal(msr, 3, tolerance = 0.05)
  expect_equal(10^mean(log10(s$Data)), 50, tolerance = 0.02)
})

test_that("sim_ctrlchart checks its inputs", {
  expect_error(sim_ctrlchart(0, 50, 3), "n_runs")
  expect_error(sim_ctrlchart(5, -1, 3), "potency")
  expect_error(sim_ctrlchart(5, 50, 1), "msr")
  expect_error(sim_ctrlchart(5, 50, 3, min_reps = 3, max_reps = 2), "max_reps")
})

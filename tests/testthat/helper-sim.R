# Test-only generators with the exact error SD implied by the statistic
# (MSD = 2 * sqrt(2) * s, MSR = 10^(2 * sqrt(2) * s)), without the extra
# sqrt(2) teaching spread used by sim_msd() and sim_msr(). Used to check
# that the analysis recovers a known MSD or MSR.
exact_msd_data <- function(n, msd) {
  truth <- stats::runif(n, -20, 120)
  s <- msd / (2 * sqrt(2))
  tibble::tibble(Sample = seq_len(n),
                 Exp1 = truth + stats::rnorm(n, 0, s),
                 Exp2 = truth + stats::rnorm(n, 0, s))
}

exact_msr_data <- function(n, msr) {
  truth <- stats::runif(n, -3, 3)
  s <- log10(msr) / (2 * sqrt(2))
  tibble::tibble(Sample = seq_len(n),
                 Exp1 = 10^(truth + stats::rnorm(n, 0, s)),
                 Exp2 = 10^(truth + stats::rnorm(n, 0, s)))
}

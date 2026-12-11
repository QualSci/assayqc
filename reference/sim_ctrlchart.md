# Simulate reference-compound potencies for control charting

Generates log-normal potencies for a series of runs, for teaching and
testing. log10 potency is drawn from a normal distribution with mean
`log10(potency)` and standard deviation `log10(msr) / (2 * sqrt(2))`, so
that the MSR of the simulated data is `msr` (the MSR is 10^(2 \* sqrt(2)
\* sd)). Unlike
[`sim_msr()`](https://qualsci.github.io/assayqc/reference/sim_msr.md),
it adds no extra teaching spread, so it can be used to check the
analysis.

## Usage

``` r
sim_ctrlchart(
  n_runs,
  potency,
  msr,
  min_reps = 1,
  max_reps = min_reps,
  dates = TRUE,
  start = as.Date("2025-01-01")
)
```

## Arguments

- n_runs:

  Number of runs.

- potency:

  True potency (positive).

- msr:

  True minimum significant ratio (greater than 1).

- min_reps, max_reps:

  Replicates per run. When they differ, each run gets a random number of
  replicates between them.

- dates:

  If `TRUE` (the default), runs are weekly dates starting at `start`; if
  `FALSE`, runs are numbered `1:n_runs`.

- start:

  First run date, used when `dates = TRUE`.

## Value

A tibble with columns `Run` and `Data`, one row per replicate.

## Examples

``` r
set.seed(1)
sim <- sim_ctrlchart(20, potency = 50, msr = 3, min_reps = 2, max_reps = 6)
head(sim)
#> # A tibble: 6 × 2
#>   Run         Data
#>   <date>     <dbl>
#> 1 2025-01-01  77.4
#> 2 2025-01-01  49.1
#> 3 2025-01-08  49.7
#> 4 2025-01-08  72.1
#> 5 2025-01-08  68.8
#> 6 2025-01-08  63.0
cc_report_type(sim)
#> [1] "replicates"
```

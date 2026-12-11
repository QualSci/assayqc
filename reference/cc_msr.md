# Minimum Significant Ratio over time

Calculates, after each run, the cumulative MSR from all replicates in
that run and every earlier run, and the moving MSR from the replicates
in the last `window` runs, where MSR = 10^(2 \* sqrt(2) \* sd) and sd is
the standard deviation of log10 potency. This combines within-run and
between-run variability. It is not a control chart, so there are no
limits or flags. Values start at run number `window`.

## Usage

``` r
cc_msr(data, title = "", window = 6)
```

## Arguments

- data:

  A data frame with columns `Run` (a Date, date-time or number
  identifying the run) and `Data` (the positive potency of the reference
  compound, one row per replicate).

- title:

  Text added to the chart titles.

- window:

  Number of runs in the moving MSR, and the minimum number of runs
  needed. Default 6.

## Value

A list with `MSRData`, a tibble with columns `Run`, `Cumulative MSR` and
`Last <window> Runs MSR` (3 significant figures), and `MSRChart`, a
ggplot object.

## Examples

``` r
res <- cc_msr(cc_constant, "Constant replicates example")
res$MSRData
#> # A tibble: 35 × 3
#>    Run        `Cumulative MSR` `Last 6 Runs MSR`
#>    <date>                <dbl>             <dbl>
#>  1 2023-02-05             2.73              2.73
#>  2 2023-02-12             2.67              2.75
#>  3 2023-02-19             2.61              2.64
#>  4 2023-02-26             2.56              2.6 
#>  5 2023-03-05             2.73              2.88
#>  6 2023-03-12             2.86              3.01
#>  7 2023-03-19             2.79              2.89
#>  8 2023-03-26             2.83              3.03
#>  9 2023-04-02             2.81              3.09
#> 10 2023-04-09             2.84              3.29
#> # ℹ 25 more rows
res$MSRChart
```

# Xbar and S control charts

Charts runs with replicates: an Xbar chart of the geometric mean potency
of each run and an S chart of the fold standard deviation within each
run. Control limits depend on the number of replicates in each run; runs
with a single replicate have no standard deviation, so their S chart
value and Xbar limits are `NA`. Calculations are on log10 potency and
results are back-transformed.

## Usage

``` r
cc_replicates(data, title = "")
```

## Arguments

- data:

  A data frame with columns `Run` (a Date, date-time or number
  identifying the run) and `Data` (the positive potency of the reference
  compound, one row per replicate).

- title:

  Text added to the chart titles.

## Value

A list with elements `XbarChartData` and `SChartData` (tibbles) and
`XbarChart` and `SChart` (ggplot objects).

## Details

The table columns are as described in
[`cc_individuals()`](https://qualsci.github.io/assayqc/reference/cc_individuals.md).

## See also

[`cc_individuals()`](https://qualsci.github.io/assayqc/reference/cc_individuals.md),
[`cc_msr()`](https://qualsci.github.io/assayqc/reference/cc_msr.md),
[`cc_report()`](https://qualsci.github.io/assayqc/reference/cc_report.md)

## Examples

``` r
res <- cc_replicates(cc_constant, "Constant replicates example")
res$XbarChartData
#> # A tibble: 40 × 12
#>    Run            n `Geo.Mean (Potency)` `Center Line`   LCL   UCL
#>    <date>     <int>                <dbl>         <dbl> <dbl> <dbl>
#>  1 2023-01-01     6                 58.8          50.0  31.8  78.7
#>  2 2023-01-08     6                 39.7          50.0  31.8  78.7
#>  3 2023-01-15     6                 53.4          50.0  31.8  78.7
#>  4 2023-01-22     6                 47.7          50.0  31.8  78.7
#>  5 2023-01-29     6                 64.5          50.0  31.8  78.7
#>  6 2023-02-05     6                 48.2          50.0  31.8  78.7
#>  7 2023-02-12     6                 61.3          50.0  31.8  78.7
#>  8 2023-02-19     6                 51.3          50.0  31.8  78.7
#>  9 2023-02-26     6                 60.1          50.0  31.8  78.7
#> 10 2023-03-05     6                 42.2          50.0  31.8  78.7
#> # ℹ 30 more rows
#> # ℹ 6 more variables: `Outside Limits` <lgl>, `Longest Run` <int>,
#> #   `Maximum Run` <int>, `Actual Crossings` <int>, `Minimum Crossings` <int>,
#> #   `Mean Shift` <lgl>
res$XbarChart
```

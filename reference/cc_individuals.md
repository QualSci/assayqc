# Individuals and Moving Range control charts

Charts the first replicate of each run: an Individuals chart of potency
and a fold Moving Range chart. Use this when runs have a single
replicate of the reference compound. Calculations are on log10 potency
and results are back-transformed, so the moving range is a fold change.

## Usage

``` r
cc_individuals(data, title = "")
```

## Arguments

- data:

  A data frame with columns `Run` (a Date, date-time or number
  identifying the run) and `Data` (the positive potency of the reference
  compound, one row per replicate).

- title:

  Text added to the chart titles.

## Value

A list with elements `IChartData` and `MRChartData` (tibbles) and
`IChart` and `MRChart` (ggplot objects).

## Details

Each table has one row per run with the plotted value, `n`, the
`Center Line`, `LCL` and `UCL` (99% control limits), and two flags.
`Outside Limits` is TRUE when the value is outside its control limits.
`Mean Shift` is TRUE when, using the runs up to and including that run,
the longest series of points on one side of the center line
(`Longest Run`) exceeds `Maximum Run`, or the line crosses the center
line fewer than `Minimum Crossings` times (`Actual Crossings`).

## See also

[`cc_replicates()`](https://qualsci.github.io/assayqc/reference/cc_replicates.md),
[`cc_msr()`](https://qualsci.github.io/assayqc/reference/cc_msr.md),
[`cc_report()`](https://qualsci.github.io/assayqc/reference/cc_report.md)

## Examples

``` r
res <- cc_individuals(cc_single, "Single replicate example")
res$IChartData
#> # A tibble: 40 × 12
#>    Run            n Potency `Center Line`   LCL   UCL `Outside Limits`
#>    <date>     <int>   <dbl>         <dbl> <dbl> <dbl> <lgl>           
#>  1 2023-01-01     1    42.4          54.4  24.3  122. FALSE           
#>  2 2023-01-08     1    64.5          54.4  24.3  122. FALSE           
#>  3 2023-01-15     1    54.0          54.4  24.3  122. FALSE           
#>  4 2023-01-22     1    42.1          54.4  24.3  122. FALSE           
#>  5 2023-01-29     1    40.2          54.4  24.3  122. FALSE           
#>  6 2023-02-05     1    52.2          54.4  24.3  122. FALSE           
#>  7 2023-02-12     1    46.7          54.4  24.3  122. FALSE           
#>  8 2023-02-19     1    67.1          54.4  24.3  122. FALSE           
#>  9 2023-02-26     1    51.1          54.4  24.3  122. FALSE           
#> 10 2023-03-05     1    31.2          54.4  24.3  122. FALSE           
#> # ℹ 30 more rows
#> # ℹ 5 more variables: `Longest Run` <int>, `Maximum Run` <int>,
#> #   `Actual Crossings` <int>, `Minimum Crossings` <int>, `Mean Shift` <lgl>
res$IChart
```

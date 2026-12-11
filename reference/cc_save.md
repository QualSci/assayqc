# Save control-chart results to files

Writes every table in a result from
[`cc_report()`](https://qualsci.github.io/assayqc/reference/cc_report.md),
[`cc_individuals()`](https://qualsci.github.io/assayqc/reference/cc_individuals.md),
[`cc_replicates()`](https://qualsci.github.io/assayqc/reference/cc_replicates.md)
or [`cc_msr()`](https://qualsci.github.io/assayqc/reference/cc_msr.md)
to a CSV file and every chart to a PNG file (6 x 4 in), named after the
list element (for example `XbarChartData.csv` and `XbarChart.png`).

## Usage

``` r
cc_save(report, dir)
```

## Arguments

- report:

  A list returned by one of the `cc_` analysis functions.

- dir:

  Folder to write to. It is created if it does not exist.

## Value

The paths of the files written, invisibly.

## Examples

``` r
rep <- cc_report(cc_constant, "Example")
out_dir <- file.path(tempdir(), "cc-example")
cc_save(rep, out_dir)
list.files(out_dir)
#> [1] "MSRChart.png"      "MSRData.csv"       "SChart.png"       
#> [4] "SChartData.csv"    "XbarChart.png"     "XbarChartData.csv"
unlink(out_dir, recursive = TRUE)
```

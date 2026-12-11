# Control-chart report for a reference compound

Runs the analyses that the AGM Control Charting web tool runs for a data
set: the report type is chosen by
[`cc_report_type()`](https://qualsci.github.io/assayqc/reference/cc_report_type.md),
and the MSR chart is added when there are at least `msr_window` runs.

## Usage

``` r
cc_report(data, title = "", msr_window = 6)
```

## Arguments

- data:

  A data frame with columns `Run` (a Date, date-time or number
  identifying the run) and `Data` (the positive potency of the reference
  compound, one row per replicate).

- title:

  Text added to the chart titles.

- msr_window:

  Passed to
  [`cc_msr()`](https://qualsci.github.io/assayqc/reference/cc_msr.md) as
  `window`.

## Value

A list with elements `type` (from
[`cc_report_type()`](https://qualsci.github.io/assayqc/reference/cc_report_type.md)),
`individuals`
([`cc_individuals()`](https://qualsci.github.io/assayqc/reference/cc_individuals.md)
result or `NULL`), `replicates`
([`cc_replicates()`](https://qualsci.github.io/assayqc/reference/cc_replicates.md)
result or `NULL`) and `msr`
([`cc_msr()`](https://qualsci.github.io/assayqc/reference/cc_msr.md)
result, or `NULL` with a message when there are too few runs).

## Examples

``` r
rep <- cc_report(cc_variable, "Variable replicates example")
rep$type
#> [1] "both"
rep$replicates$XbarChart

rep$individuals$IChart
```

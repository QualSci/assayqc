# Choose the control-chart report for a data set

Applies the rule used by the AGM Control Charting web tool. If every run
has one replicate, or more than 49% of runs have one replicate, only the
Individuals report is made. If every run has two or more replicates,
only the Replicates report is made. Otherwise both are made.

## Usage

``` r
cc_report_type(data)
```

## Arguments

- data:

  A data frame with columns `Run` (a Date, date-time or number
  identifying the run) and `Data` (the positive potency of the reference
  compound, one row per replicate).

## Value

One of `"individuals"`, `"replicates"` or `"both"`.

## Examples

``` r
cc_report_type(cc_single)
#> [1] "individuals"
cc_report_type(cc_constant)
#> [1] "replicates"
cc_report_type(cc_variable)
#> [1] "both"
```

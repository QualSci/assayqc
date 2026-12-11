# Example reference-compound potency data for control charting

Simulated potencies of a reference compound (true potency about 50,
assay MSR about 3) over weekly runs. These are the data sets used in the
Control Charting explanation for the NIH Assay Guidance Manual web tool.

## Usage

``` r
cc_constant

cc_single

cc_variable

cc_mean_shift
```

## Format

A tibble with columns `Run` (Date) and `Data` (potency), one row per
replicate.

An object of class `tbl_df` (inherits from `tbl`, `data.frame`) with 40
rows and 2 columns.

An object of class `tbl_df` (inherits from `tbl`, `data.frame`) with 136
rows and 2 columns.

An object of class `tbl_df` (inherits from `tbl`, `data.frame`) with 105
rows and 2 columns.

## Source

Simulated; QualSci/CtrlChart repository.

## Details

- `cc_constant`: 40 runs with 6 replicates each (Replicates report). Run
  2023-05-21 falls just below the Xbar lower control limit.

- `cc_single`: 40 runs with 1 replicate each (Individuals report).

- `cc_variable`: 40 runs with 1 to 6 replicates (both reports).

- `cc_mean_shift`: 35 runs with 3 replicates each, whose mean shifts
  part-way through, to trigger the Mean Shift flag.

## Examples

``` r
cc_report_type(cc_constant)
#> [1] "replicates"
cc_report_type(cc_single)
#> [1] "individuals"
cc_report_type(cc_variable)
#> [1] "both"
```

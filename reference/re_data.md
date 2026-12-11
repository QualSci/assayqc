# Example Replicate-Experiment data

Simulated results for a set of samples tested in two independent runs.
These are the data sets used in the Replicate-Experiment explanation for
the NIH Assay Guidance Manual web tool.

## Usage

``` r
re_efficacy

re_efficacy_cv

re_potency

re_potency_few

re_potency_few_rep

re_potency_shift
```

## Format

A tibble with columns `Sample` (character ID), `Exp1` and `Exp2`
(results from runs 1 and 2), one row per sample.

An object of class `tbl_df` (inherits from `tbl`, `data.frame`) with 320
rows and 3 columns.

An object of class `tbl_df` (inherits from `tbl`, `data.frame`) with 32
rows and 3 columns.

An object of class `tbl_df` (inherits from `tbl`, `data.frame`) with 5
rows and 3 columns.

An object of class `tbl_df` (inherits from `tbl`, `data.frame`) with 30
rows and 3 columns.

An object of class `tbl_df` (inherits from `tbl`, `data.frame`) with 32
rows and 3 columns.

## Source

Simulated; QualSci/Replicate-Experiment repository.

## Details

- `re_efficacy`: 320 samples, efficacy with constant SD (MSD about 20).

- `re_efficacy_cv`: 320 samples, efficacy with constant CV (10%).

- `re_potency`: 32 samples, potency (MSR about 3).

- `re_potency_few`: 5 samples, potency, too few for a reliable MSR.

- `re_potency_few_rep`: the 5 samples of `re_potency_few` each tested 6
  times (30 rows).

- `re_potency_shift`: 32 samples, potency with run 2 about 2-fold higher
  than run 1.

## Examples

``` r
repexp_potency(re_potency)$Stats
#> Note: toExclude column not found. Adding to DataFrame.
#> Note: asControl column not found. Adding to DataFrame.
#> # A tibble: 1 × 8
#>       n MeanRatio   MSR   LRL   URL   LLA   ULA     r
#>   <int>     <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl>
#> 1    32      1.06  2.53 0.898  1.25  0.42  2.68 0.991
repexp_efficacy(re_efficacy)$Stats
#> Note: toExclude column not found. Adding to DataFrame.
#> Note: asControl column not found. Adding to DataFrame.
#> # A tibble: 1 × 8
#>       n MeanDiff   MSD   LDL   UDL   LLA   ULA     r
#>   <int>    <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl>
#> 1   320  -0.0018  21.1 -1.16  1.16 -21.1  21.1 0.969
```

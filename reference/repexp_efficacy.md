# Analyse an efficacy Replicate-Experiment

Analyses efficacy results (for example percent activity) from a sample
set tested in two independent runs. Computes the differences between
runs, the summary statistics from
[`repexp_stats()`](https://qualsci.github.io/assayqc/reference/repexp_stats.md),
the MSD expected when each sample is tested 1 to 6 times, and flags
sample pairs whose difference lies outside the limits of agreement.

## Usage

``` r
repexp_efficacy(df)
```

## Arguments

- df:

  A data frame with one row per sample and columns `Sample` (the sample
  ID), `Exp1` and `Exp2` (the results from the two runs). Optional
  logical columns `toExclude` and `asControl` mark samples to show as
  excluded or as controls; if they are missing they are added as `NA`,
  with a message.

## Value

A list with elements:

- `Data`: the input with columns `Mean`, `Difference`, `Outlier`
  (outside the limits of agreement), `Label` (the sample ID for
  outliers, otherwise `NA`) and `Class` (`"Excluded"`, `"Control"`,
  `"Outlier"` or `NA`) added, values rounded to 3 significant digits.

- `Stats`: the one-row summary from
  [`repexp_stats()`](https://qualsci.github.io/assayqc/reference/repexp_stats.md),
  rounded to 3 significant digits.

- `MSx_Tbl`: a one-row tibble of the MSD for the mean of N = 1 to 6
  replicate tests, \\MSD / \sqrt{N}\\.

- `MDPlot`: the mean-difference plot, see
  [`plot_mean_difference()`](https://qualsci.github.io/assayqc/reference/plot_mean_difference.md).

- `CorrPlot`: the run-versus-run plot, see
  [`plot_correlation()`](https://qualsci.github.io/assayqc/reference/plot_correlation.md).

## See also

[`repexp_potency()`](https://qualsci.github.io/assayqc/reference/repexp_potency.md)
for potency data,
[`repexp_save()`](https://qualsci.github.io/assayqc/reference/repexp_save.md)
to write the results to files.

## Examples

``` r
set.seed(1)
eff <- sim_msd(32, msd = 20)
res <- repexp_efficacy(eff)
#> Note: toExclude column not found. Adding to DataFrame.
#> Note: asControl column not found. Adding to DataFrame.
res$Stats
#> # A tibble: 1 × 8
#>       n MeanDiff   MSD   LDL   UDL   LLA   ULA     r
#>   <int>    <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl>
#> 1    32    0.208  23.3 -3.99  4.41 -23.1  23.5 0.955
res$MSx_Tbl
#> # A tibble: 1 × 6
#>   `N = 1` `N = 2` `N = 3` `N = 4` `N = 5` `N = 6`
#>     <dbl>   <dbl>   <dbl>   <dbl>   <dbl>   <dbl>
#> 1    23.3    16.5    13.5    11.6    10.4    9.51
```

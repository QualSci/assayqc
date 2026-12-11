# Analyse a potency Replicate-Experiment

Analyses potency results (for example IC50 or EC50 values on the linear
scale) from a sample set tested in two independent runs. Potencies are
log-normal, so the analysis is done on log10 values and the results are
converted back: differences become ratios, the MSD becomes the minimum
significant ratio (MSR), and the arithmetic mean becomes the geometric
mean.

## Usage

``` r
repexp_potency(df)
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

- `Data`: the input with columns `GeometricMean`, `Ratio`
  (`Exp1 / Exp2`), `Outlier`, `Label` and `Class` (`"Excluded"`,
  `"Control"`, `"Outside LsA"` or `NA`) added, values rounded to 3
  significant digits.

- `Stats`: a one-row tibble with `n`, `MeanRatio`, `MSR`, `LRL` and
  `URL` (lower and upper ratio limits), `LLA` and `ULA` (limits of
  agreement) and `r`, rounded to 3 significant digits.

- `MSx_Tbl`: a one-row tibble of the MSR for the geometric mean of N = 1
  to 6 replicate tests, \\10^{\log\_{10}(MSR)/\sqrt{N}}\\.

- `MDPlot`: the ratio-versus-geometric-mean plot, see
  [`plot_mean_ratio()`](https://qualsci.github.io/assayqc/reference/plot_mean_ratio.md).

- `CorrPlot`: the run-versus-run plot on log10 axes, see
  [`plot_correlation()`](https://qualsci.github.io/assayqc/reference/plot_correlation.md).

## Details

If potencies are already on a log scale (for example pIC50), use
[`repexp_efficacy()`](https://qualsci.github.io/assayqc/reference/repexp_efficacy.md)
instead.

## See also

[`repexp_efficacy()`](https://qualsci.github.io/assayqc/reference/repexp_efficacy.md)
for efficacy data,
[`repexp_save()`](https://qualsci.github.io/assayqc/reference/repexp_save.md)
to write the results to files.

## Examples

``` r
set.seed(1)
pot <- sim_msr(32, msr = 3)
res <- repexp_potency(pot)
#> Note: toExclude column not found. Adding to DataFrame.
#> Note: asControl column not found. Adding to DataFrame.
res$Stats
#> # A tibble: 1 × 8
#>       n MeanRatio   MSR   LRL   URL   LLA   ULA     r
#>   <int>     <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl>
#> 1    32      1.01   3.6 0.803  1.27 0.281  3.64 0.985
res$MSx_Tbl
#> # A tibble: 1 × 6
#>   `N = 1` `N = 2` `N = 3` `N = 4` `N = 5` `N = 6`
#>     <dbl>   <dbl>   <dbl>   <dbl>   <dbl>   <dbl>
#> 1     3.6    2.47    2.09     1.9    1.77    1.69
```

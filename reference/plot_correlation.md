# Run-versus-run correlation plot

Plots `Exp1` against `Exp2` with a linear fit (dashed, with its
confidence band) and the line of identity, and shows the Spearman
correlation in the subtitle. Outliers are labelled with their sample ID.

## Usage

``` r
plot_correlation(data, stats)
```

## Arguments

- data:

  The `Data` element returned by
  [`repexp_efficacy()`](https://qualsci.github.io/assayqc/reference/repexp_efficacy.md)
  or
  [`repexp_potency()`](https://qualsci.github.io/assayqc/reference/repexp_potency.md).

- stats:

  The `Stats` element returned by the same function.

## Value

A ggplot object.

## Details

[`repexp_potency()`](https://qualsci.github.io/assayqc/reference/repexp_potency.md)
adds log10 axes to this plot for potency data.

## Examples

``` r
set.seed(1)
res <- repexp_efficacy(sim_msd(32, msd = 20))
#> Note: toExclude column not found. Adding to DataFrame.
#> Note: asControl column not found. Adding to DataFrame.
plot_correlation(res$Data, res$Stats)
```

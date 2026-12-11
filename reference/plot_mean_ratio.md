# Ratio versus geometric mean plot for potency data

Draws the ratio between runs against their geometric mean on log10 axes,
with the mean ratio, the ratio limits and the limits of agreement.
Points outside the limits of agreement are drawn as open circles and
labelled with their sample ID; other points are open squares.

## Usage

``` r
plot_mean_ratio(data, stats)
```

## Arguments

- data:

  The `Data` element returned by
  [`repexp_potency()`](https://qualsci.github.io/assayqc/reference/repexp_potency.md).

- stats:

  The `Stats` element returned by
  [`repexp_potency()`](https://qualsci.github.io/assayqc/reference/repexp_potency.md).

## Value

A ggplot object.

## Examples

``` r
set.seed(1)
res <- repexp_potency(sim_msr(32, msr = 3))
#> Note: toExclude column not found. Adding to DataFrame.
#> Note: asControl column not found. Adding to DataFrame.
plot_mean_ratio(res$Data, res$Stats)
```

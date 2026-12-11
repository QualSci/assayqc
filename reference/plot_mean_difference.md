# Mean-difference plot for efficacy data

Draws a Bland-Altman style plot of the difference between runs against
their mean, with the mean difference, the difference limits and the
limits of agreement. Points outside the limits of agreement are drawn as
open circles and labelled with their sample ID; other points are open
squares.

## Usage

``` r
plot_mean_difference(data, stats)
```

## Arguments

- data:

  The `Data` element returned by
  [`repexp_efficacy()`](https://qualsci.github.io/assayqc/reference/repexp_efficacy.md).

- stats:

  The `Stats` element returned by
  [`repexp_efficacy()`](https://qualsci.github.io/assayqc/reference/repexp_efficacy.md).

## Value

A ggplot object.

## Examples

``` r
set.seed(1)
res <- repexp_efficacy(sim_msd(32, msd = 20))
#> Note: toExclude column not found. Adding to DataFrame.
#> Note: asControl column not found. Adding to DataFrame.
plot_mean_difference(res$Data, res$Stats)
```

# Replicate-Experiment summary statistics

Computes the summary statistics of a Replicate-Experiment from the
differences between two runs. For potency data, pass log10 values: the
results are then on the log10 scale. Most users want
[`repexp_efficacy()`](https://qualsci.github.io/assayqc/reference/repexp_efficacy.md)
or
[`repexp_potency()`](https://qualsci.github.io/assayqc/reference/repexp_potency.md),
which call this function and return the results on the reporting scale.

## Usage

``` r
repexp_stats(df)
```

## Arguments

- df:

  A data frame with numeric columns `Exp1`, `Exp2` and `Difference`
  (`Exp1 - Exp2`).

## Value

A one-row tibble with columns `n`, `MeanDiff`, `MSD`, `LDL`, `UDL`,
`LLA`, `ULA` and `r`, unrounded.

## Details

With \\d\\ the differences `Exp1 - Exp2`, \\n\\ samples and \\t =
t\_{0.975, n-1}\\:

- `MeanDiff` is \\\bar{d}\\.

- `MSD`, the minimum significant difference, is \\2\\sd(d)\\.

- `LDL` and `UDL`, the lower and upper difference limits, form the 95%
  confidence interval for the mean difference, \\\bar{d} \pm
  t\\sd(d)/\sqrt{n}\\.

- `LLA` and `ULA`, the lower and upper limits of agreement, are
  \\\bar{d} \pm 2\\sd(d)\\.

- `r` is the Spearman rank correlation between `Exp1` and `Exp2`.

## References

Iversen PW, Beck B, Chen YF, et al. (2012). HTS Assay Validation. In:
Markossian S, et al., editors. *Assay Guidance Manual*. Bethesda (MD):
Eli Lilly & Company and the National Center for Advancing Translational
Sciences. <https://www.ncbi.nlm.nih.gov/books/NBK83783/>

## Examples

``` r
set.seed(1)
eff <- sim_msd(32, msd = 20)
eff$Difference <- eff$Exp1 - eff$Exp2
repexp_stats(eff)
#> # A tibble: 1 × 8
#>       n MeanDiff   MSD   LDL   UDL   LLA   ULA     r
#>   <int>    <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl>
#> 1    32    0.208  23.3 -3.99  4.41 -23.1  23.5 0.955
```

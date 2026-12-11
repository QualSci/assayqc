# Simulate potency data for teaching

Generates paired potency results (for example IC50 or EC50 values) for a
Replicate-Experiment study. True log10 potencies are uniform between -3
and 3, and each run adds normal error on the log10 scale.

## Usage

``` r
sim_msr(n, msr, shift = 1)
```

## Arguments

- n:

  Number of samples.

- msr:

  Population minimum significant ratio, greater than 1.

- shift:

  Fold shift applied to every `Exp2` value, to simulate a systematic
  difference between runs. `1` means no shift.

## Value

A tibble with columns `Sample` (random 7-digit integer ID), `Exp1` and
`Exp2` (potencies on the linear scale).

## Details

`msr` is the population MSR. The within-run standard deviation on the
log10 scale is \\s = \log\_{10}(MSR) / 2\\, not the \\\log\_{10}(MSR) /
(2\sqrt{2})\\ implied by \\MSR = 10^{2\sqrt{2}s}\\. The extra
\\\sqrt{2}\\ is the additional variability expected in one specific
Replicate-Experiment (n samples tested in 2 independent runs), so the
data sets look like real studies. As a result,
[`repexp_potency()`](https://qualsci.github.io/assayqc/reference/repexp_potency.md)
on a large simulated set gives an MSR of about \\MSR^{\sqrt{2}}\\. This
matches `msr_data()` in the source code, written for teaching data sets.

Because of this extra spread, use `sim_msr()` for teaching and examples,
not to check that an analysis recovers a known MSR. The package's own
tests use a separate generator without the \\\sqrt{2}\\ term.

## See also

[`repexp_potency()`](https://qualsci.github.io/assayqc/reference/repexp_potency.md)
to analyse the result.

## Examples

``` r
set.seed(1)
pot <- sim_msr(32, msr = 3)
head(pot)
#> # A tibble: 6 × 3
#>    Sample     Exp1      Exp2
#>     <int>    <dbl>     <dbl>
#> 1 1856017 700.     894.     
#> 2 2343337   0.980    0.681  
#> 3 5835078   0.589    0.748  
#> 4 5732494   0.0210   0.00476
#> 5 7841048  46.8     40.6    
#> 6 8168484   0.948    0.448  
```

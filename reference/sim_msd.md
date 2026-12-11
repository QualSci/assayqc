# Simulate efficacy data

Generates paired efficacy results (for example percent activity) for a
Replicate-Experiment study, with normal within-run error.

## Usage

``` r
sim_msd(n, msd, shift = 0)

sim_msd_inactive(n, msd, shift = 0)

sim_msd_active(n, msd, shift = 0)
```

## Arguments

- n:

  Number of samples.

- msd:

  Population minimum significant difference, in the units of the
  efficacy result.

- shift:

  Amount added to every `Exp2` value, to simulate a systematic
  difference between runs.

## Value

A tibble with columns `Sample` (random 7-digit integer ID), `Exp1` and
`Exp2`.

## Details

- `sim_msd()` draws true values across the whole range, -20 to 120. Its
  within-run standard deviation is \\s = MSD / 2\\, which adds the extra
  \\\sqrt{2}\\ variability expected in one specific Replicate-Experiment
  (n samples tested in 2 independent runs), for teaching data sets.
  [`repexp_efficacy()`](https://qualsci.github.io/assayqc/reference/repexp_efficacy.md)
  on a large simulated set gives an MSD of about \\\sqrt{2} \times
  MSD\\.

- `sim_msd_inactive()` draws inactive samples, -20 to 20, and
  `sim_msd_active()` draws active samples, 50 to 120. Their within-run
  standard deviation is \\s = MSD / (2\sqrt{2})\\, from \\MSD =
  2\sqrt{2}s\\, so the simulated MSD matches `msd`.

These match `msd_data()`, `msd_inact()` and `msd_act()` in the source
code.

Because of its extra spread, use `sim_msd()` for teaching and examples,
not to check that an analysis recovers a known MSD. The package's own
tests use a separate generator without the \\\sqrt{2}\\ term.

## See also

[`sim_msd_cv()`](https://qualsci.github.io/assayqc/reference/sim_msd_cv.md)
for error proportional to the response,
[`repexp_efficacy()`](https://qualsci.github.io/assayqc/reference/repexp_efficacy.md)
to analyse the result.

## Examples

``` r
set.seed(1)
eff <- sim_msd(32, msd = 20)
head(eff)
#> # A tibble: 6 × 3
#>    Sample  Exp1  Exp2
#>     <int> <dbl> <dbl>
#> 1 1856017 114.  119. 
#> 2 2343337  50.1  43.5
#> 3 5835078  42.1  46.5
#> 4 5732494  16.1 -11.0
#> 5 7841048  91.6  89.0
#> 6 8168484  54.2  40.5
```

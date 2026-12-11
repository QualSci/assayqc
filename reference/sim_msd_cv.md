# Simulate efficacy data with a constant coefficient of variation

Generates paired efficacy results whose error is proportional to the
true value: each measurement has standard deviation `abs(cv * m)`, where
`m` is the sample's true value (uniform between -10 and 110). This
mimics assays whose variability grows with the response, which a single
MSD describes poorly.

## Usage

``` r
sim_msd_cv(n, cv, shift = 0)
```

## Arguments

- n:

  Number of samples.

- cv:

  Coefficient of variation of a single measurement, as a fraction (for
  example `0.1` for 10%).

- shift:

  Amount added to every `Exp2` value, to simulate a systematic
  difference between runs.

## Value

A tibble with columns `Sample`, `Exp1` and `Exp2`.

## Examples

``` r
set.seed(1)
head(sim_msd_cv(32, cv = 0.1))
#> # A tibble: 6 × 3
#>    Sample  Exp1   Exp2
#>     <int> <dbl>  <dbl>
#> 1 1856017 104.  109.  
#> 2 2343337  49.8  46.6 
#> 3 5835078  45.4  47.5 
#> 4 5732494  12.1   9.17
#> 5 7841048  85.4  83.3 
#> 6 8168484  49.2  43.1 
```

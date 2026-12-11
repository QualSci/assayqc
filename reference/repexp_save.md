# Save Replicate-Experiment results to files

Writes the tables and plots returned by
[`repexp_efficacy()`](https://qualsci.github.io/assayqc/reference/repexp_efficacy.md)
or
[`repexp_potency()`](https://qualsci.github.io/assayqc/reference/repexp_potency.md)
to a folder: `CalcData.csv`, `Stats.csv`, `MSxTbl.csv`, `MDPlot.png` (6
x 4 in) and `CorrPlot.png` (4 x 4 in).

## Usage

``` r
repexp_save(report, dir)
```

## Arguments

- report:

  A list returned by
  [`repexp_efficacy()`](https://qualsci.github.io/assayqc/reference/repexp_efficacy.md)
  or
  [`repexp_potency()`](https://qualsci.github.io/assayqc/reference/repexp_potency.md).

- dir:

  Folder to write to. It is created if it does not exist.

## Value

The paths of the files written, invisibly.

## Details

Unlike the source `repexp.save()`, which always wrote under a `Reports`
folder in the working directory, this function writes only to the folder
you name.

## Examples

``` r
set.seed(1)
res <- repexp_efficacy(sim_msd(32, msd = 20))
#> Note: toExclude column not found. Adding to DataFrame.
#> Note: asControl column not found. Adding to DataFrame.
out_dir <- file.path(tempdir(), "repexp-example")
repexp_save(res, out_dir)
list.files(out_dir)
#> [1] "CalcData.csv" "CorrPlot.png" "MDPlot.png"   "MSxTbl.csv"   "Stats.csv"   
unlink(out_dir, recursive = TRUE)
```

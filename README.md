# assayqc

assayqc reproduces the statistics behind the NIH Assay Guidance Manual (AGM)
web tools for in vitro assays, so anyone with basic R skills can run the
same analyses locally. You pass in a data frame. The package returns tibbles
of statistics and basic ggplot2 charts, and you build your own reports from
them.

* **Replicate-Experiment**: tests the same samples in two independent runs.
  It gives the minimum significant difference (MSD, efficacy) or ratio (MSR,
  potency), the mean difference or ratio with confidence limits, the limits
  of agreement and the correlation between runs.
* **Control Charting**: tracks a reference compound's potency across runs.
  It draws Individuals and Moving Range charts or Xbar and S charts (via
  qicharts2) on log10 potency, flags runs outside the control limits or
  showing a mean shift, and charts the cumulative and moving MSR.

## Installation

```r
# install.packages("pak")
pak::pak("QualSci/assayqc")
```

## Replicate-Experiment

```r
library(assayqc)

set.seed(1)
pot <- repexp_potency(sim_msr(32, msr = 3))   # columns Sample, Exp1, Exp2
pot$Stats     # n, MeanRatio, MSR, LRL, URL, LLA, ULA, r
pot$MDPlot    # mean-ratio (Bland-Altman style) plot
pot$CorrPlot  # run 1 versus run 2

eff <- repexp_efficacy(sim_msd(32, msd = 20))
eff$Stats     # n, MeanDiff, MSD, LDL, UDL, LLA, ULA, r
```

## Control Charting

```r
library(assayqc)

# Columns Run (a Date or number) and Data (potency), one row per replicate
head(cc_variable)

rep <- cc_report(cc_variable, "Reference compound A")
rep$type                       # "individuals", "replicates" or "both"
rep$replicates$XbarChart
rep$replicates$XbarChartData   # limits and flags for each run
rep$individuals$IChart
rep$msr$MSRChart

cc_save(rep, "reports/compound-a")   # CSV tables and PNG charts
```

Each control-chart table has one row per run with the plotted value, the
center line, 99% control limits, an `Outside Limits` flag and a `Mean Shift`
flag. The Mean Shift flag is evaluated run by run (using that run and the
runs before it), so it marks the run where a shift is detected, not every
run in the chart.

## Where the code comes from

| Source | assayqc |
|---|---|
| QualSci/Replicate-Experiment `R/fun_msx.R` (commit `eaff588`): `repexp.efficacy()`, `repexp.potency()`, `repexp.stats()`, `repexp.save()` | `repexp_efficacy()`, `repexp_potency()`, `repexp_stats()`, `repexp_save()` |
| `mdplot()`, `mrplot()`, `r1r2plot()` | `plot_mean_difference()`, `plot_mean_ratio()`, `plot_correlation()` |
| `msr_data()`, `msd_data()`, `msd_cv_data()`, `msd_inact()`, `msd_act()` | `sim_msr()`, `sim_msd()`, `sim_msd_cv()`, `sim_msd_inactive()`, `sim_msd_active()` |
| QualSci/CtrlChart `R/FunCtrlCht.R` (commit `f3cce35`): `ind_charts()`, `xbars_charts()`, `msr_calc()`, `qic_fix()` | `cc_individuals()`, `cc_replicates()`, `cc_msr()`, internal `cc_table()` |
| `R/UsrCtrlCht.R` report selection and file output | `cc_report_type()`, `cc_report()`, `cc_save()` |
| `R/PotCCTestData.R` `tstdata()` | `sim_ctrlchart()` |
| `TestData/DocData`, `TestData/MeanShiftData.csv` | `cc_constant`, `cc_single`, `cc_variable`, `cc_mean_shift` |

Tests check the results against the source code and against the web tool's
report output. See [NEWS.md](NEWS.md) for the differences in behaviour.

## Authors

Jeffrey Weidner and Dante Smith, with statistical review by Philip Iversen.

## Licence

MIT. See [LICENSE.md](LICENSE.md).

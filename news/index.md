# Changelog

## assayqc 0.0.0.9000

First version. It combines the Replicate-Experiment and Control Charting
analysis code behind the NIH Assay Guidance Manual web tools.

### Replicate-Experiment

- Packaged from `R/fun_msx.R` in QualSci/Replicate-Experiment (commit
  `eaff588`). The efficacy and potency statistics, tables and plots are
  unchanged; tests check them against the source code’s output.
- Functions are renamed to snake_case (`repexp.efficacy()` is now
  [`repexp_efficacy()`](https://qualsci.github.io/assayqc/reference/repexp_efficacy.md),
  and so on); see the table in README.md.
- The simulators keep the source code’s error SD.
  [`sim_msr()`](https://qualsci.github.io/assayqc/reference/sim_msr.md)
  and
  [`sim_msd()`](https://qualsci.github.io/assayqc/reference/sim_msd.md)
  use `log10(MSR) / 2` and `MSD / 2`, which adds the extra sqrt(2)
  variability expected in one specific Replicate-Experiment, for
  teaching data sets.
  [`sim_msd_inactive()`](https://qualsci.github.io/assayqc/reference/sim_msd.md)
  and
  [`sim_msd_active()`](https://qualsci.github.io/assayqc/reference/sim_msd.md)
  use `MSD / (2 * sqrt(2))`. The help pages explain the difference and
  say to use
  [`sim_msr()`](https://qualsci.github.io/assayqc/reference/sim_msr.md)
  and
  [`sim_msd()`](https://qualsci.github.io/assayqc/reference/sim_msd.md)
  for teaching, not for checking that an analysis recovers a known MSR
  or MSD. The package’s tests check that with a separate generator
  without the sqrt(2) term.
- [`repexp_save()`](https://qualsci.github.io/assayqc/reference/repexp_save.md)
  writes to the folder you give it, instead of always under `Reports/`
  in the working directory.
- Inputs are checked, with clear errors for missing columns, missing
  values, fewer than 3 samples, or non-positive potencies.
- The draft `make_md_data()` from the earlier assayqc stub is replaced
  by these functions.

### Control Charting

- Packaged from `R/FunCtrlCht.R` and `R/UsrCtrlCht.R` in
  QualSci/CtrlChart (commit `f3cce35`). Individuals, Moving Range, Xbar,
  S and MSR results match the source code, including the run-by-run Mean
  Shift flag from `qic_fix()`, except as listed here.
- Control limits for each run now come from that run’s own row of the
  qicharts2 chart, so with a variable number of replicates the limits
  change with `n`, and runs with a single replicate have `NA` limits and
  `NA` Outside Limits. This matches the web tool’s output and the
  Control Charting explanation. `FunCtrlCht.R` applied the last run’s
  limits to every run.
- `n`, `Longest Run`, `Maximum Run`, `Actual Crossings` and
  `Minimum Crossings` are integers rather than text.
- The moving-MSR column is named after the window (`Last 4 Runs MSR`
  when `window = 4`); the source always said “Last 6 Runs MSR”.
- Runs are always sorted. `Run` must be a Date, date-time or number;
  text run IDs give an error asking you to convert them. Rows with a
  missing `Run` or `Data` are dropped with a message; non-positive
  potencies give an error.
- [`sim_ctrlchart()`](https://qualsci.github.io/assayqc/reference/sim_ctrlchart.md)
  (from `tstdata()`) uses an error SD of `log10(MSR) / (2 * sqrt(2))`,
  so the simulated data have the requested MSR; `pot_gen()` used
  `log10(MSR) / 2`. It also fixes `dates = FALSE`, which referred to an
  undefined variable.
- Example data sets `cc_constant`, `cc_single`, `cc_variable` and
  `cc_mean_shift` are the data used in the Control Charting explanation.

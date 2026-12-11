# Control Charting

## Introduction

Control charts were originally developed by Walter Shewhart (Shewhart
1926) at Bell Labs as a tool to monitor the quality of a process over
time. They are commonly used in many fields to both document quality and
identify potential problems before they become significant. Control
charts analyze a measurement of a process characteristic made repeatedly
over time. If the process is reproducible, then these measurements
should show only normally distributed, random variation within an
acceptable range. Additionally, any estimates of the population mean or
variability for the measurement derived from population samples, should
be normally distributed around the true values for the population. When
both of these conditions are met, the process is said to be **in
control**. Control charts may also provide signals of potential issues
which can be addressed **before** they become serious enough to cause
problems.

Before moving an assay into routine operation, it is important to have
some initial measurement of its inherent variability, such as the
replicate-experiment (Iversen et al. 2012) to demonstrate
reproducibility across 2 runs. However this method does not address the
variability between multiple experiments.

This tool focuses on the use of control charts to monitor assay
performance in a biological laboratory using the potency of a reference
compound as the standard measurement of process performance. Data from
these assays may be generated across extended periods of time (months to
years) and it’s important to document that the data collected across the
lifetime of an assay is consistent and the data for non-reference
compounds should be comparable across the lifetime of the assay.

## Control Chart Basics

Control charts attempt to distinguish between two types of variation,
**common cause** and **for cause** variation. **Common cause** variation
is simply the normal random variation for which no cause can be
assigned. While, as the name would suggest, **for cause** variation
implies that there may be specific cause(s) contributing to the overall
observed variability. For example, a validated bioassay should be robust
to small changes for factors such as cell number, reagent composition,
lab environment, etc. but at some point these differences may become
large enough to significantly impact the results from the assay.
***Note: The appearance of for cause variation does not identify the
nature of the cause(s). Investigation is required to identify the root
cause(s) of the unexpected variation.***

Control charting uses the concept of runs to help distinguish between
these two types of variability. A run can be defined as a group of
process iterations for which all the known or suspected sources of
variability are assumed to be consistent. In the laboratory a run can
often be equated with a single experiment where working reagents/cells
are prepared, no instrumentation drifts/failures are expected, and so
on. It’s expected that there may be small differences between
experiments in the preparation of the working materials for any given
experiment and do not generally impact comparison of data between
experiments, so the data from either a single plate experiment or a
multi-plate experiment are aggregated into a single run. It is this
**within run** variability that is used to estimate the control limits
for the data. However significant changes in any of many variables would
be expected to have an impact on the measurement that is being monitored
(e.g. a change in substrate concentration or an incubator not
functioning as expected). The measurements for these runs would be
expected to be different and would be flagged because of **for cause**
differences. Those runs would then be considered to be out of control.

While there are different types of control charts, depending on the
measurement type (continuous or attribute), this chapter will focus on
potency measurements from biological assays, so control charts for a
continuous variable (Guthrie, n.d.) must be used.

In control charting, each new run is evaluated as a sample of the
population of all the available data (current run and all previous
runs). Therefore, according to the central limit theorem, the statistics
for each sample are an estimate of the overall population statistics and
are themselves normally distributed around the true statistics for the
population. Control limits are then determined based on the normal
distribution of the sample statistics (mean and standard deviation). The
standard practice in control charting is to use p \< 0.01 to set the
upper and lower control limits, to minimize false positives. If the data
falls within these limits, then the process is said to be “in control”
and is consistent with the expected variability. For simplicity, this
discussion assumes that the sample size (n) is large enough (n \> 20)
that no statistical adjustments are needed due to small sample size. In
practice, run size may be smaller than this and the details of the
calculations for these smaller runs are well documented (Guthrie, n.d.).

The data in control charts is always plotted in sequential order of the
runs with the run identifier on the x-axis and the run statistic on the
y-axis. While the value of the run identifier is not important to the
analysis, it is strongly recommended that it is either a date or an
integer value. This allows the runs to be sorted and ensure that the
runs are in sequential order. The run identifier can now be treated as
an ordinal factor which allows for additional tests of the data that can
serve as a signal before the run values fall outside of the control
limits. For example, there should be a 50% probability that any run will
have a higher value than the mean for all of the runs, but the
probability of having 8 consecutive runs with each run above (or below)
the population mean is p = 0.0039 and should set an “out of control”
signal to investigate for a cause.

Standard statistical notation will be used to distinguish between
population statistics
($`mean = \mu \text{ or standard deviation} = \sigma`$) and their sample
counterparts ($`\bar{X}`$ or s).

Control charts for continuous data use the within run variability
($`\sigma_{wi}`$) to estimate the common cause variability for the
population and calculate the control limits. The primary data chart used
is the $`\overline{X}`$ Chart, which shows the run means
($`\overline{X}`$) and reference lines for the population mean (CL) and
the upper and lower control limits (UCL, LCL) which are calculated as
shown:

``` math
CL = mean(\overline{X}) \qquad (1)
```

``` math
Control Limits = CL \pm 3(\sigma_{wi}) \qquad (2)
```

There are two charts used for control charting of continuous data. Both
charts first summarize the data within individual runs and then plot the
summarized values in order to evaluate the individual runs in the
context of all the available data to identify possible outliers or
trends. The first plot (Xbar chart) examines the consistency of those
measurements between different runs, while the second plot ( S chart) is
used to evaluate the within run variability of all the available runs.
Both charts should be considered together to fully interpret the
analysis.

``` r

Run <- rep(1:30, each = 20)
Measure <- rnorm(length(Run), mean = 100, sd = 10)
qicharts2::qic(x = Run, y = Measure, chart = "xbar", xlab = "Run")
```

![Figure 1: A typical Xbar
chart.](control-charting_files/figure-html/fig_basicXbar-1.png)

Figure 1: A typical Xbar chart.

Figure 1 is an example of an Xbar chart for a well controlled process.
This chart is intended to emphasize the variability between runs, so it
is scaled to include all of the run data points and the control limits,
but may not include 0 on the y-axis. The data points represent the mean
of all of the measurements within each run, while the center line is the
mean of within run means and estimates the population mean. The control
limits are calculated as described above and represent a 99% CI for the
run summarized measurement values, based on the within run standard
deviation (sd). These control limits and the center line will change as
the number of runs in the charts increases, especially when the number
of replicates in a run is small [Establishing Control
Limits](#sec-ctrllims). There should be at least 6 runs before control
charts are used to make decisions about any run, but it is recommended
that control charting should be initiated as soon as it becomes apparent
that the assay will be used repeatedly. Data points that fall outside of
these control limits indicate runs that might be considered outliers and
should be investigated to determine the cause of the anomaly. However,
no changes should be made to a validated assay until a cause has been
determined. The potential outlier, especially if it is a single run, may
simply be random variability that will regress back towards the mean in
the next run.

``` r

qicharts2::qic(x = Run, y = Measure, chart = "s", xlab = "Run", ylab = "Std. Dev.")
```

![Figure 2: A typical S
chart.](control-charting_files/figure-html/fig_basicSChart-1.png)

Figure 2: A typical S chart.

An assessment of the within run variability using either the range (R
chart) or standard deviation (S chart) values within each run can also
be done. These variability charts include data points for the statistic
as well as a center line and control limits. Figure 2 is an example of
an S chart from the same data used in Figure 1. While similar to the
Xbar chart, it should be noted that the Lower Control Limit will never
be \< 0, since these statistics are always positive numbers.

The variability chart should always be evaluated in conjunction with the
data chart. For example, if there is a single run that appears out of
control in the data chart and the same run shows greater than normal
variability within that run, then it’s likely that might be associated
with just a few of the replicates that are very different from the mean.

Statistical analysis of the data points from both of these charts are
used to signal that the process may be out of control. The most basic
test compares the summarized statistic for each run (mean for the data
chart and standard deviation or range for the variability chart) with
the control limits for that statistic that are calculated from all the
available runs. If the data point falls outside of these limits, it
triggers an “Outside Limits” flag. This is discussed in more detail in
[Outside Limits Flag](#sec-crepsoutlier).

The second type of test looks for trends in the data points which differ
from what would be expected, if the variatbility between runs were
random. While there a number of different statistical tests which fit in
this category, the details of the specific methods used in the webtool
are presented in [Mean Shift Flag](#sec-meanshift). These trend tests
can identify changes in the process before the data points move outside
of the control limits and provide an early warning to potential problems
in the process before the measurement values go outside of acceptable
limits.

It is important to remember that these flags are just indication that
the assay may be out of control. The assay should be investigated to
determine the primary cause(s) for the discrepancy. No changes should be
made to the protocol unless there is an obvious observable cause (e.g a
liquid handling issue that was observed during the experiment). If the
error is just extreme random noise, then the data should regress toward
the mean without any intervention. If a root cause is identified and
changes are made to the protocol, the new protocol may need to be
revalidated with a larger set of reference compounds using the
[Replicate-Experiment](https://agm.ncats.nih.gov/app/) (Beck et al.
2004), to ensure that there are no systematic shifts in the data.

## Reference compound(s)

A reference compound refers to a molecule which is tested in every
experimental run of an assay. This compound may be tested once per run,
on every plate in a run, or on multiple plates in a run, depending on
the characteristics of the assay and its sample capacity. A reference
compound should be prepared and tested in the assay as if it were any of
the test compounds. It should exhibit a full sigmoidal dose response
curve (well defined top, bottom, and AC₅₀) within the dynamic range of
the assay, for the most reproducible potency determinations. If a single
reference compound is used, it is also recommended that its potency is
near the lower limit of the current potency range, since the potency of
test compounds tends to improve over time. Finally, there should be an
ample supply of the reference compound so that it can be used over a
large number of runs.

While a single reference compound is sufficient, many assays use
multiple reference compounds. When multiple reference compounds are
used, they should have different potencies and ideally be in different
chemical classes. In addition to improved quality control, multiple
reference compounds may identify issues specific to a chemical class and
allow for a transition of reference compounds over time as the SAR
evolves and the potency range of the assay may need to change.

If multiple reference compounds are used, then a separate control chart
should be kept for each compound. If a change in reference compounds is
anticipated, then the new reference compound should be run in parallel
with the existing reference compound for at least 6 runs.

it is also important to remember that control charts only report the
behavior of the reference compound and should not be a substitute for
examining the curves for every sample tested before publishing the
results or using them for additional analysis.

## Potency Control Charts (AGM Webtool)

Control charting the potency of reference compound(s) is a simple way to
document that an assay is providing consistent data over an extended
period of time. Any potency measurement can be used (e.g. AC₅₀, K_(i),
ED₈₀, …). However it is important to remember that potency values show a
log-normal distribution (Elassaiss-Schaap and Duisters 2020). Therefore,
as with the replicate-experiment (Beck et al. 2004), the data must be
transformed to their log values for the statistical analysis. The
statistics can then be transformed back to the linear scale for graphing
and will appear to be normally distributed, if the y-axis is log scaled.
It should be noted that the transformation of standard deviations
determined on the log transformed data become fold-standard deviations
when transformed back to the linear scale.

Since most experiments do not usually have enough replicates within the
run to provide a good estimate of the population variability,
adjustments must be made for the sample size within each run (Guthrie,
n.d.). These adjustments use a factor, c₄, whose value is determined by
the number of replicates within each run as shown:
``` math
\sigma_{wi} = \overline{sd_{wi}}\sqrt{1 - c^2_4} \qquad (3)
```

When there is only a single replicate in a run, it is not possible to
calculate a within run sd, so the moving range, MR, is used instead. The
MR is simply the difference in the data between the current run and the
previous run. These MR values are then used for the calculation of the
control limits in both the data and variability graphs.

The webtool will generate different reports depending upon whether
within run replicates are present (Replicates report) or not
(Individuals report).

Reference compounds may be run once per run, on every plate in the run,
or somewhere in between. The ideal case is to have a reference compound
on every assay plate. This allows the data for the reference compound to
be used to help pass or fail individual plates within a run and will
provide the most consistent view of the assay process over time. However
there may be circumstances where this is not feasible and a reference
compound is limited to once per experiment.

The [AGM Control Charting](https://agm.ncats.nih.gov/app/) webtool does
all of this for you and creates the appropriate graphs for the data set
submitted. In order to load data, the webtool requires a Run ID for each
run and the potency for each replicate of the reference compound in the
run. It is recommended that the experiment date be used as the Run ID
since this allows the runs to be sorted to ensure that they are
sequential. The data should be in a .csv file with columns for “Run ID”
and “Data” for each replicate. The following examples show how the tool
treats the data based on the number of replicates in the data. All
examples assume that the assay MSR is 3.0 and the reference compound
potency is 50. **Note the analysis is independent of units, so the data
is displayed in the same units as the submitted data without explicit
units.**

Once the data has been uploaded to the webtool, it will calculate the
number of replicates in each run and determine the appropriate analyses
to run as follows:

1.  If all of the runs contain 2 or more replicates, generate a
    Replicates report (where the within run variability is based on the
    measured within run standard deviations).
2.  If most of the runs are single replicates, then generate an
    Individuals report (where the within run variability is based on the
    moving range between runs) using the first replicate in every run.
3.  If \< 50% of the runs are single replicates, then generate both
    reports.

### Constant Replicate Number (Replicates Report)

The first example may be less common in practice, but is the simplest to
interpret, because all of the runs contain the same number of replicates
(n = 6), so the c₄ factor (Equation 3) is the same for each run and the
control limits are simple horizontal lines representing the 99%
Confidence Interval.

``` r

knitr::kable(head(cc_constant, 10), digits = 3, caption = "Constant Replicates Data")
```

| Run        |   Data |
|:-----------|-------:|
| 2023-01-01 | 76.950 |
| 2023-01-01 | 52.675 |
| 2023-01-01 | 78.293 |
| 2023-01-01 | 65.170 |
| 2023-01-01 | 37.100 |
| 2023-01-01 | 53.796 |
| 2023-01-08 | 29.931 |
| 2023-01-08 | 38.212 |
| 2023-01-08 | 29.021 |
| 2023-01-08 | 45.139 |

Constant Replicates Data {.table}

Table 1 shows the first 10 lines of the input data where dates are used
to identify the runs. The entire data set consists of 40 runs with 6
replicates of the reference compound in each run.

``` r

cReps <- cc_report(cc_constant, "Constant Replicates")
cReps$replicates$XbarChart
```

![Figure 3: Xbar chart of the constant replicate
data.](control-charting_files/figure-html/fig_cRepsXbarChart-1.png)

Figure 3: Xbar chart of the constant replicate data.

Figure 3 shows the Xbar chart of the run date. The data points represent
the geometric mean of the reference compound replicates. The Center Line
is the grand mean of all of the run means (Equation 1) and represents
the true potency of the reference compound. The other two lines are the
upper and lower control limits (Equation 2). It is important to note
that the y-axis is displaying the data in the original linear scale, but
with logarithmic spacing, so that the data appear to be evenly
distributed across the graph. There is a single point that falls just
below the lower control limit, but the data regress back toward the mean
in the next run, strongly suggesting that this was a random event
without a specific cause that needs to be addressed. A more detailed
discussion of this outlier can be found in [Outside Limits
Flag](#sec-crepsoutlier).

``` r

xbar <- cReps$replicates$XbarChartData
knitr::kable(xbar[xbar$Run >= as.Date("2023-05-01") & xbar$Run <= as.Date("2023-07-15"), ], digits = 3, caption = "Constant Replicates Xbar Chart Data")
```

| Run | n | Geo.Mean (Potency) | Center Line | LCL | UCL | Outside Limits | Longest Run | Maximum Run | Actual Crossings | Minimum Crossings | Mean Shift |
|:---|---:|---:|---:|---:|---:|:---|---:|---:|---:|---:|:---|
| 2023-05-07 | 6 | 44.811 | 50.042 | 31.804 | 78.74 | FALSE | 3 | 8 | 15 | 6 | FALSE |
| 2023-05-14 | 6 | 39.787 | 50.042 | 31.804 | 78.74 | FALSE | 3 | 8 | 13 | 6 | FALSE |
| 2023-05-21 | 6 | 31.255 | 50.042 | 31.804 | 78.74 | TRUE | 4 | 8 | 13 | 6 | FALSE |
| 2023-05-28 | 6 | 48.481 | 50.042 | 31.804 | 78.74 | FALSE | 5 | 8 | 13 | 7 | FALSE |
| 2023-06-04 | 6 | 53.825 | 50.042 | 31.804 | 78.74 | FALSE | 5 | 8 | 14 | 7 | FALSE |
| 2023-06-11 | 6 | 56.833 | 50.042 | 31.804 | 78.74 | FALSE | 5 | 8 | 14 | 8 | FALSE |
| 2023-06-18 | 6 | 44.636 | 50.042 | 31.804 | 78.74 | FALSE | 5 | 8 | 15 | 8 | FALSE |
| 2023-06-25 | 6 | 35.964 | 50.042 | 31.804 | 78.74 | FALSE | 5 | 8 | 15 | 8 | FALSE |
| 2023-07-02 | 6 | 54.305 | 50.042 | 31.804 | 78.74 | FALSE | 5 | 8 | 16 | 9 | FALSE |
| 2023-07-09 | 6 | 52.604 | 50.042 | 31.804 | 78.74 | FALSE | 5 | 8 | 16 | 9 | FALSE |

Constant Replicates Xbar Chart Data {.table}

A closer look at the statistics table for the Xbar chart, Table 2, shows
the details around the flagged run. The TRUE value in the Outside Limits
column indicates a data point that falls outside of the control limits
in the chart for the 2023-05-21 run. The values for the CL (50.04), LCL
(31.80), and UCL (78.74) also illustrate why the y-axis uses logarithmic
scaling since the confidence interval would appear asymmetric if linear
scaling were used.

``` r

cReps$replicates$SChart
```

![Figure 4: S chart of the constant replicate
data.](control-charting_files/figure-html/fig_cRepsSchart-1.png)

Figure 4: S chart of the constant replicate data.

The within run variability is shown in Figure 4. The transformation back
to the linear scale converts the y-axis to Fold Std. Dev. and that axis
is also log scaled, similar to the Xbar chart. The center line is the
transformed mean of run standard deviations (sd_(*wi*)*)*. The upper
Control Limit is determined by the variability in the within run
standard deviations (99% confidence limit), while the Lower Control
Limit is 1 which corresponds to a standard deviation of 0. There are a
few, short (n \< 6 runs) trends, but nothing sufficient to set the Mean
Shift flag.

``` r

s <- cReps$replicates$SChartData
knitr::kable(s[s$Run >= as.Date("2023-05-01") & s$Run <= as.Date("2023-07-15"), ], digits = 3, caption = "Constant Replicates S Chart Data")
```

| Run | n | Std.Dev. (fold) | Center Line | LCL | UCL | Outside Limits | Longest Run | Maximum Run | Actual Crossings | Minimum Crossings | Mean Shift |
|:---|---:|---:|---:|---:|---:|:---|---:|---:|---:|---:|:---|
| 2023-05-07 | 6 | 1.303 | 1.422 | 1.011 | 2.001 | FALSE | 3 | 8 | 8 | 6 | FALSE |
| 2023-05-14 | 6 | 1.507 | 1.422 | 1.011 | 2.001 | FALSE | 3 | 8 | 9 | 6 | FALSE |
| 2023-05-21 | 6 | 1.369 | 1.422 | 1.011 | 2.001 | FALSE | 3 | 8 | 10 | 6 | FALSE |
| 2023-05-28 | 6 | 1.079 | 1.422 | 1.011 | 2.001 | FALSE | 3 | 8 | 10 | 7 | FALSE |
| 2023-06-04 | 6 | 1.270 | 1.422 | 1.011 | 2.001 | FALSE | 3 | 8 | 10 | 7 | FALSE |
| 2023-06-11 | 6 | 1.478 | 1.422 | 1.011 | 2.001 | FALSE | 3 | 8 | 11 | 8 | FALSE |
| 2023-06-18 | 6 | 1.397 | 1.422 | 1.011 | 2.001 | FALSE | 3 | 8 | 11 | 8 | FALSE |
| 2023-06-25 | 6 | 1.876 | 1.422 | 1.011 | 2.001 | FALSE | 3 | 8 | 13 | 8 | FALSE |
| 2023-07-02 | 6 | 1.318 | 1.422 | 1.011 | 2.001 | FALSE | 3 | 8 | 14 | 9 | FALSE |
| 2023-07-09 | 6 | 1.689 | 1.422 | 1.011 | 2.001 | FALSE | 3 | 8 | 15 | 9 | FALSE |

Constant Replicates S Chart Data {.table}

The statistics table for the S chart from the same region as the flagged
run in the Xbar chart confirm this, as shown in Table 3.

The webtool also provides a plot of the MSR values over time. While this
is not a formal control chart, it can be useful in understanding the
performance of an assay and how the variability can change over time.
Unlike the control charts, the MSR values are calculated based on the
variability determined for all the reference compound potency
measurements within a range of runs, so this variability includes both
within run and between run causes for variability. **A minimum of 6 runs
is required to calculate the MSR,** so this chart will not be generated
until the data set contains at least 6 runs. [Establishing Control
Limits](#sec-ctrllims) illustrates how this limit was determined.

The tool calculates two different values for the MSR. The cumulative MSR
uses all of the data up to and including a given run. Over time this
value will become less sensitive to assay changes, but should converge
on the true MSR for the reference compound. The other MSR is calculated
using the data from the current run as well as the previous 5 runs. This
moving MSR will be more variable, but it is also more sensitive to the
short-term performance of the assay.

``` r

cReps$msr$MSRChart
```

![Figure 5: MSR chart of the constant replicate
data.](control-charting_files/figure-html/fig_cRepsMSRChart-1.png)

Figure 5: MSR chart of the constant replicate data.

Figure 5 shows the MSR chart for the constant replicate data. Because
this is not a control chart, there are no formal statistical criteria to
identify potential problems.

``` r

knitr::kable(head(cReps$msr$MSRData, 10), digits = 3, caption = "Constant Replicates MSR Data")
```

| Run        | Cumulative MSR | Last 6 Runs MSR |
|:-----------|---------------:|----------------:|
| 2023-02-05 |           2.73 |            2.73 |
| 2023-02-12 |           2.67 |            2.75 |
| 2023-02-19 |           2.61 |            2.64 |
| 2023-02-26 |           2.56 |            2.60 |
| 2023-03-05 |           2.73 |            2.88 |
| 2023-03-12 |           2.86 |            3.01 |
| 2023-03-19 |           2.79 |            2.89 |
| 2023-03-26 |           2.83 |            3.03 |
| 2023-04-02 |           2.81 |            3.09 |
| 2023-04-09 |           2.84 |            3.29 |

Constant Replicates MSR Data {.table}

As with the other charts, the table of all the run values is also
available as shown in Table 4.

### Single Values (Individuals Report)

One common approach is to test the reference compound(s) just once in
each run. While this may be driven by assay constraints such as cost or
capacity, it presents 2 challenges for control charting. The first is
how to estimate the within run variability from a single measurement.
Additionally, if there are multiple plates in a run, the reference
compound can not be used as a criterion to pass or fail individual
plates.

The range (R) of the data within a run is often used in control charting
to estimate the within run standard deviation (sd_(*wi*)) using the mean
range ($`\bar{R}`$) (Guthrie, n.d.) where:

``` math
sd_\mathit{wi} = \frac{\bar{R}}{d_2} \qquad (4)
```

Since a single value has no range, the moving range (MR) is calculated
using the data values from the current and previous runs:

``` math
MR = |x_n - x_{n-1}| \qquad (5)
```

While the value of d₂ is dependent upon the size of the data set, for n
= 2, the value of d₂ is 1.128. This can then be used to estimate sd_(wi)
and provides the information necessary to generate data and variability
control charts as shown in the following example.

``` r

knitr::kable(head(cc_single, 10), digits = 3, caption = "Single Replicate Data")
```

| Run        |   Data |
|:-----------|-------:|
| 2023-01-01 | 42.402 |
| 2023-01-08 | 64.542 |
| 2023-01-15 | 54.029 |
| 2023-01-22 | 42.072 |
| 2023-01-29 | 40.198 |
| 2023-02-05 | 52.240 |
| 2023-02-12 | 46.692 |
| 2023-02-19 | 67.105 |
| 2023-02-26 | 51.130 |
| 2023-03-05 | 31.233 |

Single Replicate Data {.table}

Table 5 shows the first 10 lines of the input data. The entire data set
consists of 40 runs with 1 replicate of the reference compound in each
run.

``` r

sRep <- cc_report(cc_single, "Single Replicate")
sRep$individuals$IChart
```

![Figure 6: Individuals chart of the single replicate
data.](control-charting_files/figure-html/fig_sRepIChart-1.png)

Figure 6: Individuals chart of the single replicate data.

The potency values for each run are shown in Figure 6. While the data
point and the mean are identical for individual data, it is referred to
as an Individuals chart to distinguish it from an Xbar chart, though
they are conceptually similar. The Center Line represents the mean of
all the data and estimates the true potency of the reference compound,
while the control limits indicate a 99% CI based on the sd_(*wi*). The
y-axis uses log scale so that the distribution of the data appears
normal. The note at the upper right of the figure indicates that the
data is in control with no runs flagged for investigation.

``` r

knitr::kable(head(sRep$individuals$IChartData, 10), digits = 3, caption = "Single Replicate Individuals Chart Data")
```

| Run | n | Potency | Center Line | LCL | UCL | Outside Limits | Longest Run | Maximum Run | Actual Crossings | Minimum Crossings | Mean Shift |
|:---|---:|---:|---:|---:|---:|:---|---:|---:|---:|---:|:---|
| 2023-01-01 | 1 | 42.402 | 54.359 | 24.319 | 121.505 | FALSE | 1 | 8 | 0 | NA | NA |
| 2023-01-08 | 1 | 64.542 | 54.359 | 24.319 | 121.505 | FALSE | 1 | 8 | 1 | 0 | FALSE |
| 2023-01-15 | 1 | 54.029 | 54.359 | 24.319 | 121.505 | FALSE | 2 | 8 | 1 | 0 | FALSE |
| 2023-01-22 | 1 | 42.072 | 54.359 | 24.319 | 121.505 | FALSE | 2 | 8 | 2 | 0 | FALSE |
| 2023-01-29 | 1 | 40.198 | 54.359 | 24.319 | 121.505 | FALSE | 2 | 8 | 2 | 0 | FALSE |
| 2023-02-05 | 1 | 52.240 | 54.359 | 24.319 | 121.505 | FALSE | 2 | 8 | 3 | 1 | FALSE |
| 2023-02-12 | 1 | 46.692 | 54.359 | 24.319 | 121.505 | FALSE | 2 | 8 | 4 | 1 | FALSE |
| 2023-02-19 | 1 | 67.105 | 54.359 | 24.319 | 121.505 | FALSE | 2 | 8 | 5 | 1 | FALSE |
| 2023-02-26 | 1 | 51.130 | 54.359 | 24.319 | 121.505 | FALSE | 2 | 8 | 5 | 2 | FALSE |
| 2023-03-05 | 1 | 31.233 | 54.359 | 24.319 | 121.505 | FALSE | 2 | 8 | 6 | 2 | FALSE |

Single Replicate Individuals Chart Data {.table}

Table 6 shows the corresponding statistics for each run. It is important
to note that the Center Line and Control limits will change as more runs
are added to the data set.

``` r

sRep$individuals$MRChart
```

![Figure 7: Moving Range chart of the single replicate
data.](control-charting_files/figure-html/fig_sRepMRChart-1.png)

Figure 7: Moving Range chart of the single replicate data.

Figure 7 shows the variability in the data over time. The moving range
is determined from the log(potency) data and then transformed back to
the linear scale as Fold Moving range, similar to the S chart in the
previous section. The control limits are set similarly to the S chart
with the upper Control Limit based on the variability of the moving
range data and the Lower Control Limit equal to 1 (sd_(*wi*) = 0).

``` r

knitr::kable(head(sRep$individuals$MRChartData, 10), digits = 3, caption = "Single Replicate MR Chart Data")
```

| Run | n | MR(fold) | Center Line | LCL | UCL | Outside Limits | Longest Run | Maximum Run | Actual Crossings | Minimum Crossings | Mean Shift |
|:---|---:|---:|---:|---:|---:|:---|---:|---:|---:|---:|:---|
| 2023-01-01 | 1 | NA | 1.353 | 1 | 2.686 | NA | 1 | 8 | 0 | NA | NA |
| 2023-01-08 | 1 | 1.522 | 1.353 | 1 | 2.686 | FALSE | 1 | 8 | 0 | NA | NA |
| 2023-01-15 | 1 | 1.195 | 1.353 | 1 | 2.686 | FALSE | 1 | 8 | 1 | 0 | FALSE |
| 2023-01-22 | 1 | 1.284 | 1.353 | 1 | 2.686 | FALSE | 2 | 8 | 1 | 0 | FALSE |
| 2023-01-29 | 1 | 1.047 | 1.353 | 1 | 2.686 | FALSE | 1 | 8 | 3 | 0 | FALSE |
| 2023-02-05 | 1 | 1.300 | 1.353 | 1 | 2.686 | FALSE | 1 | 8 | 4 | 0 | FALSE |
| 2023-02-12 | 1 | 1.119 | 1.353 | 1 | 2.686 | FALSE | 1 | 8 | 5 | 1 | FALSE |
| 2023-02-19 | 1 | 1.437 | 1.353 | 1 | 2.686 | FALSE | 1 | 8 | 6 | 1 | FALSE |
| 2023-02-26 | 1 | 1.312 | 1.353 | 1 | 2.686 | FALSE | 2 | 8 | 6 | 1 | FALSE |
| 2023-03-05 | 1 | 1.637 | 1.353 | 1 | 2.686 | FALSE | 5 | 8 | 2 | 2 | FALSE |

Single Replicate MR Chart Data {.table}

Table 7 shows the statistics and any associated flags for each run.

``` r

sRep$msr$MSRChart
```

![Figure 8: MSR chart of the single replicate
data.](control-charting_files/figure-html/fig_sRepMSRChart-1.png)

Figure 8: MSR chart of the single replicate data.

Figure 8 is the graph of the cumulative and moving (last 6 runs) MSR
values as described in the constant replicates section. The first
several MSR values for single replicate data should be interpreted with
caution, because of the small number of data points available for the
calculation. This can result in MSR values that are significantly
different from what would be determined from a Replicate-Experiment
(Iversen et al. 2012) or Retrospective MSR Study (Haas et al. 2017).
Eventually the cumulative MSR should converge on a reasonable value as
enough data is collected, though the moving MSR will always be limited
to 6 data points.

``` r

knitr::kable(head(sRep$msr$MSRData, 10), digits = 3, caption = "Single Replicate MSR Data")
```

| Run        | Cumulative MSR | Last 6 Runs MSR |
|:-----------|---------------:|----------------:|
| 2023-02-05 |           1.69 |            1.69 |
| 2023-02-12 |           1.62 |            1.64 |
| 2023-02-19 |           1.74 |            1.70 |
| 2023-02-26 |           1.68 |            1.68 |
| 2023-03-05 |           1.91 |            2.08 |
| 2023-03-12 |           1.87 |            2.05 |
| 2023-03-19 |           1.82 |            2.05 |
| 2023-03-26 |           1.78 |            2.05 |
| 2023-04-02 |           1.80 |            1.98 |
| 2023-04-09 |           1.79 |            2.02 |

Single Replicate MSR Data {.table}

Table 8 shows the calculated MSR values for the first few runs in the
MSR plot. Remember that MSRs are not calculated until at least 6 runs
have occurred. The initial cumulative and moving MSR values are
identical, since they are based on the same 6 data points. These MSRs
are also significantly lower than the true MSR for the assay (3.0).

### Variable Replicates

If a reference compound is included on every plate tested, it’s likely
that the number of replicates will vary from run to run. While this
might be a common situation, this will add some complexity to the
control charts. Most runs (outside of HTS) will be small (\< 20 plates),
so statistical factors are used to adjust for sampling bias in order to
better estimate the population $`\sigma_{\mathit(wi)}`$. As described in
the previous 2 sections, there are different factors for this estimate,
depending on whether the range (d₂, Equation 4 ) or the sd (c₄, Equation
3 ) is being used. Table 9 shows how these factors change with different
values for n. The values for these factors of these factors increase
asymptotically as n increases and will eventually converge on constants
that are used for larger sample sizes.

``` r

ccFac <- data.frame(
  n = 2:9,
  d2 = c(1.128, 1.693, 2.059, 2.326, 2.534, 2.704, 2.847, 2.970),
  c4 = c(0.7979, 0.8868, 0.9213, 0.9400, 0.9515, 0.9594, 0.9650, 0.9693)
)
knitr::kable(ccFac, caption = "Control Charting Factors")
```

|   n |    d2 |     c4 |
|----:|------:|-------:|
|   2 | 1.128 | 0.7979 |
|   3 | 1.693 | 0.8868 |
|   4 | 2.059 | 0.9213 |
|   5 | 2.326 | 0.9400 |
|   6 | 2.534 | 0.9515 |
|   7 | 2.704 | 0.9594 |
|   8 | 2.847 | 0.9650 |
|   9 | 2.970 | 0.9693 |

Control Charting Factors {.table}

In order to calculate the control limits, the runs are grouped by the
number of replicates. The mean sd_(*wi*) for each group is then used
with the corresponding c₄ value to determine the control limits for all
of the runs in the group. This provides the best estimate of the control
limits for each group, but results in control limits that will change
with the number of replicates in the run.

When the number of replicates is variable, the webtool will use all of
the data from all of the runs with the same number of replicates to
calculate the upper and lower control limits for that group of runs. The
following data set illustrates the last situation with 1-6
replicates/run.

``` r

knitr::kable(head(cc_variable, 10), digits = 3, caption = "Variable Replicates Data")
```

| Run        |    Data |
|:-----------|--------:|
| 2023-01-01 |  63.106 |
| 2023-01-01 |  37.962 |
| 2023-01-01 |  50.732 |
| 2023-01-01 |  44.764 |
| 2023-01-08 |  80.411 |
| 2023-01-08 |  52.183 |
| 2023-01-08 | 121.154 |
| 2023-01-08 |  53.603 |
| 2023-01-08 |  42.236 |
| 2023-01-08 |  51.982 |

Variable Replicates Data {.table}

Table 10 shows the first 10 lines of the input data. The entire data set
consists of 40 runs with 1-6 replicates of the reference compound in
each run to illustrate the impact of variable replicates.

``` r

vReps <- cc_report(cc_variable, "Variable Replicates")
vReps$replicates$XbarChart
```

![Figure 9: Xbar chart of the variable replicate
data.](control-charting_files/figure-html/fig_vRepsXbarChart-1.png)

Figure 9: Xbar chart of the variable replicate data.

Whenever all or most of the runs contain replicates the webtool will
create both an Xbar chart (Figure 9) and an S chart. Since these charts
use all the replicate data, they should be examined first. As with the
constant replicate example, the data points are the mean values for each
run and the center line represents the population mean. The control
limits now vary according to the number of replicates within the run.
Generally as n increases, the control limits will get closer to the
center line (CL). There are also gaps in the control limits for the runs
with a single replicate because sd_(wi) can not be calculated for single
observations.

``` r

knitr::kable(head(vReps$replicates$XbarChartData, 10), digits = 3, caption = "Variable Replicates Xbar Chart Data")
```

| Run | n | Geo.Mean (Potency) | Center Line | LCL | UCL | Outside Limits | Longest Run | Maximum Run | Actual Crossings | Minimum Crossings | Mean Shift |
|:---|---:|---:|---:|---:|---:|:---|---:|---:|---:|---:|:---|
| 2023-01-01 | 4 | 48.295 | 51.534 | 28.040 | 94.714 | FALSE | 1 | 8 | 0 | NA | NA |
| 2023-01-08 | 6 | 62.539 | 51.534 | 31.852 | 83.379 | FALSE | 1 | 8 | 1 | 0 | FALSE |
| 2023-01-15 | 2 | 34.229 | 51.534 | 19.075 | 139.228 | FALSE | 1 | 8 | 2 | 0 | FALSE |
| 2023-01-22 | 6 | 65.212 | 51.534 | 31.852 | 83.379 | FALSE | 1 | 8 | 3 | 0 | FALSE |
| 2023-01-29 | 2 | 48.148 | 51.534 | 19.075 | 139.228 | FALSE | 1 | 8 | 4 | 0 | FALSE |
| 2023-02-05 | 2 | 50.487 | 51.534 | 19.075 | 139.228 | FALSE | 2 | 8 | 4 | 1 | FALSE |
| 2023-02-12 | 1 | 79.035 | 51.534 | NA | NA | NA | 2 | 8 | 5 | 1 | FALSE |
| 2023-02-19 | 3 | 65.693 | 51.534 | 24.820 | 107.002 | FALSE | 2 | 8 | 5 | 1 | FALSE |
| 2023-02-26 | 3 | 51.079 | 51.534 | 24.820 | 107.002 | FALSE | 2 | 8 | 6 | 2 | FALSE |
| 2023-03-05 | 6 | 47.379 | 51.534 | 31.852 | 83.379 | FALSE | 2 | 8 | 6 | 2 | FALSE |

Variable Replicates Xbar Chart Data {.table}

The statistics for each run in the Xbar chart are shown in Table 11
along with the run and signal flags. NA values in the Control Limit
columns will occur when a run contains only a single value for the
reference compound and the sd_(wi) can not be calculated with this
method.

``` r

vReps$replicates$SChart
```

![Figure 10: S chart of the variable replicate
data.](control-charting_files/figure-html/fig_vRepsSChart-1.png)

Figure 10: S chart of the variable replicate data.

The S chart in Figure 10 is conceptually similar to the S chart
described in the constant replicates example. As with the Xbar chart,
the control limits vary with the number of replicates in each run. There
will also be missing data points for any runs with a single replicate,
since there is no sd_(wi) associated with these runs.

``` r

knitr::kable(head(vReps$replicates$SChartData, 10), digits = 3, caption = "Variable Replicates S Chart Data")
```

| Run | n | Std.Dev. (fold) | Center Line | LCL | UCL | Outside Limits | Longest Run | Maximum Run | Actual Crossings | Minimum Crossings | Mean Shift |
|:---|---:|---:|---:|---:|---:|:---|---:|---:|---:|---:|:---|
| 2023-01-01 | 4 | 1.239 | 1.453 | 1.000 | 2.333 | FALSE | 1 | 8 | 0 | NA | NA |
| 2023-01-08 | 6 | 1.471 | 1.453 | 1.011 | 2.088 | FALSE | 1 | 8 | 1 | 0 | FALSE |
| 2023-01-15 | 2 | 1.921 | 1.453 | 1.000 | 3.391 | FALSE | 2 | 8 | 1 | 0 | FALSE |
| 2023-01-22 | 6 | 1.436 | 1.453 | 1.011 | 2.088 | FALSE | 2 | 8 | 2 | 0 | FALSE |
| 2023-01-29 | 2 | 2.649 | 1.453 | 1.000 | 3.391 | FALSE | 2 | 8 | 3 | 0 | FALSE |
| 2023-02-05 | 2 | 1.044 | 1.453 | 1.000 | 3.391 | FALSE | 2 | 8 | 4 | 1 | FALSE |
| 2023-02-12 | 1 | NA | 1.453 | NA | NA | NA | 2 | 8 | 4 | 1 | FALSE |
| 2023-02-19 | 3 | 1.610 | 1.453 | 1.000 | 2.612 | FALSE | 2 | 8 | 5 | 1 | FALSE |
| 2023-02-26 | 3 | 1.654 | 1.453 | 1.000 | 2.612 | FALSE | 2 | 8 | 5 | 1 | FALSE |
| 2023-03-05 | 6 | 1.492 | 1.453 | 1.011 | 2.088 | FALSE | 2 | 8 | 6 | 2 | FALSE |

Variable Replicates S Chart Data {.table}

Table 12 shows the underlying statistics for each run. Runs with a
single value for the reference compound will have NA values for the Std.
Dev. and Control Limits colums, since sd_(wi) can not be calculated with
this method.

While they only use the data from the first replicate of each run,
Individuals and Moving Range charts are produced whenever there is at
least one run with a single replicate of the reference compound. This
may help to fill the gaps that appear in the Xbar and S charts.
Additionally, whenever the majority of the runs have a single replicate
of the reference compound, the Individual and Moving Range charts will
be the only control charts generated by the webtool.

``` r

vReps$individuals$IChart
```

![Figure 11: Individuals chart of the variable replicate
data.](control-charting_files/figure-html/fig_vRepIChart-1.png)

Figure 11: Individuals chart of the variable replicate data.

Figure 11 shows the Individuals chart from the same data set. The
control limits are now constant values and cover a broader range than in
the Xbar chart. The data points for each run also appear to be more
variable than in the Xbar chart. It appears that a run in July almost
reaches the upper control limit, but a comparison with Figure 9 shows
that the same run is well controlled with the run mean near the center
line. The control limits also are reduced around this point, suggesting
that the first replicate in this run was just a high value, but within
the expected within run variation.

``` r

knitr::kable(head(vReps$individuals$IChartData, 10), digits = 3, caption = "Variable Replicates Individuals Chart Data")
```

| Run | n | Potency | Center Line | LCL | UCL | Outside Limits | Longest Run | Maximum Run | Actual Crossings | Minimum Crossings | Mean Shift |
|:---|---:|---:|---:|---:|---:|:---|---:|---:|---:|---:|:---|
| 2023-01-01 | 1 | 63.106 | 50.112 | 18.08 | 138.893 | FALSE | 1 | 8 | 0 | NA | NA |
| 2023-01-08 | 1 | 80.411 | 50.112 | 18.08 | 138.893 | FALSE | 1 | 8 | 1 | 0 | FALSE |
| 2023-01-15 | 1 | 54.305 | 50.112 | 18.08 | 138.893 | FALSE | 1 | 8 | 2 | 0 | FALSE |
| 2023-01-22 | 1 | 88.458 | 50.112 | 18.08 | 138.893 | FALSE | 1 | 8 | 3 | 0 | FALSE |
| 2023-01-29 | 1 | 24.178 | 50.112 | 18.08 | 138.893 | FALSE | 2 | 8 | 3 | 0 | FALSE |
| 2023-02-05 | 1 | 52.064 | 50.112 | 18.08 | 138.893 | FALSE | 2 | 8 | 3 | 1 | FALSE |
| 2023-02-12 | 1 | 79.035 | 50.112 | 18.08 | 138.893 | FALSE | 2 | 8 | 4 | 1 | FALSE |
| 2023-02-19 | 1 | 41.736 | 50.112 | 18.08 | 138.893 | FALSE | 2 | 8 | 5 | 1 | FALSE |
| 2023-02-26 | 1 | 90.676 | 50.112 | 18.08 | 138.893 | FALSE | 2 | 8 | 6 | 2 | FALSE |
| 2023-03-05 | 1 | 44.235 | 50.112 | 18.08 | 138.893 | FALSE | 2 | 8 | 7 | 2 | FALSE |

Variable Replicates Individuals Chart Data {.table}

The data and statistics are shown in Table 13. Since this method uses
only the first replicate in every run, there are no gaps in the graph or
NA values in the data table.

``` r

vReps$individuals$MRChart
```

![Figure 12: Moving Range chart of the variable replicate
data.](control-charting_files/figure-html/fig_vRepMRChart-1.png)

Figure 12: Moving Range chart of the variable replicate data.

The Moving Range plot, Figure 12, provides an view of the within run
variability without any gaps for the runs with singlet data.

``` r

knitr::kable(head(vReps$individuals$MRChartData, 10), digits = 3, caption = "Variable Replicates MR Chart Data")
```

| Run | n | MR(fold) | Center Line | LCL | UCL | Outside Limits | Longest Run | Maximum Run | Actual Crossings | Minimum Crossings | Mean Shift |
|:---|---:|---:|---:|---:|---:|:---|---:|---:|---:|---:|:---|
| 2023-01-01 | 1 | NA | 1.467 | 1 | 3.498 | NA | 1 | 8 | 0 | NA | NA |
| 2023-01-08 | 1 | 1.274 | 1.467 | 1 | 3.498 | FALSE | 1 | 8 | 0 | NA | NA |
| 2023-01-15 | 1 | 1.481 | 1.467 | 1 | 3.498 | FALSE | 1 | 8 | 1 | 0 | FALSE |
| 2023-01-22 | 1 | 1.629 | 1.467 | 1 | 3.498 | FALSE | 2 | 8 | 1 | 0 | FALSE |
| 2023-01-29 | 1 | 3.659 | 1.467 | 1 | 3.498 | TRUE | 3 | 8 | 1 | 0 | FALSE |
| 2023-02-05 | 1 | 2.153 | 1.467 | 1 | 3.498 | FALSE | 3 | 8 | 1 | 0 | FALSE |
| 2023-02-12 | 1 | 1.518 | 1.467 | 1 | 3.498 | FALSE | 3 | 8 | 2 | 1 | FALSE |
| 2023-02-19 | 1 | 1.894 | 1.467 | 1 | 3.498 | FALSE | 3 | 8 | 3 | 1 | FALSE |
| 2023-02-26 | 1 | 2.173 | 1.467 | 1 | 3.498 | FALSE | 3 | 8 | 3 | 1 | FALSE |
| 2023-03-05 | 1 | 2.050 | 1.467 | 1 | 3.498 | FALSE | 3 | 8 | 3 | 2 | FALSE |

Variable Replicates MR Chart Data {.table}

Table 14 shows the associated data and statistics for the Moving Range
plot.

``` r

vReps$msr$MSRChart
```

![Figure 13: MSR chart of the variable replicate
data.](control-charting_files/figure-html/fig_vRepsMSRChart-1.png)

Figure 13: MSR chart of the variable replicate data.

The MSR plot, Figure 13, uses all the available replicate data and can
be interpreted as described in the constant replicates example. Since
most of the runs include replicates, it does not have the sample size
issues discussed in the single replicate example.

``` r

knitr::kable(head(vReps$msr$MSRData, 10), digits = 3, caption = "Variable Replicates MSR Data")
```

| Run        | Cumulative MSR | Last 6 Runs MSR |
|:-----------|---------------:|----------------:|
| 2023-02-05 |           3.31 |            3.31 |
| 2023-02-12 |           3.28 |            3.57 |
| 2023-02-19 |           3.28 |            3.82 |
| 2023-02-26 |           3.28 |            3.36 |
| 2023-03-05 |           3.24 |            3.48 |
| 2023-03-12 |           3.10 |            2.79 |
| 2023-03-19 |           3.08 |            2.90 |
| 2023-03-26 |           3.21 |            3.12 |
| 2023-04-02 |           3.19 |            2.85 |
| 2023-04-09 |           3.23 |            2.81 |

Variable Replicates MSR Data {.table}

Table 15 shows the MSR values after each run.

## Case Studies

### Establishing Control Limits

The best practice is to update the control charts for an assay after
each run to determine if the experiment was successful. However, it ia
important to remember that the control parameters will change with each
additional run. These changes can be large over the first few runs. For
this reason, control charts should not be used to pass or fail
individual runs, until there are at least 6 runs of historical data to
determine the control limits.

The following case study is based on the data from the Constant
Replicates example [Constant Replicate Number (Replicates
Report)](#sec-creps). Recall that this example had 6 replicates of the
reference compound in each run. In order to demonstrate the impact of
the number of replicates per run as well as the number of runs in the
data set, the subsets of the data with 1, 2, or 3 replicates per run as
well as the full set of 6 replicates are used in this case study.
Control chart parameters were calculated using only the runs up the
specified date, so the first data point represents the data from the
first 2 runs.

``` r

# Control chart parameters after each run, using only the runs up to it.
cc_params <- function(data, chart) {
  runs <- unique(data$Run)[-1]
  out <- lapply(runs, function(r) {
    d <- data[data$Run <= r, ]
    q <- suppressWarnings(
      qicharts2::qic(x = d$Run, y = log10(d$Data), chart = chart, return.data = TRUE)
    )
    q <- q[nrow(q), ]
    data.frame(Run = r, CL = 10^q$cl, LCL = 10^q$lcl, UCL = 10^q$ucl, n_Runs = q$n.obs)
  })
  do.call(rbind, out)
}

# Subsets of the constant replicates data with n = 1, 2 and 3 per run
rep_index <- ave(seq_len(nrow(cc_constant)), cc_constant$Run, FUN = seq_along)
cReps1 <- cc_constant[rep_index == 1, ]
cReps2 <- cc_constant[rep_index <= 2, ]
cReps3 <- cc_constant[rep_index <= 3, ]

xBarTL <- rbind(
  cbind(cc_params(cReps1, "i"), n = "n = 1"),
  cbind(cc_params(cReps2, "xbar"), n = "n = 2"),
  cbind(cc_params(cReps3, "xbar"), n = "n = 3"),
  cbind(cc_params(cc_constant, "xbar"), n = "n = 6")
)
knitr::kable(head(xBarTL[xBarTL$n == "n = 1", 1:5], 10), digits = 3, caption = "Individuals Chart Parameters")
```

| Run        |     CL |    LCL |     UCL | n_Runs |
|:-----------|-------:|-------:|--------:|-------:|
| 2023-01-08 | 47.991 |  3.895 | 591.330 |      2 |
| 2023-01-15 | 49.057 |  6.833 | 352.182 |      3 |
| 2023-01-22 | 51.415 | 12.162 | 217.351 |      4 |
| 2023-01-29 | 48.643 | 12.497 | 189.339 |      5 |
| 2023-02-05 | 45.348 | 13.751 | 149.542 |      6 |
| 2023-02-12 | 48.356 | 12.547 | 186.372 |      7 |
| 2023-02-19 | 50.985 | 15.810 | 164.420 |      8 |
| 2023-02-26 | 53.752 | 18.633 | 155.062 |      9 |
| 2023-03-05 | 56.460 | 21.574 | 147.758 |     10 |
| 2023-03-12 | 59.123 | 24.449 | 142.973 |     11 |

Individuals Chart Parameters {.table}

Table 16 shows the parameters for the Individuals Chart (n =1) data.
Since control charts require at least 2 runs, there are no parameters
for the first run in the data set and each date represents an increasing
number of total runs.

``` r

# Plot the first 15 runs of each parameter time line.
tl_plot <- function(tl, ylab) {
  tl <- do.call(rbind, lapply(split(tl, tl$n), head, 15))
  long <- data.frame(
    Run = rep(tl$Run, 3),
    n = rep(tl$n, 3),
    Line = rep(c("CL", "LCL", "UCL"), each = nrow(tl)),
    Value = c(tl$CL, tl$LCL, tl$UCL)
  )
  long$Lines <- ifelse(long$Line == "CL", "Center Line", "Control Limit")
  ggplot2::ggplot(long, ggplot2::aes(Run, Value, group = Line, color = Lines)) +
    ggplot2::geom_point(na.rm = TRUE) +
    ggplot2::geom_line(na.rm = TRUE) +
    ggplot2::scale_colour_manual(values = c("Center Line" = "mediumblue", "Control Limit" = "red")) +
    ggplot2::scale_y_continuous(trans = "log10") +
    ggplot2::facet_wrap(~n, scales = "free_y") +
    ggplot2::labs(y = ylab) +
    ggplot2::theme_linedraw() +
    ggplot2::theme(legend.position = "none")
}
tl_plot(xBarTL, "Potency") +
  ggplot2::labs(title = "Measurement Chart Parameters Time Lines")
```

![Figure 14: Control chart parameters vary with both the number of
replicates and the number of runs. This includes the Center Line (CL) in
blue, which is the mean Potency, and the Control Limits (UCL and LCL) in
red.](control-charting_files/figure-html/fig_xBarTL-1.png)

Figure 14: Control chart parameters vary with both the number of
replicates and the number of runs. This includes the Center Line (CL) in
blue, which is the mean Potency, and the Control Limits (UCL and LCL) in
red.

The variability in the parameters for the mean potency is shown in
Figure 14, for each data set with the center line (CL) in blue and the
control limits (UCL, LCL) in red. While all of the data sets show some
significant differences in the control limits in the first few runs,
they tend to converge to a steady state after about 6 runs (Note: 6 runs
is also the lower limit for MSR estimation). The differences between the
y-axes for the different runs also illustrates the impact of increasing
n on the parameter estimates.

``` r

sChartTL <- rbind(
  cbind(cc_params(cReps1, "mr"), n = "n = 1"),
  cbind(cc_params(cReps2, "s"), n = "n = 2"),
  cbind(cc_params(cReps3, "s"), n = "n = 3"),
  cbind(cc_params(cc_constant, "s"), n = "n = 6")
)
tl_plot(sChartTL, "Fold Std. Dev. (n = 1: Fold MR)") +
  ggplot2::labs(title = "Variability Chart Parameters Time Lines")
```

![Figure 15: Variability control chart parameters vary with both the
number of replicates and the number of runs: Center Line (CL) in blue,
Control Limits (UCL and LCL) in red. For n = 1 the chart is the fold
Moving Range; otherwise the fold Std.
Dev.](control-charting_files/figure-html/fig_sChartTL-1.png)

Figure 15: Variability control chart parameters vary with both the
number of replicates and the number of runs: Center Line (CL) in blue,
Control Limits (UCL and LCL) in red. For n = 1 the chart is the fold
Moving Range; otherwise the fold Std. Dev.

The variability charts in Figure 15 show a similar pattern with more
differences in the initial runs before converging towards more
consistent values in the later runs.

These plots illustrate why you should not use the control limits in the
initial runs of an assay to make pass/fail decisions about those runs.
Though, after sufficient data has been collected, you may recognize that
an early run was out of control. Additionally, as the number of runs
increases, the control limits will become less sensitive to changes in
assay performance. If the assay appears to be in control, this can be
mitigated by starting a new set of charts, with just the 10 most recent
runs to establish updated control limits.

### Outside Limits Flag

Ideally, a new control chart should be created and reviewed as soon as
possible after each run. If the data for the reference compound(s)
appear to be in control (no flags in the Mean Shift or Outside Limits
columns), then the experiment can be considered to be successful.

The Outside Limits flag is simply a test of the of the summary
statistics (mean and sd_(wi)) for each run within the entire data set.
These statistics are compared to their control limits (Equation 1),
which correspond to a 99% CI for the run statistic. If the run statistic
falls outside of these limits, it is flagged as being out of control.

If the reference compound out of control, the data from the entire
experiment may be suspect and further investigation is needed. It is
much easier to identify potential causes while the experimental details
are more readily available. If potential causes are identified (e.g. the
assayer observed something unusual during the assay) they can be
assessed for their impact on the whole experiment. Having a reference
compound on each plate allows individual plates to be passed or failed.
If there are are replicates within the run, but not on every plate, then
any plates between two passing replicates are considered suspect and if
there is only one instance of the reference compound in a run, then all
the plates in the run are suspect.

When a cause can not be easily identified, it is important to remember
that this simply might be random error and a repeat of the experiment
could resolve the problem. Simply repeating the experiment, may resolve
the issue. If it is not feasible to repeat the experiment with all of
the test samples, then the assay should be repeated with just the
reference compound(s) to confirm the problem, before making any changes
to the validated protocol.

``` r

outlierData <- cc_constant[cc_constant$Run <= as.Date("2023-05-21"), ]
outlier <- cc_replicates(outlierData, "Runs up to 2023-05-21")
outlier$XbarChart
```

![Figure 16: Outlier control
charts.](control-charting_files/figure-html/fig_outlier-1.png)

Figure 16: Outlier control charts.

``` r

outlier$SChart
```

![Figure 16: Outlier control
charts.](control-charting_files/figure-html/fig_outlier-2.png)

Figure 16: Outlier control charts.

Figure 16 shows the control charts for the suspect run. Since the last
data point in the Xbar chart falls just below the Lower Control Limit,
the run needs to be investigated. However, the S chart shows that the
variability for that run appears to fine, so it is possible that this is
simply random noise.

``` r

knitr::kable(cc_constant[cc_constant$Run == as.Date("2023-05-21"), ], digits = 3, caption = "Data for 5/21/2023")
```

| Run        |   Data |
|:-----------|-------:|
| 2023-05-21 | 26.139 |
| 2023-05-21 | 23.326 |
| 2023-05-21 | 50.447 |
| 2023-05-21 | 42.344 |
| 2023-05-21 | 28.130 |
| 2023-05-21 | 25.446 |

Data for 5/21/2023 {.table}

The next step would be to examine the individual replicates as shown in
Table 17. Only the replicates 3 and 4 are close to the expected value of
50, while the other 4 replicates are closer to half of the expected
value. At this point the individual curve fits could be examined for
possible outlier data points. It is possible that there could have been
an error in either the preparation of the reference compound or another
reagent for this experiment or a liquid handling problem with the
suspect plates. Unless the assayer observed something specific, there is
no assignable cause. At this point the best thing to run the experiment
again without making any changes to the protocol. In this case we know
from Figure 3 that the next run was fine. While the data from the other
samples in these experiments is not available, if there were results for
those test samples in other runs, a paired t-test or other analysis
might be used to confirm if there was an issue with the run in question.
For this reason, it would be important to document the suspected issues
with that run, in case of further issues with any of the data generated
in the experiment. It would also be recommended to rerun all of the test
samples from the suspected run at some point to confirm the test
results.

### Mean Shift Flag

The mean shift flag is used to identify suspicious trends in the data
related to a group of consecutive runs. This flag is based on the
assumption that the within run variability is random, therefore half of
the run statistics should be on either side of the population statistic
(Center Line). Conceptually this can be treated like coin flips. Overall
you expect half of the results will be heads or tails, but short streaks
of heads are not suspicious the the more times you flip the coin the
longer these streaks need to be for them to cause concern. This can be
tested statistically by looking at how many times the line connecting
the run summarized statistics cross the Center Line (population
statistic). This flag actually encompasses 2 measured parameters. The
first measurement is the observed number of times that the data line
crosses the center line and the second measurement is the number of
consecutive runs after the last crossing of the center line. These
measurements can be compared to test statistics based on the number of
runs in the data set to identify suspicious behavior (Anhøj and Olesen
2014).

The `cc_mean_shift` example data set shows the flag in action. The run
means drift above the Center Line in the last part of the data set, and
the flag turns on only at the run where the longest series of points on
one side of the Center Line exceeds the maximum expected for the number
of runs. Earlier runs keep a FALSE flag, so the run where the shift was
detected is easy to find. (The qicharts2 package marks every run in the
chart once the signal is triggered; assayqc evaluates the flag run by
run, using each run and the runs before it.)

``` r

shift <- cc_replicates(cc_mean_shift, "Mean Shift Example")
shift$XbarChart
```

![Xbar chart of the mean shift
example.](control-charting_files/figure-html/fig_meanShift-1.png)

Xbar chart of the mean shift example.

``` r

knitr::kable(tail(shift$XbarChartData, 8), digits = 3,
             caption = "Last 8 runs of the mean shift example Xbar chart data")
```

| Run | n | Geo.Mean (Potency) | Center Line | LCL | UCL | Outside Limits | Longest Run | Maximum Run | Actual Crossings | Minimum Crossings | Mean Shift |
|:---|---:|---:|---:|---:|---:|:---|---:|---:|---:|---:|:---|
| 2023-07-09 | 3 | 16.653 | 10.922 | 5.985 | 19.934 | FALSE | 5 | 8 | 14 | 9 | FALSE |
| 2023-07-16 | 3 | 15.228 | 10.922 | 5.985 | 19.934 | FALSE | 5 | 8 | 14 | 10 | FALSE |
| 2023-07-23 | 3 | 18.301 | 10.922 | 5.985 | 19.934 | FALSE | 5 | 8 | 12 | 10 | FALSE |
| 2023-07-30 | 3 | 12.567 | 10.922 | 5.985 | 19.934 | FALSE | 6 | 8 | 14 | 11 | FALSE |
| 2023-08-06 | 3 | 14.653 | 10.922 | 5.985 | 19.934 | FALSE | 7 | 8 | 14 | 11 | FALSE |
| 2023-08-13 | 3 | 12.054 | 10.922 | 5.985 | 19.934 | FALSE | 8 | 8 | 14 | 11 | FALSE |
| 2023-08-20 | 3 | 17.549 | 10.922 | 5.985 | 19.934 | FALSE | 9 | 8 | 14 | 12 | TRUE |
| 2023-08-27 | 3 | 11.205 | 10.922 | 5.985 | 19.934 | FALSE | 10 | 8 | 14 | 12 | TRUE |

Last 8 runs of the mean shift example Xbar chart data {.table}

## Acknowledgement

The Assay Guidance Manual Webtools are supported by the Intramural
Research Program of the National Center for Advancing Translational
Sciences at the National Institutes of Health (ZIA TR000340).

## References

Anhøj, Jacob, and Anne Vingaard Olesen. 2014. “Run Charts Revisited: A
Simulation Study of Run Chart Rules for Detection of Non-Random
Variation in Health Care Processes.” *PLoS ONE* 9 (11): e113825.
<https://doi.org/10.1371/journal.pone.0113825>.

Beck, Benoit, Yun-Fei Chen, Walthere Dere, et al. 2004. *Assay
Operations for SAR Support*. Edited by Sarine Markossian, Abigail
Grossman, Michelle Arkin, et al. Eli Lilly & Company; the National
Center for Advancing Translational Sciences.
<https://www.ncbi.nlm.nih.gov/books/NBK91994/>.

Elassaiss-Schaap, Jeroen, and Kevin Duisters. 2020. “Variability in the
Log Domain and Limitations to Its Approximation by the Normal
Distribution.” *CPT: pharmacometrics & systems pharmacology* 9 (5):
245–57. <https://doi.org/10.1002/psp4.12507>.

Guthrie, William F. n.d. *NIST/SEMATECH e-Handbook of Statistical
Methods (NIST Handbook 151)*. <https://doi.org/10.18434/M32189>.

Haas, Joseph V., Brian J. Eastwood, Philip W. Iversen, Viswanath
Devanarayan, and Jeffrey R. Weidner. 2017. *Minimum Significant Ratio A
Statistic to Assess Assay Variability*. Edited by Sarine Markossian,
Abigail Grossman, Kyle Brimacombe, et al. Eli Lilly & Company; the
National Center for Advancing Translational Sciences.
<https://www.ncbi.nlm.nih.gov/books/NBK169432/>.

Iversen, Philip W., Benoit Beck, Yun-Fei Chen, et al. 2012. *HTS Assay
Validation*. Edited by Sarine Markossian, Abigail Grossman, Kyle
Brimacombe, et al. Eli Lilly & Company; the National Center for
Advancing Translational Sciences.
<https://www.ncbi.nlm.nih.gov/books/NBK83783/>.

Shewhart, W. A. 1926. “Quality Control Charts ¹.” *Bell System Technical
Journal* 5 (4): 593–603.
<https://doi.org/10.1002/j.1538-7305.1926.tb00125.x>.

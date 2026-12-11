# Replicate-Experiment

## Introduction

Statistical process control (SPC) is the use of statistical methods to
monitor and control the quality of processes. Though the tools were
initially developed and used for manufacturing, they have found
applications in many other areas where outcomes can be measured and
quality is valued, including scientific laboratories. Some of the most
common SPC tools include Run Charts, Control Charts, Experimental
Design, and Replicate-Experiment.

The Replicate-Experiment (Eastwood et al. 2006a) is based on
Bland-Altman difference analysis (Bland and Altman 1986) between two
sets of measurements and is used to assess either **repeatability** or
**reproducibility**. These terms have specific meanings in SPC.
**Repeatability** is the ability to produce comparable results within a
group of conditions (e.g. people, instruments, reagents,…), while
**reproducibility** refers to the ability to replicate results across
different conditions (e.g. between two assayers or pieces of equipment).
Initially repeatability should be demonstrated by having a scientist
test the same set of samples with 2 independently prepared sets of
working reagents/cells (note: these experiments can be performed at the
same time or on different days) on the same set of equipment. Once
repeatability has been established, reproducibility can be determined
between different assayers, pieces of equipment, or lots of reagents or
cells.

## Rationale

Replicate-Experiment studies (Iversen et al. 2012) are used to formally
evaluate the *within-run* assay variability and formally compare a new
assay to the existing (old) assay. They also allow a preliminary
assessment of the *overall* or *between-run* assay variability, but two
runs are not enough to adequately assess overall variability.
Post-production monitoring, such as Retrospective MSR analysis (Haas et
al. 2017) and Control Charts (Beck et al. 2017) are used to formally
evaluate the overall variability in the assay. Note that the
Replicate-Experiment study is a diagnostic and decision tool used to
establish that the assay is ready to go into production by showing that
the endpoints of the assay are repeatable over a range of values. It is
not intended as a substitute for post-production monitoring or to
provide an estimate of the overall Minimum Significant Ratio (MSR).

It may seem counter-intuitive to call the differences between two
independent assay runs as *within-run* variability. However, the
terminology results from how assay runs are defined. Experimental
variation is categorized into two distinct components: *between-run* and
*within-run* sources. Consider the following examples:

- If there is variation in the concentrations of buffer components
  between 2 runs, then the assay results could be affected. However,
  assuming that the same buffer is used with all compounds within one
  run, each compound will be equally affected and so the difference will
  only show up when comparing one run to another run, i.e. in two runs,
  one run will appear higher on average than the other run. This
  variation is called *between-run* variation.

- If the concentration of a compound in the stock plate varies from the
  target concentration then all wells where that compound is used will
  be affected. However, wells used to test other compounds will be
  unaffected. This type of variation is called *within-run* as the
  source of variation affects different compounds in the same run
  differently.

- Some sources of variability affect both within- and between-run
  variation. For example, if assay cells are plated and then incubated
  for 24-72 hours to achieve a target cell density taking into account
  the doubling time of the cells. If the doubling time equals the
  incubation time, and the target density is 30,000 cells/well, then
  15,000 cells/well are plated. But even if exactly 15,000 cells are
  placed in each well there won’t be exactly 30,000 cells in each well
  after 24 hours. Some will be lower and some will be higher than the
  target. These differences are *within-run* as not all wells are
  equally affected. But also suppose in a particular run only 13,000
  cells are initially plated. Then the wells will on average have fewer
  than 30,000 cells after 24 hours, and since all cells are affected
  this is *between-run* variation. Thus cell density has both *within*-
  and *between*-run sources of variation.

The total variation is the sum of both sources of variation. When
comparing two compounds across runs, one must take into account both the
*within-run* and *between-run* sources of variation. But when comparing
two compounds in the same run, one must only take into account the
*within-run* sources, since, by definition, the *between-run* sources
affect both compounds equally.

In a Replicate-Experiment study, the *between-run* sources of variation
cause one run to be on average higher than the other run. However, it
would be very unlikely that the differences between the two runs were
exactly the same for every compound in the study. These individual
compound “differences from the average difference” are caused by the
*within-run* sources of variation. The higher the within-run variability
the greater the individual compound variation in the assay runs.

**The analysis approach used in the Replicate-Experiment study is to
estimate and factor out between-run variability, and then estimate the
magnitude of within-run variability.**

## Experimental Procedure

The Replicate-Experiment is intended to be easy to execute with a modest
resource commitment. Most executions can be performed with 2-4 assay
plates. It is most commonly run in the potency mode, though it can be
run in efficacy mode to gain a better understanding of assay variability
across the dynamic range of the assay or facilitate the interpretation
of screening results.

The potency mode is ideally run with 20-30 active compounds with a broad
range of potencies and the potencies should be well spaced across the
range of values. If this number of active compounds is not available,
then it can be run with a smaller set of compounds in replicate, with
each replicate treated as an independent sample (e.g. 5 compounds with 5
separate replicate dilutions).

In the efficacy mode, it is particularly important to have samples where
the activity spans the dynamic range of the assay. Often the variability
of measurements will not be constant across the dynamic range of the
assay. For this reason, efficacy studies should not be conducted with
random screening plates, since most compounds will be inactive and could
skew the assessment. It may be simpler to use a small number of active
compounds in a dilution series, as if for a potency determination, but
treat each dilution as an independent sample for the efficacy analysis.
This will ensure that the data cover the entire dynamic range of the
assay with just a few compounds.

Initially **repeatability** should be demonstrated with identical
compounds tested with 2 independently prepared sets of reagents/cells.
Once **repeatability** has been demonstrated for a protocol, it is ready
for routine testing. The assay should be monitored to ensure it behaves
as validated. This can include any or all of the following methods:

- Control charting reference compound(s) (Beck et al. 2017).

- Retrospective MSR analysis (Haas et al. 2017).

- Periodic retests of the samples used in previous Replicate-Experiments
  to compare to previous data (Eastwood et al. 2006b).

The Replicate-Experiment is also used to validate minor assay changes
such as new assayers, equipment substitutions, or changes to lots of
reagents or cells. In this case, the data from identical samples is
compared in the current and new formats. Historical data can be used for
the current format, as long as it comes from a single experiment.

## Data Analysis

The statistical analysis assumes that any measurement errors are
normally distributed. While this is true for efficacy data, potency data
is log-normal. This means that potency data must first be transformed to
their log₁₀ values before the analysis. After that transformation the
analysis methods are the same:

1.  For each pair of compound measurements, calculate the mean =
    (meas1 + meas2)/2 and the difference = (meas1 - meas2). *Note when
    these values are transformed back to the linear scale for potency
    data they will generate the geometric mean and the ratio, since
    log(meas1) - log(meas2) = log(meas1/meas2).*

2.  Calculate the mean ($`\bar{d}`$) and standard deviation (sd) for the
    set of the difference values.

3.  Calculate the difference limits $`DLs = \bar{d}\pm2sd/\sqrt{n}`$
    where n is the number of compounds tested. This is the 95%
    confidence interval for the mean difference.

4.  Calculate limits of agreement $`LSAs = \bar{d}\pm2sd`$. Most of the
    individual compound differences (~95%) should fall within these
    limits.

5.  Samples outside the agreement limits are flagged. For potency data
    these are labelled “Outside LsA” (Outside the Limits of Agreement)
    and for efficacy data they are labelled “Outlier”. Since these
    values are 2sd outliers, it is expected that 5% of the data to be
    flagged if the data follow a normal distribution. This is not a flag
    for automatically excluding data.

6.  Calculate the Minimum Significant Difference $`MSD = 2sd`$. This is
    the minimum difference between two compounds that is statistically
    significant.

7.  For potency data all statistics are transformed back to linear scale
    and differences become ratios (e.g. Minimum Significant Ratio,
    $`MSR = 10^{MSD}`$).

## Interpretation

The Replicate-Experiment is based on two assumptions:

1.  The variability in the measurements of all the samples is
    equivalent.

2.  The variability is normally distributed.

``` r

area <- function(from, to, fill) {
  stat_function(fun = dnorm, geom = "area", fill = fill, xlim = c(from, to))
}
ggplot(data.frame(x = c(-4, 4)), aes(x)) +
  stat_function(fun = dnorm, geom = "line", xlim = c(-4, 4)) +
  area(-0.2, 0.2, "blue") +
  geom_text(x = 0, y = .2, label = "Diff. Limits", angle = 90, color = "white") +
  area(0.15, 2, "green") + geom_text(x = 0.8, y = .15, label = "Agree") +
  area(-2, -0.2, "green") + geom_text(x = -0.8, y = .15, label = "Agree") +
  area(2, 4, "red") + geom_text(x = 2.15, y = .1, label = "LSA") +
  area(-4, -2, "red") + geom_text(x = -2.2, y = .1, label = "LSA") +
  xlim(-4, 4) +
  labs(title = "Replicate-Experiment Difference Distribution",
       x = "Standard Deviation", y = "") +
  scale_y_continuous(breaks = NULL) +
  theme_linedraw()
```

![Figure 1: Difference Distribution for
Replicate-Experiment.](replicate-experiment_files/figure-html/fig_diffdist-1.png)

Figure 1: Difference Distribution for Replicate-Experiment.

Figure 1 illustrates the distribution of difference values along with
the associated analysis statistics. The difference limits are derived
from the standard error of the mean (SEM) and represent a 95% Confidence
Interval (CI) around the mean difference. If the difference limits
include 0, then there is no discernible systematic bias between the
first and second measurements. **Note: As the number of samples
increases, a few samples may fall outside the LSA due to random
variation, especially if they are just outside of the LSA. If outliers
are to be excluded, start with the most extreme differences. Only
obvious outliers or those with an assignable cause should be removed.**

### Variability of Data Sets

The two most common types of data reported from *in vitro* bioassays are
efficacy and potency. Understanding the variability of these data types
is essential for the interpretation of Replicate-Experiment results.

#### Efficacy

**Efficacy** measures the magnitude of an **effect** at a given
concentration and is usually what is directly measured in an assay well.
The variability in efficacy measurements is normally distributed at a
given concentration, though this variability may change across the
dynamic range of the assay. There are two primary factors that can
contribute to this. The first is the detection method. For example
fluorescence intensity often exhibits a constant coefficient of
variation (cv) across the dynamic range, while the standard deviation
(sd) of ratiometric fluorescence polarization measurements is more
constant. Second, the sigmoidal nature of most dose-response curves
means that the variability of individual efficacy measurements will be
greatest around the inflection point in the curve, due to the effect
that small differences in sample concentration can exhibit. While it is
difficult to predict the overall effect in advance, the
Replicate-Experiment with samples across the full dynamic range of the
assay should indicate whether the data can be treated as a single
population or should be divided into more discrete populations
(e.g. inactive, moderately active, highly active).

#### Potency Data

**Potency** data are the **concentration** of a substance that elicits a
specified efficacy. These are generated by fitting
concentration-response curves to the Hill equation (Y vs log(X)) to
determine the binding constant and slope. While AC₅₀ values are used for
the examples, any potency measurement (K_(i), LD₈₀, etc.) can be used.

Potency values generally follow a log-normal distribution
(Elassaiss-Schaap and Duisters 2020). In other words, log transformed
potency values are normally distributed. Potency values are determined
from the efficacy plotted at log(concentration), which is often
represented as an x-axis with a log scale. Therefore when doing a
statistical analysis, which assumes the data are normally distributed,
the analysis must be done with log transformed potency values.

``` r

logPot <- rnorm(n = 10000, mean = 2, sd = log10(1.5))
potData <- data.frame(Pot = 10^logPot, logPot = logPot)

ggplot(potData, aes(x = Pot)) +
  geom_density() +
  labs(title = "A: Potency Data", x = "Potency") +
  xlim(0, 400) +
  theme_linedraw()
ggplot(potData, aes(x = logPot)) +
  geom_density() +
  labs(title = "B: log(Potency) Data", x = "log10(Potency)") +
  theme_linedraw()
ggplot(potData, aes(x = Pot)) +
  geom_density() +
  scale_x_continuous(trans = "log10") +
  labs(title = "C: Potency Data + Scale Transform", x = "Potency") +
  theme_linedraw()
```

![Figure 2: Potency data is log-normal: (A) potency, (B) log10(potency),
(C) potency on a log-scaled
axis.](replicate-experiment_files/figure-html/fig_logNormPlot-1.png)![Figure
2: Potency data is log-normal: (A) potency, (B) log10(potency), (C)
potency on a log-scaled
axis.](replicate-experiment_files/figure-html/fig_logNormPlot-2.png)![Figure
2: Potency data is log-normal: (A) potency, (B) log10(potency), (C)
potency on a log-scaled
axis.](replicate-experiment_files/figure-html/fig_logNormPlot-3.png)

Figure 2: Potency data is log-normal: (A) potency, (B) log10(potency),
(C) potency on a log-scaled axis.

A simulated data set of 10,000 potency measurements of a compound with a
true potency of 100 nM was used to illustrate some of the properties of
log-normal data. Figure 2 shows several views of the data distribution.
Panel A represents the original data values plotted on a linear axis.
Panel B is the log₁₀ transformed potency data and exhibits the expected
normal distribution centered on 2 (log₁₀(100) = 2). Panel C is the
original data plotted with a log₁₀ transformed axis, which now appears
to be normally distributed. Transforming the axis spacing for log-normal
data facilitates visualization of the variability in the data. The true
potency of 100 is the geometric mean of the data set and should be the
median in the distribution of the original data. Note that the peak of
the original data is less than the geometric mean, since the data is
right skewed. This skew in the linear potency data illustrates why
geometric means, rather than arithmetic means, are used for summarizing
potency data. The geometric mean corresponds to the center of the
log-normal data distribution.

This log-normal data distribution means that the data analysis must be
performed on log(Potency) data as described in [Data
Analysis](#sec-data_analysis). This ensures that the differences will be
normally distributed as shown in Figure 1. These are then converted back
to the linear scale for reporting, so differences are transformed to
ratios and a difference of 0 becomes a ratio of 1. These transformed
values are also log-normal so the axis scales are log transformed for
graphing. **Note: If potency has already been transformed into a log
scale (eg. pK_(a) or log(IC₅₀) it should be analyzed in the
[Replicate-Experiment web tool](https://agm.ncats.nih.gov/app/) with the
Efficacy setting.**

### Bland-Altman Plot

The Replicate-Experiment has three primary assumptions. The first
assumption is that the differences between each pair of measurements
should be random and normally distributed, Second, the variability is
consistent across the range of measured values. Finally, the mean
difference for the set of paired measurements should be 0 (or 1 for
ratios), if the measured values are equivalent. Bland-Altman plots
(Bland and Altman 1986) can be used to examine the assumptions in the
Replicate-Experiment. In this plot, the x-axis is the mean of the
measurement with the measurement difference on the y-axis.

``` r

mdData <- sim_msd(100, msd = 20, shift = 2)
mdData$Mean <- (mdData$Exp1 + mdData$Exp2) / 2
mdData$Difference <- mdData$Exp1 - mdData$Exp2
knitr::kable(head(mdData, 6), caption = "Bland-Altman Data")
```

|  Sample |      Exp1 |      Exp2 |      Mean |  Difference |
|--------:|----------:|----------:|----------:|------------:|
| 3385831 | -17.15752 | -11.71824 | -14.43788 |  -5.4392796 |
| 1961622 | 121.89772 | 105.55348 | 113.72560 |  16.3442370 |
| 2230524 |  24.00420 |  34.02020 |  29.01220 | -10.0159997 |
| 2541955 |  38.02968 |  22.48166 |  30.25567 |  15.5480202 |
| 6739160 | 115.81313 | 111.05697 | 113.43505 |   4.7561610 |
| 3535639 | -20.02198 | -19.55563 | -19.78881 |  -0.4663488 |

Bland-Altman Data {.table}

A sample data set of 100 samples tested twice can be used to illustrate
these concepts. Using just the first 2 steps in [Data
Analysis](#sec-data_analysis) will produce a table with the measurements
for each sample along with the mean and difference for each pair as
shown in Table 1.

``` r

ggplot(mdData, aes(x = Difference)) +
  geom_histogram(bins = 13) +
  theme_linedraw()
```

![Figure 3: Histogram of Difference
Values.](replicate-experiment_files/figure-html/fig_baHist-1.png)

Figure 3: Histogram of Difference Values.

A histogram of the difference values for each pair of samples is
centered around 0 and the distribution is roughly normal as shown in
Figure 3.

``` r

mdStats <- repexp_stats(mdData)

band <- function(ymin, ymax, fill) {
  annotate(geom = "rect", xmin = -50, xmax = 150, ymin = ymin, ymax = ymax,
           fill = fill, linetype = 0)
}
ggplot(mdData, aes(x = Mean, y = Difference)) +
  band(mdStats$LDL, mdStats$UDL, "blue") +
  band(mdStats$UDL, mdStats$ULA, "green") +
  band(mdStats$LLA, mdStats$LDL, "green") +
  band(mdStats$ULA, 90, "red") +
  band(-90, mdStats$LLA, "red") +
  geom_point() +
  coord_fixed(ratio = 0.6, xlim = c(-50, 150), ylim = c(-90, 90), expand = FALSE) +
  labs(title = "A", y = "Difference (std. dev.)") +
  theme_linedraw() +
  theme(axis.text = element_blank())
```

![Figure 4: Bland-Altman Plots: (A) regions of the difference
distribution, (B) the mean-difference plot drawn by
repexp_efficacy().](replicate-experiment_files/figure-html/fig_baplot-1.png)

Figure 4: Bland-Altman Plots: (A) regions of the difference
distribution, (B) the mean-difference plot drawn by repexp_efficacy().

``` r

mdResult <- repexp_efficacy(mdData[, c("Sample", "Exp1", "Exp2")])
mdResult$MDPlot + labs(title = "B")
```

![Figure 4: Bland-Altman Plots: (A) regions of the difference
distribution, (B) the mean-difference plot drawn by
repexp_efficacy().](replicate-experiment_files/figure-html/fig_baplot-2.png)

Figure 4: Bland-Altman Plots: (A) regions of the difference
distribution, (B) the mean-difference plot drawn by repexp_efficacy().

The summarized data for each pair can then be visualized using
Bland-Altman plot with the Mean on the x-axis and the Difference on the
y-axis. Figure 4 Panel A shows a simulated data set where the y-axis is
scaled in units of standard deviation similar to Figure 1 with the same
color scheme. Panel B shows the same data but the y-axis is now scaled
to the actual difference values, rather than standard deviations. The
x-axis spreads the data across the dynamic range of the measurements, so
it’s possible to visualize if the variation is distributed equally
across this range. The difference values should cluster near 0 on the
y-axis with fewer points as you increase the distance from 0. Panel B
shows a more conventional representation. There is a reference line for
0 as well as lines to indicate the mean difference, the difference
limits, and the limits of statistical agreement. About half of the data
points should be on either side of the mean difference line.

While the standard Bland-Altman plot is appropriate for efficacy data or
log transformed potency data, it must be modified to display potency
data in the original concentration units. The x-axis is log transformed
and the ratio of the two measurements is plotted on the y-axis (see
[Potency Data](#sec-potency-data)).

### Correlation plot

Correlation plots directly comparing the measurement values for each
sample between the 2 experiments are also useful.

``` r

mdResult$CorrPlot
```

![Figure 5: Correlation
plot.](replicate-experiment_files/figure-html/fig_corrPlot-1.png)

Figure 5: Correlation plot.

Figure 5 shows the correlation between the two experiments using
Spearman’s method. This rank correlation is appropriate for efficacy
data and log transformed potency data. To view potency data in the
original concentration units, both the x-axis and y-axis should be log
transformed to see a rank correlation.

## Examples

All the visualizations and tables below were created with the
[Replicate-Experiment web tool](https://agm.ncats.nih.gov/app/), which
also adds sample labels to any data outside of the Agreement Limits.

### Efficacy - Constant SD

Efficacy measurements can be made with raw data from a detector or data
which has been normalized (e.g. % Activity) using plate controls.
Normalized data is preferred, since it provides biological context and
facilitates comparisons across the lifetime of an assay. ***Note all the
example data sets are % activity, where the vehicle control is set to
0.***

Generally, efficacy experiments can be performed with a single plate of
samples tested twice. Even a 96-well plate with control wells will
provide enough samples for a good statistical analysis. This data set
represents 320 samples tested in 2 independent experiments.

This data set represents efficacy data with a constant sd, as described
in [Efficacy](#sec-effvar).

``` r

knitr::kable(head(re_efficacy, 6), caption = "Uploaded Data")
```

| Sample  |       Exp1 |       Exp2 |
|:--------|-----------:|-----------:|
| 7032194 | 115.044632 | 118.490663 |
| 2451491 |  -7.202141 |   1.521088 |
| 1771761 |  35.259537 |  44.730147 |
| 2769859 |  20.962247 |  23.343281 |
| 3779070 | 106.162994 | 108.951022 |
| 7853477 |  -7.261590 | -19.891421 |

Uploaded Data {.table}

Table 2 shows the data from the first 6 samples. The data is simply the
sample identifiers (numeric or character) and the measured activity
values for the 2 experiments.

``` r

eff <- repexp_efficacy(re_efficacy)
knitr::kable(head(eff$Data, 6), caption = "Calculated Data")
```

| Sample  |   Exp1 |   Exp2 |   Mean | Difference | toExclude | asControl | Outlier | Label | Class |
|:--------|-------:|-------:|-------:|-----------:|:----------|:----------|:--------|:------|:------|
| 7032194 | 115.00 | 118.00 | 117.00 |      -3.45 | NA        | NA        | FALSE   | NA    | NA    |
| 2451491 |  -7.20 |   1.52 |  -2.84 |      -8.72 | NA        | NA        | FALSE   | NA    | NA    |
| 1771761 |  35.30 |  44.70 |  40.00 |      -9.47 | NA        | NA        | FALSE   | NA    | NA    |
| 2769859 |  21.00 |  23.30 |  22.20 |      -2.38 | NA        | NA        | FALSE   | NA    | NA    |
| 3779070 | 106.00 | 109.00 | 108.00 |      -2.79 | NA        | NA        | FALSE   | NA    | NA    |
| 7853477 |  -7.26 | -19.90 | -13.60 |      12.60 | NA        | NA        | FALSE   | NA    | NA    |

Calculated Data {.table style="width:100%;"}

Once the data have been uploaded, the Replicate-Experiment calculations
are displayed as shown in Table 3. This data now includes the Mean and
Difference values as well as Class, in addition to the original data.
The Class column identifies samples that fall outside the agreement
limits with the label “Outlier”. This table is fully sortable in the web
tool. ***Note. While the input data may contain any number of digits
after the decimal point and are used for the analysis, calculated values
and statistics are displayed to 3 significant digits*** (Dahlin et al.
2019)***.***

``` r

eff$MDPlot
```

![Figure 6: Mean-Difference plot of efficacy data (sd
constant).](replicate-experiment_files/figure-html/fig_effMDplot-1.png)

Figure 6: Mean-Difference plot of efficacy data (sd constant).

The Bland-Altman plot (Figure 6) shows that the variation is consistent
across the range of measured values with most of the difference values
close to the reference line at 0. The statistics in the plot are based
on the distribution in Figure 1.

``` r

knitr::kable(eff$Stats, caption = "Efficacy Stats")
```

|   n | MeanDiff |  MSD |   LDL |  UDL |   LLA |  ULA |     r |
|----:|---------:|-----:|------:|-----:|------:|-----:|------:|
| 320 |  -0.0018 | 21.1 | -1.16 | 1.16 | -21.1 | 21.1 | 0.969 |

Efficacy Stats {.table}

The statistics for the Bland-Altman plot are shown in Table 4. There are
17 samples with differences outside of the agreement limits (95% CI)
which are flagged and labelled in the report graphs. This is close to
the expected value of 16 for 320 samples. The MSD is 21.1 and recall
that MSD equals 2 standard deviations. It appears that all of the data
are within about 3 standard deviations, so none of the flagged samples
appear to be obvious outliers.

``` r

eff$CorrPlot
```

![Figure 7: Efficacy Correlation plot (sd
constant).](replicate-experiment_files/figure-html/fig_effcorrplot-1.png)

Figure 7: Efficacy Correlation plot (sd constant).

Figure 7 is a correlation plot of the two data sets with a unity
reference line and Spearman’s correlation coefficient. The data should
overlay the equality reference line.

The calculated data, plots, and statistics can be downloaded for
documentation and future reference.

### CV Constant

Often the variability in efficacy data varies across the dynamic range
of an assay and is better represented by the CV as discussed in
[Efficacy](#sec-effvar). Unfortunately this violates a primary
assumption in the analysis, making the replicate-experiment less useful.
This is illustrated in the following example, where the CV is 10% across
the assay range.

``` r

effCv <- repexp_efficacy(re_efficacy_cv)
effCv$MDPlot
```

![Figure 8: Mean Difference plot for an assay with 10%
CV.](replicate-experiment_files/figure-html/fig_effMDcv-1.png)

Figure 8: Mean Difference plot for an assay with 10% CV.

Figure 8 shows the variability increasing as the efficacy values
increase. This occurs in signal increase assays, where the raw data
values for the vehicle controls are smaller than those for active
samples. The pattern would be reversed for a signal decrease assay.

``` r

knitr::kable(effCv$Stats, caption = "Efficacy Stats (Constant CV)")
```

|   n | MeanDiff |  MSD |   LDL |   UDL |   LLA |  ULA |     r |
|----:|---------:|-----:|------:|------:|------:|-----:|------:|
| 320 |   -0.105 | 18.2 | -1.11 | 0.896 | -18.3 | 18.1 | 0.972 |

Efficacy Stats (Constant CV) {.table}

Table 5 shows the statistics associated with Figure 8. Since the
variability in the measurements is not constant across the dynamic range
of the assay, it violates one of the assumptions of the Bland-Altman
analysis, [Bland-Altman Plot](#sec-bland-altman-plot). Therefore these
statistics are not meaningful.

``` r

effCv$CorrPlot
```

![Figure 9: Correlation plot for an assay with 10%
CV.](replicate-experiment_files/figure-html/fig_effConstCVCorr-1.png)

Figure 9: Correlation plot for an assay with 10% CV.

The same pattern is observed in the correlation plot, Figure 9, with the
spread between experiments increasing as the efficacy increases.

Assays which show this behavior should not use the Replicate-Experiment
as a general measurement of uncertainty in the assay. However
Replicate-Experiments with the vehicle and active controls analyzed
separately can be useful to document that the assay is repeatable and
help to define the limits for activity.

### Potency

``` r

knitr::kable(head(re_potency, 6), caption = "Uploaded Data")
```

| Sample  |        Exp1 |       Exp2 |
|:--------|------------:|-----------:|
| 2455167 | 883.5903211 | 531.291306 |
| 2225318 |   0.3321872 |   1.037983 |
| 4625166 |   2.1683204 |   2.150842 |
| 9852359 |   2.5590097 |   2.064388 |
| 2107695 | 146.9397893 | 214.717512 |
| 7465843 |   0.0754664 |   0.080699 |

Uploaded Data {.table}

Below in Table 6 are the first 6 samples from an example experiment with
32 total samples. The data is simply the sample identifiers (numeric or
character) and the measured potency values for the 2 experiments. This
is all that is needed to upload for analysis.

The data analysis is similar to that used with efficacy data, except
that the potency values must first be transformed to their log₁₀ values,
so the variability will have a normal distribution for the statistical
analysis. Then the means and differences for the pairs of log₁₀(Potency)
values are determined along with the associated statistics as described
in [Data Analysis](#sec-data_analysis).

``` r

pot <- repexp_potency(re_potency)
knitr::kable(head(pot$Data, 6), caption = "Calculated Data")
```

| Sample | Exp1 | Exp2 | GeometricMean | Ratio | toExclude | asControl | Outlier | Label | Class |
|:---|---:|---:|---:|---:|:---|:---|:---|:---|:---|
| 2455167 | 884.0000 | 531.0000 | 685.000 | 1.660 | NA | NA | FALSE | NA | NA |
| 2225318 | 0.3320 | 1.0400 | 0.587 | 0.320 | NA | NA | TRUE | 2225318 | Outside LsA |
| 4625166 | 2.1700 | 2.1500 | 2.160 | 1.010 | NA | NA | FALSE | NA | NA |
| 9852359 | 2.5600 | 2.0600 | 2.300 | 1.240 | NA | NA | FALSE | NA | NA |
| 2107695 | 147.0000 | 215.0000 | 178.000 | 0.684 | NA | NA | FALSE | NA | NA |
| 7465843 | 0.0755 | 0.0807 | 0.078 | 0.935 | NA | NA | FALSE | NA | NA |

Calculated Data {.table}

Once the data have been uploaded, the Replicate-Experiment calculations
are displayed, as shown in Table 7. This data now includes the Geometric
Mean and Ratio values as well as Class, in addition to the original
data. The Geometric Mean and the Ratio represent the mean and difference
values for the log(Potency) data after they have been transformed back
to the original linear scale. Recall that
$`log(A) - log(B) = log(A/B)`$, so the difference between two log values
becomes a ratio, when anti-logged. Similarly, the mean of logs becomes a
geometric mean when anti-logged. The Class column identifies samples
that fall outside the Limits of Agreement with the label “Outside LsA”.
This table is fully sortable in the web tool. ***Note. While the input
data may contain any number of digits after the decimal point and are
used for the analysis, calculated values and statistics are displayed to
3 significant digits*** (Dahlin et al. 2019).

``` r

pot$MDPlot
```

![Figure 10: Mean-Ratio plot of potency
data.](replicate-experiment_files/figure-html/fig_potMD-1.png)

Figure 10: Mean-Ratio plot of potency data.

The Bland-Altman plot, Figure 10, for potency data uses the geometric
mean value of each data pair on the x-axis with the ratio between the
potencies represented on the y-axis. Both axes are plotted on the log
scale, as described in [Potency Data](#sec-potency-data). The data
points are centered around the reference line at ratio = 1 with about
half of the data on either side of the center. The variability is also
evenly distributed across the range of x values.

``` r

knitr::kable(pot$Stats, caption = "Potency Stats")
```

|   n | MeanRatio |  MSR |   LRL |  URL |  LLA |  ULA |     r |
|----:|----------:|-----:|------:|-----:|-----:|-----:|------:|
|  32 |      1.06 | 2.53 | 0.898 | 1.25 | 0.42 | 2.68 | 0.991 |

Potency Stats {.table}

The corresponding statistics are shown in Table 8. There is only a
single value labelled as Outside LsA in the Bland-Altman plot. This is
consistent with a data set of this size. The ratio for this sample,
while outside of the ratio limits, is close and thus not an obvious
outlier.

``` r

pot$CorrPlot
```

![Figure 11: Potency Correlation
plot.](replicate-experiment_files/figure-html/fig_potCorr-1.png)

Figure 11: Potency Correlation plot.

Figure 11 is a correlation plot of the two data sets with a unity
reference line and the Spearman correlation. The data should overlay the
equality reference line.

The calculated data, plots, and statistics can be downloaded for
documentation and future reference.

#### Acceptance Criteria

A Replicate-Experiment MSR $`\leq 3.0`$ and limits of agreement between
1/3 and 3 is generally acceptable for most assays. An MSR $`\leq 5.0`$
may be acceptable in a secondary assay, where the data will be used for
more categorical decisions (e.g. \> 100-fold selectivity vs. the primary
assay). If more precision is needed, that can be achieved by increasing
the number of times that each sample is independently tested. The MSR
calculation for the Replicate-Experiment assumes that most samples
tested will only be measured a single time. MSR is dependent upon the
number of routine replicates (Haas et al. 2017):
``` math
MSR = 10^{2\sqrt{2(s/\sqrt{n})}}
```

``` r

n <- 1:8
s <- log10(pot$Stats$MSR) / 2
MSRn <- 10^((2 * s) / sqrt(n))
knitr::kable(data.frame(N = n, MSR = round(MSRn, 2)), caption = "MSR values assuming different numbers of independent replicates")
```

|   N |  MSR |
|----:|-----:|
|   1 | 2.53 |
|   2 | 1.93 |
|   3 | 1.71 |
|   4 | 1.59 |
|   5 | 1.51 |
|   6 | 1.46 |
|   7 | 1.42 |
|   8 | 1.39 |

MSR values assuming different numbers of independent replicates {.table}

``` r

# repexp_potency() also returns this table for N = 1 to 6
pot$MSx_Tbl
```

    ## # A tibble: 1 × 6
    ##   `N = 1` `N = 2` `N = 3` `N = 4` `N = 5` `N = 6`
    ##     <dbl>   <dbl>   <dbl>   <dbl>   <dbl>   <dbl>
    ## 1    2.53    1.93    1.71    1.59    1.51    1.46

Table 9 shows the calculated MSR for different numbers of independent
replicates. The value of n indicates the number of different experiments
each compound should be tested in to reach the calculated MSR. The MSR
can be decreased significantly, if every sample is tested 2 or 3 times.

The Replicate-Experiment MSR applies to potency results for samples that
are tested once in a single experiment per sample. The MSR can be
decreased significantly if every sample is tested 2 or 3 times, and the
geomean potency is used to compare compounds. Both compounds being
compared have to have at least “N” repeats each (i.e., “N” = the
compound with fewest repeats). The MSR of Geometric Mean applies when
compounds are compared using the geometric mean IC50 per compound
(averaged across experiments). This calculation is only valid if the
results are obtained from independent experiments and not replicates
within the same experiment. The calculated MSR of Geometric Mean is the
smallest ratio of the geometric mean IC50s between two compounds that is
statistically discernable (a.k.a, statistically significant).

### Too Few Samples

Early in a project, it may be a struggle to identify a sufficient number
of validated, active samples to perform a Replicate-Experiment. Here is
an example where there are only 5 unique samples. Unfortunately, this
low sample number does not provide enough statistical power to obtain a
good estimate of the assay’s variability, so the Ratio Limits and MSR
can appear to be greater than their true values.

``` r

few <- repexp_potency(re_potency_few)
few$MDPlot
```

![Figure 12: Mean Ratio
plot.](replicate-experiment_files/figure-html/fig_baFewSmplPlot-1.png)

Figure 12: Mean Ratio plot.

``` r

knitr::kable(few$Stats, caption = "Potency Stats")
```

|   n | MeanRatio |  MSR |   LRL |  URL |   LLA |  ULA |   r |
|----:|----------:|-----:|------:|-----:|------:|-----:|----:|
|   5 |      1.16 | 10.1 | 0.275 | 4.88 | 0.114 | 11.7 |   1 |

Potency Stats {.table}

The Bland-Altman plot, Figure 12, and the associated statistics, Table
10, illustrate the problem. While the MSR appears to be high, we also
see that n is only 5, so there is probably not enough data to provide a
good estimate of the MSR.

``` r

few$CorrPlot
```

![Figure 13: Correlation
Plot.](replicate-experiment_files/figure-html/fig_fewCorr-1.png)

Figure 13: Correlation Plot.

The correlation plot (Figure 13) also shows that the correlation line
does not match the identity line and has more uncertainty.

Fortunately, there is a simple solution to this problem. Each sample can
be replicated multiple times on the plates. The replicate dose-response
curves are then analyzed as if they were from different samples.
Ideally, these replicate samples should be prepared independently, as if
they were unique compounds with their own dilution series. In this
example, the 5 unique samples were each replicated 6 times (e.g. sample
1 becomes 1A, 1B, 1C …). This produces 30 pairs of potency values for
the analysis.

``` r

fewRep <- repexp_potency(re_potency_few_rep)
fewRep$MDPlot
```

![Figure 14: Replicated samples Mean Ratio
plot.](replicate-experiment_files/figure-html/fig_baFewSmplsRepsPlot-1.png)

Figure 14: Replicated samples Mean Ratio plot.

The Bland-Altman plot (Figure 14) now shows 5 clusters of difference
values corresponding to the 5 replicated samples.

``` r

knitr::kable(fewRep$Stats, caption = "Potency Stats")
```

|   n | MeanRatio |  MSR |   LRL |  URL |   LLA |  ULA |     r |
|----:|----------:|-----:|------:|-----:|------:|-----:|------:|
|  30 |      0.99 | 3.53 | 0.783 | 1.25 | 0.281 | 3.49 | 0.956 |

Potency Stats {.table}

The associated statistics, Table 11, show a much lower MSR.

``` r

fewRep$CorrPlot
```

![Figure 15: Replicated samples correlation
plot.](replicate-experiment_files/figure-html/fig_repCorr-1.png)

Figure 15: Replicated samples correlation plot.

Similar clustering is observed in the correlation plot, Figure 15. While
it is easy to identify the clusters due to the sample replication in the
graphs, the improvement in statistical power from n=30 instead of n = 5
provides a much better estimate of the true assay variability. Both the
MSR and the ratio limits are significantly lower.

### Systematic Difference between Runs

Systematic differences between two experiments could be indicated when
the mean ratio line is displaced from the ratio = 1 reference line. If
the reference line is outside of the Ratio Limits for the Center Line,
the difference is statistically significant and should be investigated
to determine the cause. However, if the reference line is within the
Ratio Limits, it could simply be random variation or due to a cause with
a small effect.

``` r

shift <- repexp_potency(re_potency_shift)
knitr::kable(head(shift$Data, 6), caption = "Potency Shift Data")
```

| Sample | Exp1 | Exp2 | GeometricMean | Ratio | toExclude | asControl | Outlier | Label | Class |
|:---|---:|---:|---:|---:|:---|:---|:---|:---|:---|
| 6473444 | 2.30e+01 | 5.40e+01 | 3.52e+01 | 0.426 | NA | NA | FALSE | NA | NA |
| 3876336 | 5.96e-03 | 4.78e-03 | 5.34e-03 | 1.250 | NA | NA | FALSE | NA | NA |
| 9422870 | 5.39e-03 | 7.71e-03 | 6.45e-03 | 0.699 | NA | NA | FALSE | NA | NA |
| 6296408 | 2.97e-03 | 7.90e-03 | 4.85e-03 | 0.376 | NA | NA | FALSE | NA | NA |
| 6353001 | 4.34e+00 | 8.28e+00 | 6.00e+00 | 0.524 | NA | NA | FALSE | NA | NA |
| 1943395 | 3.19e+02 | 7.83e+02 | 5.00e+02 | 0.407 | NA | NA | FALSE | NA | NA |

Potency Shift Data {.table}

The data in Table 12 is used to illustrate this situation.

``` r

shift$MDPlot
```

![Figure 16: Systematic error Bland-Altman
plot.](replicate-experiment_files/figure-html/fig_potShiftBAPlot-1.png)

Figure 16: Systematic error Bland-Altman plot.

Figure 16 shows the black reference line (Ratio = 1) is clearly outside
of the observed Ratio Limits around the blue Center Line for the data.
This indicates that there is a systematic shift in the data between the
first and second measurements of the compound potencies.

``` r

knitr::kable(shift$Stats, caption = "Potency Stats")
```

|   n | MeanRatio |  MSR |   LRL |   URL |   LLA |  ULA |     r |
|----:|----------:|-----:|------:|------:|------:|-----:|------:|
|  32 |      0.53 | 2.87 | 0.438 | 0.641 | 0.184 | 1.52 | 0.963 |

Potency Stats {.table}

The associated statistics, Table 13, also shows that the expected ratio
of 1 is not within the ratio limits.

``` r

shift$CorrPlot
```

![Figure 17: Systematic Shift Correlation
Plot.](replicate-experiment_files/figure-html/fig_potShiftCorrPlot-1.png)

Figure 17: Systematic Shift Correlation Plot.

The correlation plot, Figure 17, also shows separation between the
reference identity line and the correlation line.

Common causes can include any of the following:

1.  Differences in the samples between experiments (e.g. sample lots, or
    solubilizations).

2.  Reagents or cells used in the assay.

3.  Equipment changes.

4.  Environmental changes (e.g. temperature).

5.  Personnel.

If a cause is identified, it should be mitigated (if possible) and the
Replicate-Experiment repeated. Sometimes a cause may be identified which
includes historical data that can’t be changed. If this happens, it may
be significant enough to require retesting of key compounds to assess
the impact.

## Acknowledgement

The Assay Guidance Manual Webtools are supported by the Intramural
Research Program of the National Center for Advancing Translational
Sciences at the National Institutes of Health (ZIA TR000340).

## References

Beck, Benoit, Yun-Fei Chen, Walthere Dere, et al. 2017. *Assay
Operations for SAR Support*. Edited by Sarine Markossian, Abigail
Grossman, Michelle Arkin, et al. Eli Lilly & Company; the National
Center for Advancing Translational Sciences.
<https://www.ncbi.nlm.nih.gov/books/NBK91994/>.

Bland, J. M., and D. G. Altman. 1986. “Statistical methods for assessing
agreement between two methods of clinical measurement.” *Lancet (London,
England)* 1 (8476): 307–10.

Dahlin, Jayme L., G. Sitta Sittampalam, Nathan P. Coussens, et al. 2019.
*Basic Guidelines for Reporting Non-Clinical Data*. Edited by Sarine
Markossian, Abigail Grossman, Michelle Arkin, et al. Eli Lilly &
Company; the National Center for Advancing Translational Sciences.
<https://www.ncbi.nlm.nih.gov/books/NBK550206/>.

Eastwood, Brian J., Mark W. Farmen, Philip W. Iversen, et al. 2006a.
“The Minimum Significant Ratio: A Statistical Parameter to Characterize
the Reproducibility of Potency Estimates from Concentration-Response
Assays and Estimation by Replicate-Experiment Studies.” *SLAS Discovery*
11 (3): 253–61. <https://doi.org/10.1177/1087057105285611>.

Eastwood, Brian J., Mark W. Farmen, Philip W. Iversen, et al. 2006b.
“The Minimum Significant Ratio: A Statistical Parameter to Characterize
the Reproducibility of Potency Estimates from Concentration-Response
Assays and Estimation by Replicate-Experiment Studies.” *SLAS Discovery*
11 (3): 253–61. <https://doi.org/10.1177/1087057105285611>.

Elassaiss-Schaap, Jeroen, and Kevin Duisters. 2020. “Variability in the
Log Domain and Limitations to Its Approximation by the Normal
Distribution.” *CPT: pharmacometrics & systems pharmacology* 9 (5):
245–57. <https://doi.org/10.1002/psp4.12507>.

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

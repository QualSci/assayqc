# assayqc: Statistical Quality Control Tools for In Vitro Biological Assays

Statistical tools to validate in vitro bioassay performance and document
reproducibility over time, for efficacy and potency results, following
the NIH Assay Guidance Manual. Replicate-Experiment functions compare
two runs of the same samples and report the minimum significant
difference (MSD) or ratio (MSR), the mean difference or ratio with
confidence limits, the limits of agreement and the correlation between
runs. Control charting functions track a reference compound's potency
across runs with Individuals and Moving Range charts or Xbar and S
charts built with 'qicharts2', flag runs outside the control limits or
showing a mean shift, and chart the cumulative and moving MSR. These are
the analyses behind the Assay Guidance Manual web tools. Results are
returned as tibbles and 'ggplot2' plots, and simulators generate example
data.

## See also

Useful links:

- <https://github.com/QualSci/assayqc>

- <https://qualsci.github.io/assayqc/>

- Report bugs at <https://github.com/QualSci/assayqc/issues>

## Author

**Maintainer**: Jeffrey Weidner <jeff@qualsci.com>
([ORCID](https://orcid.org/0000-0002-0439-5447)) \[copyright holder\]

Authors:

- Jeffrey Weidner <jeff@qualsci.com>
  ([ORCID](https://orcid.org/0000-0002-0439-5447)) \[copyright holder\]

- Dante Smith (Co-author of the Replicate-Experiment and Control
  Charting source code)

Other contributors:

- Philip Iversen (Statistical review of the analyses) \[contributor\]

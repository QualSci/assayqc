# Builds the example control-charting data sets in data/ from the CSV files
# here. The CSVs are the simulated data used in the Control Charting
# explanation document (QualSci/CtrlChart, TestData/DocData and
# TestData/MeanShiftData.csv, commit f3cce35). Run from the package root.

read_cc <- function(name) {
  d <- utils::read.csv(file.path("data-raw", paste0(name, ".csv")))
  tibble::tibble(Run = as.Date(d$Run), Data = as.numeric(d$Data))
}

cc_constant <- read_cc("cc_constant")
cc_single <- read_cc("cc_single")
cc_variable <- read_cc("cc_variable")
cc_mean_shift <- read_cc("cc_mean_shift")

save(cc_constant, file = "data/cc_constant.rda", compress = "xz")
save(cc_single, file = "data/cc_single.rda", compress = "xz")
save(cc_variable, file = "data/cc_variable.rda", compress = "xz")
save(cc_mean_shift, file = "data/cc_mean_shift.rda", compress = "xz")

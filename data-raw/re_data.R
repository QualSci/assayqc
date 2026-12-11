# Builds the example Replicate-Experiment data sets in data/ from the CSV
# files here. They are the simulated data used in the Replicate-Experiment
# explanation document (QualSci/Replicate-Experiment Data/ and
# Data/RepExpDocData at commit eaff588; re_efficacy_cv from
# Jeff-Qualsci/RepExpDoc Data/MSD_320_CV10.csv). Run from the package root.

read_re <- function(name) {
  d <- utils::read.csv(file.path("data-raw", paste0(name, ".csv")))
  tibble::tibble(Sample = as.character(d$Sample),
                 Exp1 = as.numeric(d$Exp1), Exp2 = as.numeric(d$Exp2))
}

for (name in c("re_efficacy", "re_efficacy_cv", "re_potency",
               "re_potency_few", "re_potency_few_rep", "re_potency_shift")) {
  assign(name, read_re(name))
  save(list = name, file = file.path("data", paste0(name, ".rda")),
       compress = "xz")
}

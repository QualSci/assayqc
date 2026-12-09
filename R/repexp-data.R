#' Example Replicate-Experiment data
#'
#' Simulated results for a set of samples tested in two independent runs.
#' These are the data sets used in the Replicate-Experiment explanation for
#' the NIH Assay Guidance Manual web tool.
#'
#' * `re_efficacy`: 320 samples, efficacy with constant SD (MSD about 20).
#' * `re_efficacy_cv`: 320 samples, efficacy with constant CV (10%).
#' * `re_potency`: 32 samples, potency (MSR about 3).
#' * `re_potency_few`: 5 samples, potency, too few for a reliable MSR.
#' * `re_potency_few_rep`: the 5 samples of `re_potency_few` each tested 6
#'   times (30 rows).
#' * `re_potency_shift`: 32 samples, potency with run 2 about 2-fold higher
#'   than run 1.
#'
#' @format A tibble with columns `Sample` (character ID), `Exp1` and `Exp2`
#'   (results from runs 1 and 2), one row per sample.
#' @source Simulated; QualSci/Replicate-Experiment repository.
#' @name re_data
#' @aliases re_efficacy re_efficacy_cv re_potency re_potency_few
#'   re_potency_few_rep re_potency_shift
#' @examples
#' repexp_potency(re_potency)$Stats
#' repexp_efficacy(re_efficacy)$Stats
"re_efficacy"

#' @rdname re_data
"re_efficacy_cv"

#' @rdname re_data
"re_potency"

#' @rdname re_data
"re_potency_few"

#' @rdname re_data
"re_potency_few_rep"

#' @rdname re_data
"re_potency_shift"

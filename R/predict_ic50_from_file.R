#' Predict the half maximal inhibitory concentration (aka IC50) (in nM)
#' for one or more peptides as saved in a file.
#' Each peptide must be 15 amino acids at
#' most (use \link{predict_ic50s} to predict the IC50s for longer peptides).
#' Empty lines are ignored.
#' @inheritParams default_params_doc
#' @param verbose set to \link{TRUE} for more debug information.
#' By default, this is the \code{verbose} in the \code{mhcnuggets_options}
#' @param mhcnuggets_output_filename path to a temporary file to write
#' the MHCnuggets results to. This file will be deleted at the end of
#' the function if it passes successfully.
#' @examples
#' if (is_mhcnuggets_installed()) {
#'
#'   peptides_path <- get_example_filename("test_peptides.peps")
#'   mhc_1_haplotype <- "HLA-A02:01"
#'   mhcnuggets_options <- create_mhcnuggets_options(
#'     mhc = mhc_1_haplotype
#'   )
#'
#'   predict_ic50_from_file(
#'     peptides_path = peptides_path,
#'     mhcnuggets_options = mhcnuggets_options
#'   )
#' }
#' @author Richèl J.C. Bilderbeek
#' @export
predict_ic50_from_file <- function(
  mhcnuggets_options,
  peptides_path,
  mhcnuggets_output_filename = mhcnuggetsr::create_temp_peptides_path(
    fileext = ".csv"
  ),
  verbose = mhcnuggets_options$verbose
) {
  normalized_peptides_path <- normalizePath(
    peptides_path, mustWork = FALSE
  )
  normalized_output_filename <- normalizePath(
    mhcnuggets_output_filename, mustWork = FALSE
  )
  mhcnuggetsr::check_file_exists(normalized_peptides_path)

  peptides <- readLines(normalized_peptides_path, warn = FALSE)
  if (any(nchar(peptides) > 15)) {
    stop("'peptides' must have lengths of at most 15")
  }
  if (normalized_peptides_path == normalized_output_filename) {
    stop(
      "'peptides_path' and 'mhcnuggets_output_filename' must be different, \n",
      "because 'mhcnuggets_output_filename' is a temporary file that will \n",
      "be deleted. \n",
      "peptides_path: ", peptides_path,
      "normalized_peptides_path: ", normalized_peptides_path
    )
  }
  mhcnuggetsr::check_mhcnuggets_options(mhcnuggets_options)

  # MHCnuggets predicts an IC50 for an empty line, hence remove these
  is_empty <- trimws(peptides) == ""
  if (all(is_empty)) {
    stop("'peptides_path' must contain at least one peptide")
  }
  if (any(is_empty)) {
    normalized_peptides_path <- normalizePath(
      mhcnuggetsr::create_temp_peptides_path(), mustWork = FALSE
    )
    dir.create(
      path = dirname(normalized_peptides_path),
      showWarnings = FALSE,
      recursive = TRUE
    )
    writeLines(text = peptides[!is_empty], con = normalized_peptides_path)
    on.exit(file.remove(normalized_peptides_path), add = TRUE)
  }

  if (is.na(mhcnuggets_options$mhc_class)) {
    mhc_1_haplotypes <- mhcnuggetsr::get_mhc_1_haplotypes(
      mhcnuggetsr_folder = mhcnuggets_options$mhcnuggetsr_folder
    )
    if (mhcnuggets_options$mhc %in% mhc_1_haplotypes) {
      mhcnuggets_options$mhc_class <- "I"
    } else {
      mhc_2_haplotypes <- mhcnuggetsr::get_mhc_2_haplotypes(
        mhcnuggetsr_folder = mhcnuggets_options$mhcnuggetsr_folder
      )
      testthat::expect_true(
        mhcnuggets_options$mhc %in% mhc_2_haplotypes
      )
      mhcnuggets_options$mhc_class <- "II"
    }
    if (verbose) {
      message(
        "mhcnuggets_options$mhc_class was assigned: ",
        mhcnuggets_options$mhc_class
      )
    }
  }
  testthat::expect_true(mhcnuggets_options$mhc_class %in% c("I", "II"))

  dir.create(
    path = dirname(normalized_output_filename),
    showWarnings = FALSE,
    recursive = TRUE
  )
  testthat::expect_true(
    dir.exists(dirname(normalized_output_filename))
  )
  if (verbose) {
    message(
      "Created folder ",
      dirname(normalized_output_filename),
      " to store temporary output"
    )
  }

  # Up to full path
  mhcnuggetsr::check_file_exists(normalized_peptides_path)
  testthat::expect_true(
    normalized_peptides_path != normalized_output_filename
  )

  if (verbose) {
    message(
      "Calling MHCnuggets, with:\n",
      "class: ", mhcnuggets_options$mhc_class, "\n",
      "peptides_path: ", peptides_path, "\n",
      "mhc: ", mhcnuggets_options$mhc, "\n",
      "ba_models: ", mhcnuggets_options$ba_models, "\n",
      "output: ", mhcnuggets_output_filename, "\n"
    )
  }
  predict_module <- import_mhcnuggets_predict(
    mhcnuggetsr_folder = mhcnuggets_options$mhcnuggetsr_folder
  )

  if (verbose) {
    predict_module$predict(
      class_ = mhcnuggets_options$mhc_class,
      peptides_path = normalized_peptides_path,
      mhc = mhcnuggets_options$mhc,
      ba_models = mhcnuggets_options$ba_models,
      output = normalized_output_filename
    )
  } else {
    suppressWarnings(
      suppressMessages(
        # Hide what the Python code prints
        reticulate::py_capture_output(
          predict_module$predict(
            class_ = mhcnuggets_options$mhc_class,
            peptides_path = normalized_peptides_path,
            mhc = mhcnuggets_options$mhc,
            ba_models = mhcnuggets_options$ba_models,
            output = normalized_output_filename
          )
        )
      )
    )
  }
  mhcnuggetsr::check_file_exists(normalized_peptides_path)

  df <- tibble::as_tibble(
    utils::read.csv(
      normalized_output_filename
    )
  )
  df$peptide <- as.character(df$peptide)

  file.remove(normalized_output_filename)

  mhcnuggetsr::check_file_exists(normalized_peptides_path)

  df
}

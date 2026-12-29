#' Find the root folder of the cloned MHCnuggets GitHub repository
#'
#' The `mhcnuggetsr_folder` in the `mhcnuggets_options` can be
#' the folder of the cloned repository itself (the default),
#' or the folder that repository was cloned in.
#' @inheritParams default_params_doc
#' @return the full path to the root folder of the repository,
#'   or \link{NA} if there is none
#' @author Richèl J.C. Bilderbeek
#' @noRd
find_mhcnuggets_repo_folder <- function(mhcnuggetsr_folder) {
  folders <- c(
    mhcnuggetsr_folder,
    file.path(mhcnuggetsr_folder, "mhcnuggets")
  )
  has_predict <- file.exists(
    file.path(folders, "mhcnuggets", "src", "predict.py")
  )
  if (!any(has_predict)) return(NA_character_)
  normalizePath(folders[has_predict][1])
}

#' Import the Python module `mhcnuggets.src.predict`
#'
#' Imports the submodule by its full name, instead of
#' using `mhcnuggets$src$predict`: if a dependency of that submodule
#' cannot be imported, the latter hides the actual problem, by giving the error
#' `module 'mhcnuggets.src' has no attribute 'predict'`.
#'
#' Prefers the cloned MHCnuggets GitHub repository,
#' as the version on PyPI does not work with recent versions of Keras.
#' @inheritParams default_params_doc
#' @return the Python module
#' @author Richèl J.C. Bilderbeek
#' @noRd
import_mhcnuggets_predict <- function(mhcnuggetsr_folder) {
  repo_folder <- find_mhcnuggets_repo_folder(mhcnuggetsr_folder)
  if (is.na(repo_folder)) {
    return(reticulate::import("mhcnuggets.src.predict"))
  }
  reticulate::import_from_path(
    module = "mhcnuggets.src.predict",
    path = repo_folder
  )
}

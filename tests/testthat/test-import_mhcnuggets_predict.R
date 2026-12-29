# Creates a fake MHCnuggets GitHub repo, returns the path to its root
create_fake_mhcnuggets_repo <- function(root, predict_code) {
  src_folder <- file.path(root, "mhcnuggets", "src")
  dir.create(src_folder, recursive = TRUE)
  file.create(file.path(root, "mhcnuggets", "__init__.py"))
  file.create(file.path(src_folder, "__init__.py"))
  writeLines(predict_code, file.path(src_folder, "predict.py"))
  root
}

test_that("find repo from both folders that users supply", {
  mhcnuggetsr_folder <- tempfile("mhcnuggetsr_")
  repo_folder <- create_fake_mhcnuggets_repo(
    root = file.path(mhcnuggetsr_folder, "mhcnuggets"),
    predict_code = ""
  )
  expected <- normalizePath(repo_folder)
  expect_equal(find_mhcnuggets_repo_folder(mhcnuggetsr_folder), expected)
  expect_equal(find_mhcnuggets_repo_folder(repo_folder), expected)
  unlink(mhcnuggetsr_folder, recursive = TRUE)
})

test_that("no repo gives NA", {
  expect_true(is.na(find_mhcnuggets_repo_folder(tempfile())))
})

test_that("uses the cloned repo, not the MHCnuggets from PyPI, #13", {
  if (!is_mhcnuggets_installed()) return()

  predict_module <- import_mhcnuggets_predict(get_default_mhcnuggets_folder())
  expect_true("predict" %in% names(predict_module))
  expect_equal(
    normalizePath(predict_module[["__file__"]]),
    normalizePath(
      file.path(
        get_default_mhcnuggets_folder(), "mhcnuggets", "src", "predict.py"
      )
    )
  )
})

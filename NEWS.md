# News

Newest versions at top.

## mhcnuggetsr 1.2.7 (unreleased)

### NEW FEATURES

 * Predictions use the `verbose` of the `mhcnuggets_options`
 * The output of MHCnuggets is hidden, unless `verbose` is `TRUE`

### MINOR IMPROVEMENTS

 * If a Python dependency of MHCnuggets cannot be imported,
   the actual error is shown, instead of
   `module 'mhcnuggets.src' has no attribute 'predict'`

### BUG FIXES

 * `predict_ic50_from_file` ignores empty lines, instead of predicting
   the IC50 of a peptide that does not exist
 * Predict using the cloned MHCnuggets GitHub repository, instead of the
   version on PyPI, which does not work with recent versions of Keras.
   Fixes [#13](https://github.com/richelbilderbeek/mhcnuggetsr/issues/13)

### DEPRECATED AND DEFUNCT

 * None

## mhcnuggetsr 1.2.2 (2026-07-02)

### NEW FEATURES

 * Remove all dependencies on non-CRAN packages

### MINOR IMPROVEMENTS

 * Normalize paths, so that it can be built on CRAN

### BUG FIXES

 * None

### DEPRECATED AND DEFUNCT

 * None

## mhcnuggetsr 1.2.1 (2022-12-16)

### NEW FEATURES

 * Add 'check_ba_models'
 * Add 'check_mhc'
 * Add 'check_mhc_class'
 * Add 'check_mhcnuggets_url'
 * Add 'check_mhcnuggetsr_folder'
 * Add 'check_verbose'
 * Add 'mhcnuggets_options_to_text' 
 * Follow new MHCnuggets file structure

### MINOR IMPROVEMENTS

 * None

### BUG FIXES

 * None

### DEPRECATED AND DEFUNCT

 * `downgrade_pip`, `install_mhcnuggets`, 
    `install_pip`, `set_is_mhcnuggets_installed`, 
    `set_pip_version`, 
    `uninstall_mhcnuggets` `uninstall_pip`,
    `upgrade_pip` are deprecated,
    as these violated CRAN policy.
    The deprecation message will point users to the non-official
    `mhcnuggetsrinstall` package 
    at `https://github.com/richelbilderbeek/mhcnuggetsrinstall`

## mhcnuggetsr 1.1 (2020-11-06)

### NEW FEATURES

 * First version on CRAN
  
### MINOR IMPROVEMENTS

 * None

### BUG FIXES

 * None

### DEPRECATED AND DEFUNCT

 * None



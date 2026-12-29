
<!-- README.md is generated from README.Rmd. Please edit that file -->

# mhcnuggetsr <img src="https://raw.githubusercontent.com/richelbilderbeek/mhcnuggetsr/main/man/figures/logo.svg" align="right" height="139" alt="mhcnuggetsr logo" />

<!-- badges: start -->

[![Lifecycle:
stable](https://img.shields.io/badge/lifecycle-stable-green.svg)](https://www.tidyverse.org/lifecycle/#stable)
[![CRAN
status](https://www.r-pkg.org/badges/version/mhcnuggetsr)](https://CRAN.R-project.org/package=mhcnuggetsr)
[![](http://cranlogs.r-pkg.org/badges/grand-total/mhcnuggetsr)](https://CRAN.R-project.org/package=mhcnuggetsr)
[![](http://cranlogs.r-pkg.org/badges/mhcnuggetsr)](https://CRAN.R-project.org/package=mhcnuggetsr)

| Branch    | [![GitHub Actions](https://raw.githubusercontent.com/richelbilderbeek/mhcnuggetsr/main/man/figures/GitHubActions.png)](https://github.com/richelbilderbeek/mhcnuggetsr/actions)    | [![Codecov logo](https://raw.githubusercontent.com/richelbilderbeek/mhcnuggetsr/main/man/figures/Codecov.png)](https://www.codecov.io)                                                                                                         |
| --------- | -------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `master`  | ![R-CMD-check](https://github.com/richelbilderbeek/mhcnuggetsr/workflows/R-CMD-check/badge.svg?branch=master)  | [![codecov.io](https://codecov.io/github/richelbilderbeek/mhcnuggetsr/coverage.svg?branch=master)](https://codecov.io/github/richelbilderbeek/mhcnuggetsr/branch/master)   |
| `develop` | ![R-CMD-check](https://github.com/richelbilderbeek/mhcnuggetsr/workflows/R-CMD-check/badge.svg?branch=develop) | [![codecov.io](https://codecov.io/github/richelbilderbeek/mhcnuggetsr/coverage.svg?branch=develop)](https://codecov.io/github/richelbilderbeek/mhcnuggetsr/branch/develop) |

<!-- badges: end -->

> If predicting fails with
> `AttributeError: 'builtin_function_or_method' object has no attribute '_tf_api_names'`,
> your NumPy is too new for your TensorFlow. Install an older NumPy
> in the Python environment that `reticulate` uses, for example with
> `reticulate::py_install("numpy<2.6", pip = TRUE)`

R package to work with
[MHCnuggets](https://github.com/KarchinLab/mhcnuggets).

The goal of `mhcnuggetsr` is to predict the half maximal inhibitory
concentration of peptides for an MHC haplotype. It does by calling
[MHCnuggets](https://github.com/KarchinLab/mhcnuggets).

## Installation

You can install the released version of mhcnuggetsr from
[GitHub](https://github.com/) with:

    remotes::install_github("richelbilderbeek/mhcnuggetsr")

Install MHCnuggets using the non-CRAN extension
[mhcnuggetsrinstall](https://github.com/richelbilderbeek/mhcnuggetsrinstall):

    # {r install}
    library(mhcnuggetsr)
    
    if (!is_mhcnuggets_installed()) {
      remotes::install_github("richelbilderbeek/mhcnuggetsrinstall")
      mhcnuggetsrinstall::install_mhcnuggets()
      mhcnuggetsr_self_test()
    }

## Example

Here is how to get the IC50 values (in nM) for the peptides in an
example file:

    # {r example}
    library(testthat)
    library(mhcnuggetsr)
    
    if (is_mhcnuggets_installed()) {
      mhcnuggets_options <- create_mhcnuggets_options(
        mhc = "HLA-A02:01"
      )
      
      df <- predict_ic50(
        peptides = "AIAACAMLLV",
        mhcnuggets_options = mhcnuggets_options
      )
      expect_equal(df$ic50, 5578.77)
    }

## How can I suppress the output when making a prediction?

One cannot until MHCnuggets allows to do so. Issue is posted
[here](https://github.com/KarchinLab/mhcnuggets/issues/17).

## There is a feature I miss

See [CONTRIBUTING](https://github.com/richelbilderbeek/mhcnuggetsr/blob/main/CONTRIBUTING.md), at `Submitting use cases`

## I want to collaborate

See [CONTRIBUTING](https://github.com/richelbilderbeek/mhcnuggetsr/blob/main/CONTRIBUTING.md), at ‘Submitting code’

## I think I have found a bug

See [CONTRIBUTING](https://github.com/richelbilderbeek/mhcnuggetsr/blob/main/CONTRIBUTING.md), at ‘Submitting bugs’

## There’s something else I want to say

Sure, just add an Issue. Or send an email.

## External links

  - [MHCnuggets GitHub repo](https://github.com/KarchinLab/mhcnuggets)

## References

Article about MHCnuggets:

  - Shao, Xiaoshan M., et al. “High-throughput prediction of MHC class I
    and II neoantigens with MHCnuggets.” Cancer Immunology Research 8.3
    (2020): 396-408.


## Source code

The source code is at [https://github.com/richelbilderbeek/mhcnuggetsr](https://github.com/richelbilderbeek/mhcnuggetsr).

# Update package documentation, code and settings

This function updates project files and global settings. See **Details**
before running it. By default, it performs the following tasks:

- Clean `DESCRIPTION` with
  [`usethis::use_tidy_description()`](https://usethis.r-lib.org/reference/tidyverse.html).

- Compress data in the `"./data"` and `"./R"` paths using
  [`tools::resaveRdaFiles()`](https://rdrr.io/r/tools/checkRdaFiles.html).

- Format code with
  [`styler::style_pkg()`](https://styler.r-lib.org/reference/style_pkg.html).

- Update URLs with
  [`urlchecker::url_update()`](https://urlchecker.r-lib.org/reference/url_update.html).

- Roxygenize with
  [`roxygen2::roxygenise()`](https://roxygen2.r-lib.org/reference/roxygenize.html).

- Precompute vignettes with
  [`precompute_vignette_all()`](https://dieghernan.github.io/pkgdev/reference/precompute.md)
  if present.

- Rebuild `README.qmd`, `README.Rmd` or
  [pkgdown](https://CRAN.R-project.org/package=pkgdown) index files, if
  present.

- Optimize images with
  [`resmush::resmush_dir()`](https://dieghernan.github.io/resmush/reference/resmush_dir.html).

- Write `codemeta.json` with
  [`codemetar::write_codemeta()`](https://docs.ropensci.org/codemetar/reference/write_codemeta.html).

- Write `CITATION.cff` with
  [`cffr::cff_write()`](https://docs.ropensci.org/cffr/reference/cff_write.html).

## Usage

``` r
update_docs(
  pkg = ".",
  url_update = TRUE,
  create_codemeta = TRUE,
  create_cff = TRUE,
  build_readme = TRUE,
  verbose = TRUE,
  precompute = TRUE,
  opt_imgs = TRUE,
  opt_dir = c("man/figures", "vignettes"),
  opt_ext = "png$|jpg$",
  opt_overwrite = TRUE,
  add_contributors = TRUE,
  ...
)
```

## Arguments

- pkg:

  Path to the package root directory.

- url_update:

  A logical value. Should URLs be updated with
  [`urlchecker::url_update()`](https://urlchecker.r-lib.org/reference/url_update.html)?

- create_codemeta:

  A logical value. Should `codemeta.json` be created with
  [`codemetar::write_codemeta()`](https://docs.ropensci.org/codemetar/reference/write_codemeta.html)?

- create_cff:

  A logical value. Should `CITATION.cff` be created with
  [`cffr::cff_write()`](https://docs.ropensci.org/cffr/reference/cff_write.html)?

- build_readme:

  A logical value. Should `README.qmd`, `README.Rmd` or
  [pkgdown](https://CRAN.R-project.org/package=pkgdown) index files be
  built?

- verbose:

  A logical value. Should progress messages be displayed in the console?

- precompute:

  A logical value. Should vignettes be detected and precomputed? See
  also
  [`precompute_vignette_all()`](https://dieghernan.github.io/pkgdev/reference/precompute.md).

- opt_imgs:

  A logical value. Should images be optimized with
  [`resmush::resmush_dir()`](https://dieghernan.github.io/resmush/reference/resmush_dir.html)?

- opt_dir, opt_ext, opt_overwrite:

  Options passed to the `dir`, `ext` and `overwrite` arguments of
  [`resmush::resmush_dir()`](https://dieghernan.github.io/resmush/reference/resmush_dir.html).

- add_contributors:

  Deprecated.

- ...:

  Additional arguments passed to downstream functions.

## Value

[`NULL`](https://rdrr.io/r/base/NULL.html), invisibly, after updating
the package. Emits progress messages when `verbose = TRUE`.

## Details

This function deletes previous reverse dependency check results and
libraries under `revdep/`. It updates project settings, global RStudio
preferences and global Git ignore rules. If Git is available, it sets
`core.autocrlf` to `true` globally.

The function creates or overwrites `.codex/config.toml`. It sets
`approval_policy = "never"` and `sandbox_mode = "danger-full-access"`.
These settings disable approval prompts and sandbox restrictions for
Codex.

If installed, jarl applies fixes, including unsafe fixes, even when the
working tree has uncommitted changes. Air formats the project if
available.

## See also

- [`build_qmd()`](https://dieghernan.github.io/pkgdev/reference/build_qmd.md)
  builds Quarto files.

- [`build_readme_qmd()`](https://dieghernan.github.io/pkgdev/reference/build_qmd.md)
  renders `README.qmd` using its output format.

- [`check_rd_titles()`](https://dieghernan.github.io/pkgdev/reference/check_rd_titles.md)
  checks generated Rd titles.

- [`gha_update_docs()`](https://dieghernan.github.io/pkgdev/reference/gha_update_docs.md)
  automates this workflow with GitHub Actions.

- [`precompute_vignette_all()`](https://dieghernan.github.io/pkgdev/reference/precompute.md)
  precomputes all vignette source files.

- [`devtools::build_readme()`](https://devtools.r-lib.org/reference/build_readme.html)
  builds `README.Rmd` files.

Package maintenance helpers:
[`add_global_gitgnore()`](https://dieghernan.github.io/pkgdev/reference/add_global_gitgnore.md)

## Examples

``` r
# \dontrun{
update_docs()
#> ℹ Updating root .gitignore.
#> Warning: cannot open file '.gitignore': No such file or directory
#> Error in file(con, "r"): cannot open the connection
# }
```

# Create a GitHub Actions workflow that documents and checks your package

By default, this function replaces any existing `update-docs.yaml`
workflow. The workflow runs
[`update_docs()`](https://dieghernan.github.io/pkgdev/reference/update_docs.md),
commits and pushes changes, runs `R CMD check` and deploys the
[pkgdown](https://CRAN.R-project.org/package=pkgdown) site to
`gh-pages`.

## Usage

``` r
gha_update_docs(
  pkg = ".",
  overwrite = TRUE,
  platform = "macOS",
  version = "latest"
)
```

## Source

Examples from
[r-lib/actions](https://github.com/r-lib/actions/tree/master/examples).

## Arguments

- pkg:

  Path to the package root directory.

- overwrite:

  Whether to overwrite an existing workflow file.

- platform:

  Runner operating system to use for deploying the site. See
  **Details**.

- version:

  Runner image version. See **Details**.

## Value

[`NULL`](https://rdrr.io/r/base/NULL.html), invisibly, after writing a
GitHub Actions workflow to `<pkg>/.github/workflows`.

## Details

Check <https://github.com/actions/runner-images> to see the available
options.

## See also

[`update_docs()`](https://dieghernan.github.io/pkgdev/reference/update_docs.md)
regenerates documentation and checks Rd files.

GitHub Actions workflow helpers:
[`gha_check_full()`](https://dieghernan.github.io/pkgdev/reference/gha_check_full.md),
[`gha_pkgdown_branch()`](https://dieghernan.github.io/pkgdev/reference/gha_pkgdown_branch.md)

## Examples

``` r
# \dontrun{
# With Ubuntu 20.04.
gha_update_docs(platform = "ubuntu", version = "20.04")
#> ✔ Adding "R-version" to .github/.gitignore.
#> Warning: cannot open file '/tmp/RtmpVsnk70/file1acf7ad3a042/.github/.gitignore': No such file or directory
#> Error in file(path, open = file_mode, encoding = "utf-8"): cannot open the connection
# }
```

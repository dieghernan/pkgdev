# Precompute vignettes

Precompute vignettes following the CRAN approach described at
<https://ropensci.org/blog/2019/12/08/precompute-vignettes/>.

## Usage

``` r
precompute_vignette(
  source,
  pkg = ".",
  figure_ext = ".png",
  create_r_file = FALSE
)

precompute_vignette_all(dir = "vignettes", pkg = ".", ...)
```

## Source

Based on <https://ropensci.org/blog/2019/12/08/precompute-vignettes/>.

## Arguments

- source:

  Name of the `.Rmd.orig` or `.qmd.orig` file, without the path (e.g.
  `"some_name.Rmd.orig"` or `"some_name.qmd.orig"`).

- pkg:

  Path to the package root directory.

- figure_ext:

  Regular expression used to select files to move. The default `".png"`
  matches any character followed by `png` anywhere in a file name. See
  **Details**.

- create_r_file:

  Whether to create an additional R script with the code from the
  vignette.

- dir:

  Directory to search for source file names, relative to `pkg`. The
  files are read from `vignettes/`. See **Details**.

- ...:

  Additional arguments passed to `precompute_vignette()`.

## Value

[`NULL`](https://rdrr.io/r/base/NULL.html), invisibly, after
precomputing the vignettes.

## Details

`precompute_vignette()` reads the files named in `source` from the
package's `vignettes/` directory. `precompute_vignette_all()` searches
`dir` for `.Rmd.orig` and `.qmd.orig` files, then reads the matching
names from `vignettes/` even when `dir` points elsewhere.

### Important

Run these functions from the package root. They match file names in the
package root against `figure_ext`, then copy all matches from the
working directory to `vignettes/`, overwriting existing files. They
attempt to remove the originals even if copying fails. Cleanup also
deletes `_quarto.yml` and `_quarto.yaml` from `vignettes/`.

In your `.Rmd.orig` or `.qmd.orig` file, set the following chunk option
when producing plots:

    knitr::opts_chunk$set(
      ...,
      fig.path = "./",
      ...,
    )

## See also

[`update_docs()`](https://dieghernan.github.io/pkgdev/reference/update_docs.md)
runs the broader package maintenance workflow.

Documentation rendering helpers:
[`build_qmd()`](https://dieghernan.github.io/pkgdev/reference/build_qmd.md)

## Examples

``` r
# \dontrun{
precompute_vignette(source = "precompute.Rmd.orig")
#> Error in package_file(path = x): Could not find package root.
#> ℹ Is . inside a package?
# }
```

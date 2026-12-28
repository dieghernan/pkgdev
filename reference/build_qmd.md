# Build Quarto files for a package

`build_qmd()` is a wrapper around
[`quarto::quarto_render()`](https://quarto-dev.github.io/quarto-r/reference/quarto_render.html)
that first installs a temporary copy of the package, then renders each
Quarto file in a clean R session. `build_readme_qmd()` renders
`README.qmd` from the package root or `inst/`. Set `format: gfm` in the
YAML header to generate `README.md`.

## Usage

``` r
build_qmd(files, path = ".", ..., quiet = TRUE)

build_readme_qmd(path = ".", quiet = TRUE, ...)
```

## Arguments

- files:

  Absolute paths to Quarto files or paths relative to the working
  directory.

- path:

  Path to the top-level directory of the source package.

- ...:

  Additional arguments passed to
  [`quarto::quarto_render()`](https://quarto-dev.github.io/quarto-r/reference/quarto_render.html).

- quiet:

  If `TRUE`, suppresses most output. Set to `FALSE` if you need to
  debug.

## Value

The [logical](https://rdrr.io/r/base/logical.html) value `TRUE`,
invisibly, after rendering the Quarto files.

## See also

- [`update_docs()`](https://dieghernan.github.io/pkgdev/reference/update_docs.md)
  runs the broader package maintenance workflow.

- [`devtools::build_readme()`](https://devtools.r-lib.org/reference/build_readme.html)
  builds `README` files from R Markdown.

Documentation rendering helpers:
[`precompute_vignette()`](https://dieghernan.github.io/pkgdev/reference/precompute.md)

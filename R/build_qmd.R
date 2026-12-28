#' Build Quarto files for a package
#'
#' @description
#' [build_qmd()] is a wrapper around [quarto::quarto_render()] that first
#' installs a temporary copy of the package, then renders each Quarto file in a
#' clean \R session. [build_readme_qmd()] renders `README.qmd` from the package
#' root or `inst/`. Set `format: gfm` in the YAML header to generate
#' `README.md`.
#'
#' @param files Absolute paths to Quarto files or paths relative to the
#'   working directory.
#' @param ... Additional arguments passed to [quarto::quarto_render()].
#' @inheritParams devtools::build_readme
#' @inheritParams quarto::quarto_render
#'
#' @returns The [logical][base::logical] value `TRUE`, invisibly, after
#'   rendering the Quarto files.
#'
#' @seealso
#' - [update_docs()] runs the broader package maintenance workflow.
#' - [devtools::build_readme()] builds `README` files from R Markdown.
#'
#' @family renderers
#'
#' @rdname build_qmd
#' @order 1
#'
#' @export
#' @encoding UTF-8
build_qmd <- function(files, path = ".", ..., quiet = TRUE) {
  pkg <- build_qmd_as_package(path)
  paths <- path.expand(files)

  ok <- file.exists(paths)
  if (!all(ok)) {
    missing <- files[!ok] # nolint
    cli::cli_abort(c(
      "Can't find {length(missing)} input file{?s}.",
      "x" = "Missing: {.file {missing}}"
    ))
  }

  withr::with_temp_libpaths(code = {
    build_qmd_install(
      pkg,
      upgrade = FALSE,
      reload = FALSE,
      quick = TRUE,
      quiet = TRUE
    )
    nm <- pkg$package

    # nolint start
    ver <- build_qmd_package_version(nm)
    # nolint end
    if (!quiet) {
      cli::cli_inform(c(
        "v" = paste0(
          "Installed {.pkg {nm}} version {.val {ver}} in a temporary ",
          "library."
        )
      ))
    }

    for (path in paths) {
      if (!quiet) {
        cli::cli_inform(c("i" = "Building {.file {path}}."))
      }

      build_qmd_render(input = path, ..., quiet = quiet)
    }
  })

  invisible(TRUE)
}

#' @rdname build_qmd
#' @order 2
#'
#' @export
build_readme_qmd <- function(path = ".", quiet = TRUE, ...) {
  pkg <- build_qmd_as_package(path)
  regexp <- paste0(file.path(pkg$path), "/(inst/)?readme[.]qmd")

  readme_path <- list.files(
    pkg$path,
    ignore.case = TRUE,
    recursive = TRUE,
    full.names = TRUE
  )

  readme_path <- readme_path[grepl(regexp, readme_path, ignore.case = TRUE)]

  if (length(readme_path) == 0) {
    cli::cli_abort(c(
      "Can't find a Quarto README source file.",
      "i" = "Expected {.file README.qmd} or {.file inst/README.qmd}."
    ))
  }
  if (length(readme_path) > 1) {
    cli::cli_abort(c(
      "Found multiple Quarto README source files.",
      "x" = "Keep only one of {.file README.qmd} or {.file inst/README.qmd}."
    ))
  }

  usethis::use_build_ignore(c(
    "README.qmd",
    "inst/README.qmd",
    "README.html"
  ))
  use_build_ignore_dir("README_files")

  usethis::use_git_ignore(c("README_files/", "README.html"), directory = path)

  build_qmd(files = readme_path, path = path, ..., quiet = quiet)
}

#' Read package metadata for rendering
#'
#' @param ... Arguments passed to [devtools::as.package()].
#' @returns The result of [devtools::as.package()].
#' @noRd
build_qmd_as_package <- function(...) {
  devtools::as.package(...)
}

#' Install the package before rendering
#'
#' @param ... Arguments passed to [devtools::install()].
#' @returns The result of [devtools::install()].
#' @noRd
build_qmd_install <- function(...) {
  devtools::install(...)
}

#' Look up the installed package version
#'
#' @param ... Arguments passed to [utils::packageVersion()].
#' @returns The result of [utils::packageVersion()].
#' @noRd
build_qmd_package_version <- function(...) {
  packageVersion(...)
}

#' Render a Quarto source file
#'
#' @param ... Arguments passed to [quarto::quarto_render()].
#' @returns The result of [quarto::quarto_render()].
#' @noRd
build_qmd_render <- function(...) {
  quarto::quarto_render(...)
}

#' Precompute vignettes
#'
#' @description
#' Precompute vignettes following the CRAN approach described at
#' <https://ropensci.org/blog/2019/12/08/precompute-vignettes/>.
#'
#' @details
#' [precompute_vignette()] reads the files named in `source` from the package's
#' `vignettes/` directory. [precompute_vignette_all()] searches `dir` for
#' `.Rmd.orig` and `.qmd.orig` files, then reads the matching names from
#' `vignettes/` even when `dir` points elsewhere.
#'
#' ## Important
#' Run these functions from the package root. They match file names in the
#' package root against `figure_ext`, then copy all matches from the working
#' directory to `vignettes/`, overwriting existing files. They attempt to
#' remove the originals even if copying fails. Cleanup also deletes
#' `_quarto.yml` and `_quarto.yaml` from `vignettes/`.
#'
#' In your `.Rmd.orig` or `.qmd.orig` file, set the following chunk option when
#' producing plots:
#' ```r
#' knitr::opts_chunk$set(
#'   ...,
#'   fig.path = "./",
#'   ...,
#' )
#'
#' ```
#'
#' @param source Name of the `.Rmd.orig` or `.qmd.orig` file, without the path
#'   (e.g. `"some_name.Rmd.orig"` or `"some_name.qmd.orig"`).
#' @param figure_ext Regular expression used to select files to move. The
#'   default `".png"` matches any character followed by `png` anywhere in a
#'   file name. See **Details**.
#' @param create_r_file Whether to create an additional \R script with the code
#'   from the vignette.
#' @param ... Additional arguments passed to [precompute_vignette()].
#' @inheritParams update_docs
#'
#' @returns [`NULL`][base::NULL], invisibly, after precomputing the vignettes.
#'
#' @source Based on
#'   <https://ropensci.org/blog/2019/12/08/precompute-vignettes/>.
#'
#' @seealso [update_docs()] runs the broader package maintenance workflow.
#'
#' @family renderers
#'
#' @rdname precompute
#'
#' @export
#' @encoding UTF-8
#'
#' @examples
#' \dontrun{
#' precompute_vignette(source = "precompute.Rmd.orig")
#' }
precompute_vignette <- function(
  source,
  pkg = ".",
  figure_ext = ".png",
  create_r_file = FALSE
) {
  # Use the pkgdown and devtools approach.
  pkg_build <- devtools::as.package(pkg)

  withr::with_temp_libpaths(code = {
    devtools::install(
      pkg_build,
      upgrade = FALSE,
      reload = FALSE,
      quick = TRUE,
      quiet = TRUE
    )

    nm <- pkg_build$package

    # nolint start
    ver <- packageVersion(nm)
    # nolint end
    cli::cli_inform(c(
      "v" = paste0(
        "Installed {.pkg {nm}} version {.val {ver}} in a temporary ",
        "library."
      )
    ))

    for (f_path in source) {
      src_path <- file.path(pkg, "vignettes", f_path)
      out <- gsub(".orig", "", src_path)

      cli::cli_alert_info("Precomputing vignette {.file {src_path}}.")

      knitr::knit(input = src_path, output = out, quiet = TRUE)

      perl_path <- gsub("^\\./", "", src_path)
      usethis::use_build_ignore(perl_path)
      if (grepl("qmd$", out)) {
        usethis::use_git_ignore("**/.quarto/", directory = pkg)
        usethis::use_git_ignore(
          "*_files",
          directory = file.path(pkg, "vignettes")
        )
        usethis::use_build_ignore("vignettes/*_files")
      }
      usethis::use_git_ignore(
        c("*.html", "*.R"),
        directory = file.path(pkg, "vignettes")
      )

      cli::cli_alert_success("Wrote precomputed vignette {.file {out}}.")

      # Move plot files to the vignette directory.
      plots <- list.files(pkg, pattern = figure_ext)
      plots_to_move <- file.path(pkg, "vignettes", plots)

      file.copy(plots, plots_to_move, overwrite = TRUE)
      file.remove(plots)

      # Create an R file.
      if (create_r_file) {
        r_file <- gsub(".Rmd|.qmd", ".R", out)
        knitr::purl(src_path, output = r_file)
      }

      # Clean up generated files.
      dir_clean <- gsub(".Rmd|.qmd", "_files/", out)
      unlink(dir_clean, force = TRUE, recursive = TRUE)
      html_clean <- gsub(".Rmd|.qmd", ".html", out)
      unlink(html_clean, force = TRUE, recursive = TRUE)

      ff <- list.files(file.path(pkg, "vignettes"), full.names = TRUE)

      ff[grepl("_quarto.yaml|_quarto.yml", ff)] |>
        unlink(recursive = TRUE, force = TRUE)
    }
  })

  invisible()
}

#' @param dir Directory to search for source file names, relative to `pkg`.
#'   The files are read from `vignettes/`. See **Details**.
#'
#' @rdname precompute
#'
#' @export
precompute_vignette_all <- function(dir = "vignettes", pkg = ".", ...) {
  vignette_list <- list.files(file.path(pkg, dir))

  find_vignettes <- grep(".Rmd.orig$|.qmd.orig$", vignette_list)
  if (length(find_vignettes) > 0) {
    vig <- vignette_list[find_vignettes]
    precompute_vignette(source = vig, pkg = pkg, ...)
  } else {
    cli::cli_alert_info(
      paste0(
        "No {.code *.Rmd.orig} or {.code *.qmd.orig} files found in ",
        "{.path {file.path(pkg, dir)}}."
      )
    )
  }
}

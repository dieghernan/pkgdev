#' Exclude directories and their contents from package builds
#'
#' Add patterns for the directories and their descendants to `.Rbuildignore`.
#'
#' @param paths Directory paths relative to the project root.
#' @returns `NULL`, invisibly.
#' @noRd
use_build_ignore_dir <- function(paths) {
  paths <- gsub("\\\\", "/", paths)
  paths <- sub("/+$", "", paths)

  usethis::use_build_ignore(paths)
  usethis::use_build_ignore(
    paste0(sub("\\$$", "", utils::glob2rx(paths)), "/"),
    escape = FALSE
  )

  invisible()
}

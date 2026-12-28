#' Find roxygen comment markers in generated Rd files
#'
#' Check each file in `man/` for the literal string `#'`.
#'
#' @inheritParams update_docs
#' @returns A data frame with the file path (`src`) and a logical flag for
#'   each file (`bad_hash`), or `NULL` if no Rd files were found.
#' @noRd
check_rd_hash <- function(pkg = ".") {
  path <- file.path(pkg, "man")
  allman <- list.files(path, pattern = ".Rd", full.names = TRUE)

  if (length(allman) == 0) {
    cli::cli_alert_info("No Rd files found in {.path {path}}.")
    return(NULL)
  }

  allf <- lapply(allman, function(x) {
    lns <- readLines(x)
    getti <- grepl("#'", lns, fixed = TRUE)

    data.frame(src = x, bad_hash = any(getti))
  })

  enddf <- do.call("rbind", allf)
  enddf
}

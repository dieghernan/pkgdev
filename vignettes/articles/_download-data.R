download_state <- new.env(parent = emptyenv())
download_state$notes <- character()

download_text <- function(en, es) {
  if (identical(download_language, "es")) es else en
}

download_cached <- function(key, fetch, max_age = 86400) {
  cache_dir <- tools::R_user_dir("pkgdown-downloads", "cache")
  dir.create(cache_dir, recursive = TRUE, showWarnings = FALSE)
  path <- file.path(cache_dir, paste0(key, ".rds"))
  cached <- if (file.exists(path)) {
    tryCatch(readRDS(path), error = function(err) NULL)
  }
  age <- if (file.exists(path)) {
    as.numeric(difftime(Sys.time(), file.info(path)$mtime, units = "secs"))
  } else {
    Inf
  }
  if (!is.null(cached) && is.finite(age) && age < max_age) {
    return(cached)
  }

  last_error <- NULL
  for (attempt in seq_len(3)) {
    value <- tryCatch(fetch(), error = identity)
    if (!inherits(value, "error") && !is.null(value)) {
      tryCatch(saveRDS(value, path), error = function(err) {
        message(conditionMessage(err))
      })
      return(value)
    }
    last_error <- if (inherits(value, "error")) {
      value
    } else {
      simpleError("Empty remote response.")
    }
    if (attempt < 3) Sys.sleep(attempt)
  }
  if (!is.null(cached)) {
    download_state$notes <- unique(c(
      download_state$notes,
      download_text(
        paste(
          "Cached data used for",
          key,
          "from",
          as.Date(file.info(path)$mtime)
        ),
        paste("Datos en caché para", key, "del", as.Date(file.info(path)$mtime))
      )
    ))
    return(cached)
  }
  stop(
    download_text("Cannot retrieve ", "No se puede obtener "),
    key,
    ": ",
    conditionMessage(last_error),
    call. = FALSE
  )
}

download_response <- function(url) {
  httr2::request(url) |>
    httr2::req_timeout(90) |>
    httr2::req_perform()
}

download_json <- function(url) {
  download_response(url) |>
    httr2::resp_body_string() |>
    jsonlite::fromJSON()
}

download_prepare <- function(inventory_url, scope) {
  inventory <- download_cached(paste0("inventory-", scope), function() {
    value <- download_json(inventory_url)
    if (
      !is.data.frame(value) ||
        !all(c("package", "url") %in% names(value)) ||
        anyNA(value$package) ||
        !all(nzchar(value$package))
    ) {
      stop("Invalid package inventory.", call. = FALSE)
    }
    value
  })
  cran <- download_cached("cran-current", function() {
    value <- tools::CRAN_package_db()
    if (!is.data.frame(value) || !nrow(value) || !"Package" %in% names(value)) {
      stop("Invalid CRAN package database.", call. = FALSE)
    }
    value
  })
  archived <- download_cached("cran-archive", function() {
    raw <- download_response(
      "https://cran.r-project.org/src/contrib/Meta/archive.rds"
    ) |>
      httr2::resp_body_raw()
    con <- gzcon(rawConnection(raw))
    on.exit(close(con))
    value <- names(readRDS(con))
    if (!length(value)) {
      stop("Invalid CRAN archive index.", call. = FALSE)
    }
    value
  })
  packages <- sort(unique(inventory$package))
  published <- intersect(packages, union(cran$Package, archived))
  if (!length(published)) {
    stop("No published packages in the inventory.", call. = FALSE)
  }

  dates <- lapply(published, function(pkg) {
    download_cached(paste0("history-", pkg), function() {
      history <- pkgsearch::cran_package_history(pkg)
      dates <- as.Date(history[["Date/Publication"]])
      dates <- dates[!is.na(dates)]
      if (!length(dates)) {
        stop("Missing CRAN release dates.", call. = FALSE)
      }
      tibble::tibble(package = pkg, date = min(dates), lv = max(dates))
    })
  }) |>
    dplyr::bind_rows()

  daily <- lapply(published, function(pkg) {
    download_cached(paste0("cranlogs-", pkg), function() {
      value <- cranlogs::cran_downloads(pkg, from = "2016-01-01")
      if (
        !nrow(value) ||
          !all(c("package", "date", "count") %in% names(value)) ||
          anyNA(value$count) ||
          !all(is.finite(value$count)) ||
          any(value$count < 0) ||
          anyNA(value$date)
      ) {
        stop("Invalid CRAN download data.", call. = FALSE)
      }
      value
    })
  }) |>
    dplyr::bind_rows() |>
    dplyr::left_join(
      dplyr::select(dates, package, d_cran = date),
      by = "package"
    ) |>
    dplyr::filter(date >= d_cran, date < Sys.Date()) |>
    dplyr::select(-d_cran)
  if (!nrow(daily)) {
    stop("No complete download days available.", call. = FALSE)
  }

  dates$status <- ifelse(
    dates$package %in% cran$Package,
    download_text("Active", "Activo"),
    download_text("Archived", "Archivado")
  )
  list(
    daily = daily,
    dates = dates,
    active = intersect(published, cran$Package),
    unpublished = setdiff(packages, published)
  )
}

download_posit <- function(packages) {
  rows <- lapply(packages, function(pkg) {
    tryCatch(
      download_cached(paste0("posit-", pkg), function() {
        info <- download_json(paste0(
          "https://packagemanager.posit.co/__api__/repos/1/packages/",
          pkg
        ))
        required <- c("name", "version", "date_publication", "package_size")
        if (!all(required %in% names(info)) || !identical(info$name, pkg)) {
          stop("Invalid Posit package metadata.", call. = FALSE)
        }
        tibble::tibble(
          package = info$name,
          lvers = info$version,
          date_in_cran = as.Date(info$date_publication),
          psize = paste(round(info$package_size / (1024^2), 2), "MiB")
        )
      }),
      error = function(err) {
        download_state$notes <- unique(c(
          download_state$notes,
          download_text(
            paste("Posit metadata unavailable for", pkg),
            paste("Metadatos de Posit no disponibles para", pkg)
          )
        ))
        NULL
      }
    )
  })
  dplyr::bind_rows(
    tibble::tibble(
      package = character(),
      lvers = character(),
      date_in_cran = as.Date(character()),
      psize = character()
    ),
    dplyr::bind_rows(rows)
  ) |>
    dplyr::arrange(package)
}

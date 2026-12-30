# Changelog

## pkgdev (development version)

- The downloads article now uses the package inventory and reports
  active-package statistics with calendar-safe date ranges and a
  reporting lag. Archived packages have a separate history without
  current check badges. Remote data are cached with explicit fallback
  notices, and unverified Posit download counts are no longer displayed.
- Added an **RStudio** add-in.
- [`add_global_gitgnore()`](https://dieghernan.github.io/pkgdev/reference/add_global_gitgnore.md)
  now adds `.imgbotconfig` to `.Rbuildignore`.
- [`add_global_gitgnore()`](https://dieghernan.github.io/pkgdev/reference/add_global_gitgnore.md)
  now adds recursive `.Rbuildignore` patterns for ignored directories,
  which avoids false positives from tools that inspect source
  directories directly.
- [`check_rd_titles()`](https://dieghernan.github.io/pkgdev/reference/check_rd_titles.md)
  checks titles in the `man` directory.
- [`update_docs()`](https://dieghernan.github.io/pkgdev/reference/update_docs.md)
  removes occurrences of `install-r: true` from YAML files and skips
  `.github/` in CI.
- [`update_docs()`](https://dieghernan.github.io/pkgdev/reference/update_docs.md)
  can optimize images with
  [`resmush::resmush_dir()`](https://dieghernan.github.io/resmush/reference/resmush_dir.html).
- [`update_docs()`](https://dieghernan.github.io/pkgdev/reference/update_docs.md)
  can precompute vignettes and render **Quarto** files.
- [`update_docs()`](https://dieghernan.github.io/pkgdev/reference/update_docs.md)
  creates or overwrites `.codex/config.toml` with
  `approval_policy = "never"` and `sandbox_mode = "danger-full-access"`
  and excludes `.codex` from **R** builds.
- [`update_docs()`](https://dieghernan.github.io/pkgdev/reference/update_docs.md)
  creates `jarl.toml`, the configuration file of the [**jarl**
  linter](https://jarl.etiennebacher.com/), if it is missing.
- [`update_docs()`](https://dieghernan.github.io/pkgdev/reference/update_docs.md)
  creates `.lintr` with
  [`lintr::use_lintr()`](https://lintr.r-lib.org/reference/use_lintr.html)
  and excludes `data-raw` from linting if the file is missing.
- [`update_docs()`](https://dieghernan.github.io/pkgdev/reference/update_docs.md)
  changes global and project-level **RStudio** settings. If **Git** is
  available, it also sets `core.autocrlf` to `true` globally.

## pkgdev 0.1.0

- Added a `NEWS.md` file to track changes to the package.

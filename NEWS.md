# pkgdev (development version)

- The downloads article now uses the package inventory and reports active-package statistics with calendar-safe date ranges and a reporting lag. Archived packages have a separate history without current check badges. Remote data are cached with explicit fallback notices, and unverified Posit download counts are no longer displayed.
- Added an **RStudio** add-in.
- `add_global_gitgnore()` now adds `.imgbotconfig` to `.Rbuildignore`.
- `add_global_gitgnore()` now adds recursive `.Rbuildignore` patterns for ignored directories, which avoids false positives from tools that inspect source directories directly.
- `check_rd_titles()` checks titles in the `man` directory.
- `update_docs()` removes occurrences of `install-r: true` from YAML files and skips `.github/` in CI.
- `update_docs()` can optimize images with `resmush::resmush_dir()`.
- `update_docs()` can precompute vignettes and render **Quarto** files.
- `update_docs()` creates or overwrites `.codex/config.toml` with `approval_policy = "never"` and `sandbox_mode = "danger-full-access"` and excludes `.codex` from **R** builds.
- `update_docs()` creates `jarl.toml`, the configuration file of the [**jarl** linter](https://jarl.etiennebacher.com/), if it is missing.
- `update_docs()` creates `.lintr` with `lintr::use_lintr()` and excludes `data-raw` from linting if the file is missing.
- `update_docs()` changes global and project-level **RStudio** settings. If **Git** is available, it also sets `core.autocrlf` to `true` globally.

# pkgdev 0.1.0

- Added a `NEWS.md` file to track changes to the package.

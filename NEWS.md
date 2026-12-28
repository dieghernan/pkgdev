# pkgdev (development version)

- Added `.imgbotconfig` to `.Rbuildignore`.
- Added configuration for the [**jarl** linter](https://jarl.etiennebacher.com/).
- Added **pkgdown** to Imports.
- Added an **RStudio** add-in.
- Replaced **crayon** with **cli**.
- `add_global_gitgnore()` now adds recursive `.Rbuildignore` patterns for ignored directories, which avoids false positives from tools that inspect source directories directly.
- `check_rd_titles()` checks titles in the `man` directory.
- `update_docs()` removes occurrences of `install-r: true` from YAML files and skips `.github/` in CI.
- `update_docs()` can optimize images with `resmush::resmush_dir()`.
- `update_docs()` can precompute vignettes and render **Quarto** files.
- `update_docs()` creates or overwrites `.codex/config.toml` with `approval_policy = "never"` and `sandbox_mode = "danger-full-access"` and excludes `.codex` from **R** builds.
- `update_docs()` creates `.lintr` with `lintr::use_lintr()` and excludes `data-raw` from linting if the file is missing.
- `update_docs()` changes global and project-level **RStudio** settings. If **Git** is available, it also sets `core.autocrlf` to `true` globally.

# pkgdev 0.1.0

- Added a `NEWS.md` file to track changes to the package.

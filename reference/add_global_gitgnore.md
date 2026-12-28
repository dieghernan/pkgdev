# Update package and global Git ignore rules

Updates the package's `.gitignore` and `.Rbuildignore` files and adds
global Git ignore rules with
[`usethis::git_vaccinate()`](https://usethis.r-lib.org/reference/git_vaccinate.html).

## Usage

``` r
add_global_gitgnore(pkg = ".")
```

## Arguments

- pkg:

  Path to the package root directory.

## Value

[`NULL`](https://rdrr.io/r/base/NULL.html), invisibly, after updating
the ignore rules.

## See also

- [`usethis::use_git_ignore()`](https://usethis.r-lib.org/reference/use_git_ignore.html)
  adds entries to `.gitignore`.

- [`usethis::git_vaccinate()`](https://usethis.r-lib.org/reference/git_vaccinate.html)
  adds global Git ignore rules.

Package maintenance helpers:
[`update_docs()`](https://dieghernan.github.io/pkgdev/reference/update_docs.md)

## Examples

``` r
# \dontrun{
add_global_gitgnore()
#> ✔ Setting active project to "/tmp/RtmpMp3Dgz/file1a28672c07c3".
#> ✔ Configuring core.excludesFile: ~/.gitignore
#> ✔ Creating the global (user-level) gitignore: ~/.gitignore
#> ✔ Adding ".Rproj.user", ".Rhistory", ".RData", ".httr-oauth", ".DS_Store", and
#>   ".quarto" to /home/runner/.gitignore.
#> Warning: cannot open file '.gitignore': No such file or directory
#> Error in file(con, "r"): cannot open the connection
# }
```

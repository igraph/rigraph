#!/usr/bin/env Rscript
#
# Set up the two source trees one check job of
# .github/workflows/flir-revdep.yaml compares: the package as its repository
# has it, at the commit the rewrite job saw, and the same with the rewrite
# applied.
#
# Environment variables:
#   PACKAGE   - the package to check
#   IN_DIR    - the rewrite report, from collect.R (default flir-revdep-report)
#   WORK_DIR  - where the trees land (default flir-revdep-check)
#
# Writes WORK_DIR/original and WORK_DIR/rewritten, each a clone of the
# repository, and appends ORIGINAL_DIR and REWRITTEN_DIR, the package
# directories within them, to $GITHUB_ENV.

package <- Sys.getenv("PACKAGE")
in_dir <- Sys.getenv("IN_DIR", "flir-revdep-report")
work_dir <- normalizePath(Sys.getenv("WORK_DIR", "flir-revdep-check"), mustWork = FALSE)

row <- read.csv(file.path(in_dir, "changed.csv"))
row <- row[row$package == package, ]
stopifnot(nrow(row) == 1L)

run <- function(...) {
  status <- system2(...)
  if (!identical(status, 0L)) {
    stop("Failed: ", paste(..1, paste(..2, collapse = " ")), call. = FALSE)
  }
}
original <- file.path(work_dir, "original")
dir.create(original, recursive = TRUE)
run("git", c("-C", original, "init", "--quiet"))
run("git", c("-C", original, "fetch", "--quiet", "--depth", "1", paste0("https://github.com/", row$repo), row$sha))
run("git", c("-C", original, "-c", "advice.detachedHead=false", "checkout", "--quiet", "FETCH_HEAD"))

rewritten <- file.path(work_dir, "rewritten")
run("git", c("clone", "--quiet", original, rewritten))
diff <- normalizePath(file.path(in_dir, "diffs", paste0(package, ".diff")))
run("git", c("-C", rewritten, "apply", diff))

# read.csv() reads an empty column back as NA.
subdir <- if (is.na(row$subdir)) "" else row$subdir
lines <- c(
  paste0("ORIGINAL_DIR=", normalizePath(file.path(original, subdir))),
  paste0("REWRITTEN_DIR=", normalizePath(file.path(rewritten, subdir)))
)
env_file <- Sys.getenv("GITHUB_ENV")
if (nzchar(env_file)) {
  cat(lines, file = env_file, sep = "\n", append = TRUE)
} else {
  writeLines(lines)
}

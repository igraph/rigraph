#!/usr/bin/env Rscript
#
# Run the rules in rules/ on a copy of calls.R and compare the result with
# calls-fixed.R. Run from the repository root:
#
#   Rscript tools/flir-demo/check.R

demo_dir <- file.path("tools", "flir-demo")
copy <- file.path(tempfile(), "calls.R")
invisible(dir.create(dirname(copy)))
invisible(file.copy(file.path(demo_dir, "calls.R"), copy))

flir::fix(
  copy,
  linters = list.files(file.path(demo_dir, "rules"), full.names = TRUE)
)

expected <- file.path(demo_dir, "calls-fixed.R")
# The headers differ on purpose: compare everything after them.
skip_header <- function(path) {
  lines <- readLines(path)
  lines[-seq_len(2)]
}
if (!identical(skip_header(copy), skip_header(expected))) {
  system2("diff", c(expected, copy))
  stop("The rules' output differs from calls-fixed.R.", call. = FALSE)
}
message("The rules' output matches calls-fixed.R.")

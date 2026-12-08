#!/usr/bin/env Rscript
#
# Add the check results of .github/workflows/flir-revdep.yaml to the rewrite
# report from collect.R.
#
# Environment variables:
#   REPORT_DIR - the rewrite report (default flir-revdep-report)
#   CHECK_DIR  - where the check artifacts were downloaded (default checks)
#
# Writes REPORT_DIR/checks.csv and appends to REPORT_DIR/summary.md.

report_dir <- Sys.getenv("REPORT_DIR", "flir-revdep-report")
check_dir <- Sys.getenv("CHECK_DIR", "checks")

rows <- list.files(check_dir, "^row[.]csv$", recursive = TRUE, full.names = TRUE)
summary <- c(
  "",
  "## Checks before and after the rewrite, both with the dev igraph",
  ""
)
if (!length(rows)) {
  summary <- c(summary, "No check results.")
} else {
  checks <- do.call(rbind, lapply(rows, read.csv))
  checks <- checks[order(-checks$new_problems, checks$package), ]
  write.csv(checks, file.path(report_dir, "checks.csv"), row.names = FALSE)
  summary <- c(
    summary,
    "A new problem is one only the rewritten tree has: see its `new-problems.md`.",
    "Old-style calls are counted while the testthat tests run;",
    "those left after the rewrite are calls the rules cannot decide, or miss.",
    "",
    "| Package | Documented | Check before | Check after | New problems | Old-style calls before | after |",
    "|---|---|---|---|---:|---:|---:|",
    sprintf(
      "| %s | %s | %s | %s | %s | %s | %s |",
      checks$package,
      checks$documented,
      checks$check_original,
      checks$check_rewritten,
      ifelse(
        is.na(checks$new_problems),
        "not compared",
        ifelse(checks$new_problems > 0, paste0("**", checks$new_problems, "**"), "0")
      ),
      checks$old_style_calls_original,
      checks$old_style_calls_rewritten
    )
  )
}
cat(summary, file = file.path(report_dir, "summary.md"), sep = "\n", append = TRUE)

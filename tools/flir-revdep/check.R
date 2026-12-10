#!/usr/bin/env Rscript
#
# Compare one package before and after the rewrite, both against the dev
# igraph installed by .github/workflows/flir-revdep.yaml. For each of the two
# trees prepare.R set up: regenerate the documentation if the package uses
# roxygen2, run `R CMD check`, and run the testthat tests again while counting
# the old-style calls igraph's runtime recovery still sees.
#
# A check problem only the rewritten tree has points at a rule bug.
# Old-style calls left after the rewrite are those the rules cannot decide
# from syntax, or miss.
#
# Environment variables:
#   PACKAGE, ORIGINAL_DIR, REWRITTEN_DIR - from prepare.R
#   OUT_DIR - where results land (default flir-revdep-check-out)
#
# Writes to OUT_DIR/<package>: row.csv, new-problems.md, deprecations.csv and
# the check directories.

package <- Sys.getenv("PACKAGE")
trees <- c(
  original = Sys.getenv("ORIGINAL_DIR"),
  rewritten = Sys.getenv("REWRITTEN_DIR")
)
out_dir <- file.path(Sys.getenv("OUT_DIR", "flir-revdep-check-out"), package)
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)

# Regenerate the documentation, as the package's own workflow would after an
# edit, so that both trees are checked in the same state.
document <- function(dir) {
  description <- read.dcf(file.path(dir, "DESCRIPTION"))
  if (!"RoxygenNote" %in% colnames(description)) {
    return("not roxygen")
  }
  result <- tryCatch(
    callr::r(function(dir) roxygen2::roxygenise(dir), list(dir)),
    error = function(e) e
  )
  if (inherits(result, "error")) "failed" else "ok"
}

# The old-style calls igraph recovers at run time while the tests run: its
# generated recovery code calls lifecycle::deprecate_soft() with this `what`.
deprecations <- function(dir) {
  if (!dir.exists(file.path(dir, "tests", "testthat"))) {
    return(NULL)
  }
  tryCatch(
    callr::r(
      function(dir) {
        seen <- new.env()
        seen$what <- character()
        trace(
          "deprecate_soft",
          where = asNamespace("lifecycle"),
          print = FALSE,
          tracer = bquote({
            if (grepl("with positional or abbreviated arguments", what)) {
              assign("what", c(get("what", .(seen)), what), envir = .(seen))
            }
          })
        )
        testthat::test_local(
          dir,
          reporter = "silent",
          stop_on_failure = FALSE,
          stop_on_warning = FALSE
        )
        seen$what
      },
      list(dir)
    ),
    error = function(e) NA_character_
  )
}

results <- lapply(names(trees), function(tree) {
  dir <- trees[[tree]]
  message("== ", tree, ": document")
  documented <- document(dir)
  message("== ", tree, ": R CMD check")
  # error_on = "never" covers the check, not the build before it.
  check <- tryCatch(
    rcmdcheck::rcmdcheck(
      dir,
      args = "--no-manual",
      build_args = "--no-manual",
      error_on = "never",
      check_dir = file.path(out_dir, paste0("check-", tree))
    ),
    error = function(e) {
      message("Build failed: ", conditionMessage(e))
      NULL
    }
  )
  message("== ", tree, ": deprecations")
  list(documented = documented, check = check, what = deprecations(dir))
})
names(results) <- names(trees)

both_built <- !is.null(results$original$check) &&
  !is.null(results$rewritten$check)
if (both_built) {
  comparison <- rcmdcheck::compare_checks(
    results$original$check,
    results$rewritten$check
  )$cmp
  old_hashes <- comparison$hash[comparison$which == "old"]
  new_problems <- comparison[
    comparison$which == "new" & !comparison$hash %in% old_hashes,
  ]
  writeLines(
    if (nrow(new_problems)) {
      paste0("### ", new_problems$type, "\n\n```\n", new_problems$output, "\n```\n")
    } else {
      "None."
    },
    file.path(out_dir, "new-problems.md")
  )
}

# NULL without testthat tests, NA when they could not run: nothing counted.
count <- function(what) {
  if (is.null(what) || anyNA(what)) NA_integer_ else length(what)
}
deprecation_table <- do.call(rbind, lapply(names(results), function(tree) {
  what <- results[[tree]]$what
  if (!length(what) || anyNA(what)) {
    return(NULL)
  }
  counts <- table(what)
  data.frame(tree = tree, what = names(counts), n = as.integer(counts))
}))
if (!is.null(deprecation_table)) {
  write.csv(deprecation_table, file.path(out_dir, "deprecations.csv"), row.names = FALSE)
}

problems <- function(check) {
  if (is.null(check)) {
    return("build failed")
  }
  sprintf("%dE %dW %dN", length(check$errors), length(check$warnings), length(check$notes))
}
row <- data.frame(
  package = package,
  documented = paste(results$original$documented, results$rewritten$documented, sep = " / "),
  check_original = problems(results$original$check),
  check_rewritten = problems(results$rewritten$check),
  new_problems = if (both_built) nrow(new_problems) else NA_integer_,
  old_style_calls_original = count(results$original$what),
  old_style_calls_rewritten = count(results$rewritten$what)
)
write.csv(row, file.path(out_dir, "row.csv"), row.names = FALSE)
print(row)

#!/usr/bin/env Rscript
#
# Check that each file in rules/ is well-formed YAML holding one rule per moved
# formal, then run the rules on a copy of calls.R and compare the result with
# calls-fixed.R. Run from the repository root:
#
#   Rscript tools/flir-demo/check.R

source(file.path("tools", "generate-flir-rules.R"))

demo_dir <- file.path("tools", "flir-demo")
rule_files <- list.files(file.path(demo_dir, "rules"), full.names = TRUE)
migrations <- load_migrations(migration_registry_files())

# astgrepr, which flir reads rules with, splits a file on `---` anywhere and
# drops lines starting with `#`, so it tolerates a malformed file and breaks a
# rule holding either. Parse strictly instead, and require that both readings
# find the same rules.
check_rule_file <- function(path) {
  lines <- readLines(path)
  documents <- split(lines, cumsum(lines == "---"))
  documents <- lapply(documents, function(document) {
    tryCatch(
      yaml::yaml.load(paste(document[document != "---"], collapse = "\n")),
      error = function(e) {
        stop(path, ": not valid YAML: ", conditionMessage(e), call. = FALSE)
      }
    )
  })
  problems <- character()
  for (document in documents) {
    missing <- setdiff(c("id", "rule", "fix", "message"), names(document))
    if (length(missing)) {
      problems <- c(
        problems,
        paste0(document$id %||% "a rule", " lacks ", toString(missing))
      )
    }
  }
  fn <- sub("^migrate-[^-]+-(.*)[.]yml$", "\\1", basename(path))
  n_moved <- length(migrations[[fn]]$recover_old)
  if (length(documents) != n_moved) {
    problems <- c(
      problems,
      sprintf("%d rules for %d moved formals", length(documents), n_moved)
    )
  }
  if (any(startsWith(lines, "#"))) {
    problems <- c(problems, "a line starts with `#`")
  }
  n_astgrepr <- length(strsplit(paste(lines, collapse = "\n"), "---")[[1]])
  if (n_astgrepr != length(documents)) {
    problems <- c(problems, "`---` appears outside a separator line")
  }
  if (length(problems)) {
    stop(path, ": ", paste(problems, collapse = "; "), call. = FALSE)
  }
}
invisible(lapply(rule_files, check_rule_file))
message("The rule files are well-formed.")

copy <- file.path(tempfile(), "calls.R")
invisible(dir.create(dirname(copy)))
invisible(file.copy(file.path(demo_dir, "calls.R"), copy))

flir::fix(copy, linters = rule_files)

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

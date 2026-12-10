#!/usr/bin/env Rscript
#
# Clone each package of one shard from GitHub, apply every igraph flir rule
# in inst/flir/rules to its R/ and tests/ files, and record what changed.
# Run from the igraph checkout, by .github/workflows/flir-revdep.yaml.
#
# Environment variables:
#   SHARD    - the shard to process
#   IN_DIR   - where plan.R wrote packages.csv (default flir-revdep)
#   OUT_DIR  - where results land (default flir-revdep-shard)
#
# Writes to OUT_DIR:
#   rows-<shard>.csv     one row per package: what was cloned and changed;
#   matches-<shard>.csv  one row per rewritten argument;
#   diffs/<package>.diff the rewrite, relative to the repository root.

shard <- as.integer(Sys.getenv("SHARD"))
in_dir <- Sys.getenv("IN_DIR", "flir-revdep")
out_dir <- Sys.getenv("OUT_DIR", "flir-revdep-shard")

rules <- normalizePath(list.files(
  file.path("inst", "flir", "rules"),
  full.names = TRUE
))
packages <- read.csv(file.path(in_dir, "packages.csv"))
packages <- packages[packages$shard == shard, ]
clone_root <- tempfile("clones-")
dir.create(file.path(out_dir, "diffs"), recursive = TRUE)
Sys.setenv(GIT_TERMINAL_PROMPT = "0")

# On GitHub Actions, flir::lint() logs its matches as annotations instead of
# returning them, so it runs as if elsewhere.
lint <- function(files) {
  withr::with_envvar(
    c(GITHUB_ACTIONS = NA),
    as.data.frame(flir::lint(
      files,
      linters = rules,
      open = FALSE,
      verbose = FALSE,
      use_cache = FALSE
    ))
  )
}

# A setup in which the rules match nothing would report every package as
# unchanged: the demo calls must match.
if (!nrow(lint(file.path("tools", "flir-demo", "calls.R")))) {
  stop("The rules match nothing in tools/flir-demo/calls.R.", call. = FALSE)
}

git <- function(dir, ...) {
  system2("git", c("-C", shQuote(dir), ...), stdout = TRUE, stderr = TRUE)
}

# The directory holding the package's DESCRIPTION: the repository root, or a
# subdirectory of it in a repository holding several packages.
# The shallowest DESCRIPTION naming `package`: some repositories keep it deeper,
# like nimble in packages/nimble/. Hidden folders are not searched.
find_package_dir <- function(repo_dir, package) {
  descriptions <- list.files(
    repo_dir,
    "^DESCRIPTION$",
    recursive = TRUE,
    full.names = TRUE
  )
  depth <- lengths(regmatches(descriptions, gregexpr("/", descriptions)))
  for (description in descriptions[order(depth)]) {
    name <- tryCatch(read.dcf(description, "Package")[[1]], error = \(e) "")
    if (identical(name, package)) {
      return(dirname(description))
    }
  }
  NA_character_
}

process <- function(package, repo) {
  row <- data.frame(
    package = package,
    repo = repo,
    sha = NA,
    subdir = NA,
    status = NA,
    n_matches = 0L,
    n_renamed = 0L,
    n_files = 0L,
    parses = NA,
    seconds = NA
  )
  started <- Sys.time()
  repo_dir <- file.path(clone_root, package)
  status <- system2(
    "git",
    c("clone", "--quiet", "--depth", "1", paste0("https://github.com/", repo), repo_dir),
    stdout = FALSE,
    stderr = FALSE
  )
  if (status != 0) {
    row$status <- "clone failed"
    return(list(row = row))
  }
  row$sha <- git(repo_dir, "rev-parse", "HEAD")
  package_dir <- find_package_dir(repo_dir, package)
  if (is.na(package_dir)) {
    row$status <- "no DESCRIPTION"
    return(list(row = row))
  }
  row$subdir <- sub(
    "^/?",
    "",
    substring(normalizePath(package_dir), nchar(normalizePath(repo_dir)) + 1)
  )
  # flir only reads `.R`, so `.r` files are listed explicitly.
  files <- list.files(
    file.path(package_dir, c("R", "tests")),
    "[.][Rr]$",
    recursive = TRUE,
    full.names = TRUE
  )
  if (!length(files)) {
    row$status <- "no R files"
    return(list(row = row))
  }
  matches <- tryCatch(lint(files), error = function(e) conditionMessage(e))
  if (is.character(matches)) {
    row$status <- paste("lint failed:", matches)
    return(list(row = row))
  }
  row$status <- "ok"
  row$seconds <- round(as.numeric(Sys.time() - started, units = "secs"))
  if (!nrow(matches)) {
    return(list(row = row))
  }
  # A rule's id ends with the old name and its message holds the new one.
  new_name <- sub(".*requires `([^`]+)`.*", "\\1", matches$message)
  matches$renamed <- !endsWith(matches$id, paste0("-", new_name))
  matches$file <- substring(normalizePath(matches$file), nchar(normalizePath(repo_dir)) + 2)
  row$n_matches <- nrow(matches)
  row$n_renamed <- sum(matches$renamed)

  # Within the clone, so that flir's git checks look at the clone.
  withr::with_dir(repo_dir, {
    flir::fix(files, linters = rules, force = TRUE, verbose = FALSE)
  })
  changed <- git(repo_dir, "diff", "--name-only")
  row$n_files <- length(changed)
  row$parses <- all(vapply(
    file.path(repo_dir, changed),
    \(file) !inherits(try(parse(file), silent = TRUE), "try-error"),
    logical(1)
  ))
  writeLines(
    git(repo_dir, "diff"),
    file.path(out_dir, "diffs", paste0(package, ".diff"))
  )
  row$seconds <- round(as.numeric(Sys.time() - started, units = "secs"))
  list(
    row = row,
    matches = cbind(
      package = package,
      matches[c("file", "line_start", "id", "text", "renamed")]
    )
  )
}

results <- list()
for (i in seq_len(nrow(packages))) {
  message("[", i, "/", nrow(packages), "] ", packages$package[[i]])
  results[[i]] <- tryCatch(
    process(packages$package[[i]], packages$repo[[i]]),
    error = function(e) {
      list(row = data.frame(
        package = packages$package[[i]],
        repo = packages$repo[[i]],
        status = paste("failed:", conditionMessage(e))
      ))
    }
  )
  unlink(file.path(clone_root, packages$package[[i]]), recursive = TRUE)
}

bind <- function(x) {
  x <- Filter(Negate(is.null), x)
  if (!length(x)) {
    return(data.frame())
  }
  columns <- unique(unlist(lapply(x, names)))
  do.call(rbind, lapply(x, function(df) {
    df[setdiff(columns, names(df))] <- NA
    df[columns]
  }))
}
write.csv(
  bind(lapply(results, `[[`, "row")),
  file.path(out_dir, sprintf("rows-%d.csv", shard)),
  row.names = FALSE
)
write.csv(
  bind(lapply(results, `[[`, "matches")),
  file.path(out_dir, sprintf("matches-%d.csv", shard)),
  row.names = FALSE
)

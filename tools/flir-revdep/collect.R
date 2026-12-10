#!/usr/bin/env Rscript
#
# Merge the rewrite shards of .github/workflows/flir-revdep.yaml into one
# report, add GitHub metadata for the packages the rules changed, and print
# the check matrix as `matrix=<json>` for $GITHUB_OUTPUT.
#
# Environment variables:
#   IN_DIR   - where the shard artifacts were downloaded (default shards)
#   OUT_DIR  - where the report lands (default flir-revdep-report)
#   GH_TOKEN - for `gh api`
#
# Writes to OUT_DIR: packages.csv, matches.csv, diffs/, summary.md.

in_dir <- Sys.getenv("IN_DIR", "shards")
out_dir <- Sys.getenv("OUT_DIR", "flir-revdep-report")
dir.create(file.path(out_dir, "diffs"), recursive = TRUE, showWarnings = FALSE)

read_all <- function(pattern) {
  files <- list.files(in_dir, pattern, recursive = TRUE, full.names = TRUE)
  tables <- lapply(files, function(file) {
    if (file.size(file) > 3) read.csv(file) else NULL
  })
  tables <- Filter(Negate(is.null), tables)
  if (!length(tables)) {
    return(data.frame())
  }
  columns <- unique(unlist(lapply(tables, names)))
  do.call(rbind, lapply(tables, function(df) {
    df[setdiff(columns, names(df))] <- NA
    df[columns]
  }))
}
packages <- read_all("^rows-.*[.]csv$")
matches <- read_all("^matches-.*[.]csv$")
diffs <- list.files(in_dir, "[.]diff$", recursive = TRUE, full.names = TRUE)
invisible(file.copy(diffs, file.path(out_dir, "diffs"), overwrite = TRUE))

changed <- packages[packages$n_matches %in% seq_len(1e6), ]
github <- lapply(changed$repo, function(repo) {
  json <- tryCatch(
    system2(
      "gh",
      c("api", paste0("repos/", repo), "--jq", shQuote("{pushed_at, archived, stargazers_count}")),
      stdout = TRUE,
      stderr = FALSE
    ),
    error = function(e) character()
  )
  info <- tryCatch(jsonlite::fromJSON(json), error = function(e) NULL)
  data.frame(
    pushed = if (is.null(info)) NA else substr(info$pushed_at, 1, 10),
    archived = if (is.null(info)) NA else info$archived,
    stars = if (is.null(info)) NA else info$stargazers_count
  )
})
if (length(github)) {
  changed <- cbind(changed, do.call(rbind, github))
  changed <- changed[order(-changed$n_matches, changed$package), ]
}

write.csv(packages, file.path(out_dir, "packages.csv"), row.names = FALSE)
write.csv(changed, file.path(out_dir, "changed.csv"), row.names = FALSE)
write.csv(matches, file.path(out_dir, "matches.csv"), row.names = FALSE)

status_counts <- table(packages$status)
summary <- c(
  "## flir rules on reverse dependencies",
  "",
  sprintf(
    "%d packages processed; %d changed by the rules, %d of them with a renamed argument.",
    nrow(packages),
    nrow(changed),
    sum(changed$n_renamed > 0)
  ),
  "",
  paste0("- ", names(status_counts), ": ", status_counts),
  "",
  "A renamed argument works only with igraph 3.0.0; an added name works with any version.",
  ""
)
if (nrow(changed)) {
  summary <- c(
    summary,
    "| Package | Rewrites | Renamed | Files | Parses | Last push | Archived | Stars |",
    "|---|---:|---:|---:|---|---|---|---:|",
    sprintf(
      "| [%s](https://github.com/%s) | %d | %d | %d | %s | %s | %s | %s |",
      changed$package,
      changed$repo,
      changed$n_matches,
      changed$n_renamed,
      changed$n_files,
      ifelse(changed$parses %in% TRUE, "yes", "**no**"),
      changed$pushed,
      ifelse(changed$archived %in% TRUE, "**yes**", "no"),
      changed$stars
    )
  )
}
writeLines(summary, file.path(out_dir, "summary.md"))

# A matrix holds at most 256 jobs; `changed` is sorted by rewrites.
checkable <- head(changed$package[changed$parses %in% TRUE], 256)
cat(
  "matrix=",
  jsonlite::toJSON(list(package = checkable)),
  "\n",
  "n=",
  length(checkable),
  "\n",
  sep = ""
)

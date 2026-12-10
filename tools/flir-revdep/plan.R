#!/usr/bin/env Rscript
#
# List the CRAN packages that depend on or import igraph and name a GitHub
# repository, and deal them into shards for the rewrite jobs of
# .github/workflows/flir-revdep.yaml.
#
# Environment variables:
#   PACKAGES  - comma-separated package names to restrict the run to (optional)
#   LIMIT     - check only this many packages, a seeded sample (default 0: all)
#   SHARDS    - number of shards (default 20)
#   OUT_DIR   - where packages.csv lands (default flir-revdep)
#
# Writes OUT_DIR/packages.csv (package, repo, shard) and prints the shard
# matrix as `matrix=<json>` for $GITHUB_OUTPUT.

out_dir <- Sys.getenv("OUT_DIR", "flir-revdep")
n_shards <- as.integer(Sys.getenv("SHARDS", "20"))
only <- trimws(strsplit(Sys.getenv("PACKAGES"), ",")[[1]])

db <- tools::CRAN_package_db()
revdeps <- tools::package_dependencies(
  "igraph",
  db = db,
  which = c("Depends", "Imports"),
  reverse = TRUE
)[[1]]
db <- db[db$Package %in% revdeps & !duplicated(db$Package), ]

# The first github.com/<owner>/<repo> in URL, then in BugReports.
github_repo <- function(...) {
  urls <- paste(...)
  hit <- regexpr("github[.]com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+", urls)
  repo <- rep(NA_character_, length(urls))
  repo[hit > 0] <- sub("^github[.]com/", "", regmatches(urls, hit))
  sub("[.]git$", "", repo)
}
packages <- data.frame(
  package = db$Package,
  repo = github_repo(db$URL, db$BugReports)
)
packages <- packages[!is.na(packages$repo), ]
if (length(only)) {
  packages <- packages[packages$package %in% only, ]
}
n_github <- nrow(packages)
limit <- as.integer(Sys.getenv("LIMIT", "0"))
if (limit > 0 && limit < nrow(packages)) {
  # Seeded: the same while CRAN's list of reverse dependencies stays the same.
  set.seed(2933)
  packages <- packages[sample(nrow(packages), limit), ]
}
packages <- packages[order(packages$package), ]
n_shards <- max(1L, min(n_shards, nrow(packages)))
packages$shard <- rep_len(seq_len(n_shards), nrow(packages))

dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
write.csv(packages, file.path(out_dir, "packages.csv"), row.names = FALSE)
message(
  n_github,
  " of ",
  length(revdeps),
  " reverse dependencies name a GitHub repository; processing ",
  nrow(packages),
  " in ",
  n_shards,
  " shards."
)
cat(
  "matrix=",
  jsonlite::toJSON(list(shard = seq_len(n_shards))),
  "\n",
  sep = ""
)

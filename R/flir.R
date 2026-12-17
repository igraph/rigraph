# flir rules that rewrite calls igraph 3.0.0 changed
#
# Optional arguments of many functions moved behind `...` in igraph 3.0.0, and
# some were renamed. For each function in `flir_migrations` (generated from the
# argument-migration registry by tools/generate-flir-rules.R), the rules match
# the argument R would have bound to an old formal that moved, and rewrite it to
# `<new name> = <value>`, in three cases:
#
# - passed by its old name, or by an abbreviation unique under the old formals;
# - passed as the k-th unnamed argument of a call that is not piped;
# - passed as the (k-1)-th unnamed argument of a call on the right of `|>`,
#   or of `%>%`, `%T>%` or `%<>%` without a `.` placeholder.
#
# The positional cases only fire when the binding is decidable from syntax: no
# named argument that could take one of the old formals 1..k (k being the
# position of the rule's formal among the old formals), no empty slot, no
# `...`. tools/flir-demo/calls.R holds a call of each kind, with what R binds
# there. Every other call is left to the runtime recovery. See
# https://github.com/igraph/rigraph/issues/2933.
#
# A call counts as one to `<fn>` when written `<fn>()`, `<package>::<fn>()` or
# `<package>:::<fn>()`, `<package>` being this package's name. Syntax cannot
# tell which package a bare `<fn>()` comes from, so the rules also rewrite a
# bare call to a function of the same name from another package, e.g.
# `degree()` from sna or `simplify()` from purrr.
#
# The YAML lives in inst/flir/rule.yml.mustache, rendered with whisker.

#' Rewrite calls to igraph functions whose arguments changed in igraph 3.0.0
#'
#' @description
#' In igraph 3.0.0, the optional arguments of many functions moved behind
#' `...`, and some were renamed, like `edge.attr.comb` of [simplify()], now
#' `edge_attr_combine`. They must be passed by their full name:
#' `components(g, "weak")` becomes `components(g, mode = "weak")`.
#' Old-style calls still work for now, with a deprecation message.
#'
#' `migrate_igraph_calls()` finds these calls in a project's R code with
#' [flir](https://flir.etiennebacher.com/) and rewrites them.
#' If an argument was renamed and the project has a `DESCRIPTION` that depends
#' on igraph, it also requires the igraph version that renamed it there.
#'
#' Run it with your changes committed, so that you can review the rewrite.
#'
#' @details
#' Some calls are left alone:
#' - calls in `.Rmd` and `.qmd` files and in roxygen examples, which flir does
#'   not read;
#' - calls where the argument's position cannot be told from the code alone,
#'   such as `degree(g, v = 1:3, "out")`, a call with an empty argument, or one
#'   passing `...`.
#'
#' The deprecation messages igraph emits when your code runs point to those
#' calls.
#'
#' Syntax cannot tell which package a call comes from, so a call to a function
#' of the same name from another package, such as `degree()` from sna, is
#' rewritten too: read the diff.
#'
#' The flir rules are written to a cache folder, [tools::R_user_dir()], once
#' per igraph version.
#'
#' @param path The project's root folder.
#' @param dirs The folders of `path` whose R files are rewritten, `"."` for all
#'   of them. Those that do not exist are skipped.
#' @param fix If `FALSE`, only lists the calls to rewrite.
#' @param force Passed to [flir::fix()]: if `TRUE`, rewrites files with
#'   uncommitted changes, and several files of a project flir does not find in
#'   Git, which it looks for in `path` only.
#'
#' @return The calls to rewrite, as a data frame with one row per argument,
#'   invisibly when `fix = TRUE`.
#' @family versions
#' @export
#' @examples
#' \dontrun{
#' # List the calls to rewrite
#' migrate_igraph_calls(fix = FALSE)
#'
#' # Rewrite them
#' migrate_igraph_calls()
#' }
migrate_igraph_calls <- function(
  path = ".",
  dirs = c("R", "tests"),
  fix = TRUE,
  force = FALSE
) {
  # flir::lint() and flir::fix() call withr, which flir only suggests.
  rlang::check_installed(
    c("flir", "whisker", "withr"),
    "to rewrite calls to igraph functions."
  )
  path <- normalizePath(path, mustWork = TRUE)
  existing <- dirs[dir.exists(file.path(path, dirs))]
  if (!length(existing)) {
    cli::cli_abort("None of {.file {dirs}} exists in {.path {path}}.")
  }
  # flir only finds `.R` files in a folder, so `.r` files are listed too.
  files <- list.files(
    file.path(path, existing),
    "[.][Rr]$",
    recursive = TRUE,
    full.names = TRUE
  )
  if (!length(files)) {
    cli::cli_inform(c(v = "No R file in {.file {existing}}."))
    return(invisible(data.frame()))
  }
  rules <- flir_cached_rules()

  # flir reads the project's settings and Git status from the working directory.
  old_wd <- setwd(path)
  on.exit(setwd(old_wd), add = TRUE)
  # On GitHub Actions, flir::lint() logs annotations instead of returning the
  # lints.
  github_actions <- Sys.getenv("GITHUB_ACTIONS", NA)
  Sys.unsetenv("GITHUB_ACTIONS")
  on.exit(
    if (!is.na(github_actions)) Sys.setenv(GITHUB_ACTIONS = github_actions),
    add = TRUE
  )

  lints <- as.data.frame(flir::lint(
    files,
    linters = rules,
    open = FALSE,
    use_cache = FALSE,
    verbose = FALSE
  ))
  if (!nrow(lints)) {
    cli::cli_inform(c(v = "No call to rewrite."))
    return(invisible(lints))
  }
  lints <- flir_describe_lints(lints)
  if (!fix) {
    cli::cli_inform(c(
      i = "{nrow(lints)} argument{?s} to rewrite in {length(unique(lints$file))} file{?s}.",
      i = "Rewrite them with {.code migrate_igraph_calls(fix = TRUE)}."
    ))
    return(lints)
  }

  flir::fix(files, linters = rules, force = force)

  renamed <- lints[lints$renamed, ]
  if (nrow(renamed)) {
    minimum <- max(numeric_version(renamed$when))
    flir_require_version(file.path(path, "DESCRIPTION"), minimum)
  }
  cli::cli_inform(c(
    "Next:",
    "*" = "Read the diff.",
    "*" = "Run your tests.",
    "*" = "Look for the calls left alone: in {.file .Rmd} files, roxygen
      examples, and calls the rules cannot decide.
      igraph's deprecation messages point to them."
  ))
  invisible(lints)
}

# The rule files for this version of the package, written to the user cache
# the first time. Rules written by other versions are removed.
flir_cached_rules <- function() {
  cache <- file.path(
    tools::R_user_dir(get_package_name(), "cache"),
    "flir-rules"
  )
  dir <- file.path(
    cache,
    as.character(utils::packageVersion(get_package_name()))
  )
  rules <- list.files(dir, "^migrate-.*[.]yml$", full.names = TRUE)
  if (length(rules) != length(flir_migrations)) {
    unlink(cache, recursive = TRUE)
    rules <- flir_write_rules(dir)
  }
  rules
}

# Adds to flir's lints the migration each one comes from: the version, the old
# and new names of the argument, and whether it was renamed.
flir_describe_lints <- function(lints) {
  # The rule ids are `igraph-<when>-<fn>-<old name>`, and the messages say
  # "igraph <when> requires `<new name>` of `<fn>()` ...".
  parts <- regmatches(
    lints$id,
    regexec("^[^-]+-([^-]+)-(.+)-([^-]+)$", lints$id)
  )
  lints$when <- vapply(parts, `[`, "", 2L)
  lints$fn <- vapply(parts, `[`, "", 3L)
  lints$old_name <- vapply(parts, `[`, "", 4L)
  lints$new_name <- sub(".*requires `([^` ]+).*", "\\1", lints$message)
  lints$renamed <- lints$old_name != lints$new_name
  lints
}

# Requires at least `minimum` of this package in the Depends or Imports field
# of `description`, editing the one line that names it so as to leave the rest
# of the file as it is.
flir_require_version <- function(description, minimum) {
  package <- get_package_name()
  if (!file.exists(description)) {
    return(invisible())
  }
  lines <- readLines(description)
  field <- cumsum(grepl("^[^[:space:]]", lines))
  field_name <- sub(":.*", "", lines[match(field, field)])
  pattern <- paste0(
    "(^|[[:space:]:,])",
    flir_escape_dots(package),
    "([[:space:]]*\\(([^)]*)\\))?([[:space:]]*(,|$))"
  )
  hit <- which(field_name %in% c("Depends", "Imports") & grepl(pattern, lines))
  if (length(hit) != 1L) {
    cli::cli_inform(c(
      "!" = "Require {.pkg {package}} (>= {minimum}) in {.file DESCRIPTION}:
        the rewrite renamed arguments."
    ))
    return(invisible())
  }
  current <- regmatches(lines[[hit]], regexec(pattern, lines[[hit]]))[[1]][[4]]
  current_minimum <- sub("^>=[[:space:]]*", "", current)
  if (
    grepl("^>=", current) &&
      numeric_version(current_minimum) >= minimum
  ) {
    return(invisible())
  }
  lines[[hit]] <- sub(
    pattern,
    paste0("\\1", package, " (>= ", minimum, ")\\4"),
    lines[[hit]]
  )
  writeLines(lines, description)
  cli::cli_inform(c(
    v = "Required {.pkg {package}} (>= {minimum}) in {.file DESCRIPTION}:
      the rewrite renamed arguments."
  ))
}

# Writes one file `migrate-<when>-<fn>.yml` per function in `fns` to `dir`,
# holding one rule per old formal that moved behind `...`. Returns the paths.
flir_write_rules <- function(dir, fns = NULL) {
  rlang::check_installed("whisker", "to write the flir rules.")
  migrations <- flir_migrations
  if (!is.null(fns)) {
    unknown <- setdiff(fns, names(migrations))
    if (length(unknown)) {
      cli::cli_abort("No argument migration for {.fn {unknown}}.")
    }
    migrations <- migrations[fns]
  }
  template <- paste(
    readLines(system.file(
      "flir",
      "rule.yml.mustache",
      package = get_package_name()
    )),
    collapse = "\n"
  )
  dir.create(dir, recursive = TRUE, showWarnings = FALSE)
  paths <- file.path(
    dir,
    sprintf(
      "migrate-%s-%s.yml",
      vapply(migrations, `[[`, "", "when"),
      names(migrations)
    )
  )
  for (i in seq_along(migrations)) {
    writeLines(
      flir_render_rule_file(migrations[[i]], template),
      paths[[i]],
      sep = ""
    )
  }
  paths
}

# The rule file for one migration: one YAML document per old formal that moved
# behind `...`.
flir_render_rule_file <- function(migration, template) {
  rules <- Map(
    flir_template_values,
    list(migration),
    migration$recover_old,
    migration$recover_new
  )
  rendered <- vapply(rules, whisker::whisker.render, "", template = template)
  # whisker drops the template's final newline.
  paste0(rendered, "\n", collapse = "---\n")
}

# The values the template fills in for the rule moving `old_name` to
# `new_name`.
flir_template_values <- function(migration, old_name, new_name) {
  position <- match(old_name, migration$old)
  # Writing the new name over itself would change nothing yet lint forever.
  old_name_spellings <- setdiff(
    flir_names_that_bind_to(old_name, migration$old),
    new_name
  )
  # A named argument that may bind to one of the old formals up to `position`
  # shifts the unnamed ones, so the positional branches must not fire.
  names_blocking_position <- flir_abbreviations(migration$old[seq_len(
    position
  )])
  list(
    when = migration$when,
    fn = migration$fn,
    regex_matching_function_name = paste0(
      "^(",
      flir_escape_dots(get_package_name()),
      ":::?)?",
      flir_escape_dots(migration$fn),
      "$"
    ),
    old_name = old_name,
    new_name = new_name,
    regex_matching_old_name_spellings = if (length(old_name_spellings)) {
      flir_regex_any_of(old_name_spellings)
    } else {
      FALSE
    },
    regex_matching_names_blocking_position = flir_regex_any_of(
      names_blocking_position
    ),
    position = position,
    # On the right of a pipe the first formal is filled by the left-hand side.
    position_after_pipe = if (position > 1L) position - 1L else FALSE
  )
}

# The names R binds to the formal `name` among `formals`: the full name, plus
# every abbreviation of it no other formal claims. `duplicates.ok = TRUE` makes
# `pmatch()` match each abbreviation on its own: by default it would match them
# jointly, as in a call, and the exact match would take `name` away from the
# shorter ones. For `mode` of `degree()`:
#
#   formals <- c("graph", "v", "mode", "loops", "normalized")
#   abbreviations <- c("m", "mo", "mod", "mode")
#   pmatch(abbreviations, formals)  # NA NA NA 3
#   pmatch(abbreviations, formals, duplicates.ok = TRUE)  # 3 3 3 3
#
# For `clique_size_counts()`, whose old formals share prefixes, `m` and `ma`
# are ambiguous and are left out:
#
#   formals <- c("graph", "min", "max", "maximal")
#   flir_names_that_bind_to("min", formals)  # "mi" "min"
#   flir_names_that_bind_to("max", formals)  # "max"
#   flir_names_that_bind_to("maximal", formals)  # "maxi" "maxim" "maxima" "maximal"
flir_names_that_bind_to <- function(name, formals) {
  abbreviations <- flir_abbreviations(name)
  bound_to_formal <- pmatch(abbreviations, formals, duplicates.ok = TRUE)
  abbreviations[bound_to_formal %in% match(name, formals)]
}

# Every abbreviation of every name in `names`, the full names included.
flir_abbreviations <- function(names) {
  unique(unlist(lapply(names, function(name) {
    substring(name, 1, seq_len(nchar(name)))
  })))
}

# A regex matching any of the names `x` in full.
flir_regex_any_of <- function(x) {
  paste0("^(", paste(flir_escape_dots(x), collapse = "|"), ")$")
}

flir_escape_dots <- function(x) {
  gsub(".", "[.]", x, fixed = TRUE)
}

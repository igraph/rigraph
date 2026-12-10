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
# `<package>:::<fn>()`, `<package>` being this package's name. Syntax cannot tell which package a bare `<fn>()` comes
# from, so the rules also rewrite a bare call to a function of the same name
# from another package, e.g. `degree()` from sna or `simplify()` from purrr.
#
# The YAML lives in inst/flir/rule.yml.mustache, rendered with whisker.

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

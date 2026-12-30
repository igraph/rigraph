# Test fixture for the in-place argument-migration generator
# (tools/migrations/fixture.R, tools/generate-migrations.R).
# `migration_fixture()` carries a generated
# ARG_HANDLE block that recovers a legacy call to its pre-3.0.0 signature
# f(graph, n, weight, kind, directed) -- now
# f(graph, n, ..., weights, type, directed), with `weight` renamed to `weights`
# and `kind` to `type` (`directed` survives unchanged). The names are chosen so
# the tests can exercise two renames, unique and ambiguous abbreviations, and
# base-R matching of the head args (`graph`, `n`). It exists only to exercise the
# generator end-to-end; see tests/testthat/test-migration-fixture.R.

#' @noRd
migration_fixture <- function(
  graph,
  n,
  ...,
  weights = NULL,
  type = "out",
  directed = FALSE
) {
  # BEGIN GENERATED ARG_HANDLE: migration_fixture, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: migration_fixture(graph, n, weight, kind, directed)
    .old_signature <- function(weight, kind, directed, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn migration_fixture}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn migration_fixture}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(weight)) base::c(weights = "weight"),
        if (!base::missing(kind)) base::c(type = "kind"),
        if (!base::missing(directed)) base::c(directed = "directed")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(directed)) "directed"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      .arg_conflict <- base::intersect(.arg_names, base::c(
        if (!base::missing(weights)) "weights",
        if (!base::missing(type)) "type"
      ))
      if (base::length(.arg_conflict) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn migration_fixture} was supplied more than once.", i = "Pass it exactly once, by its new name {.arg {(.arg_conflict)}}."))
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("weight", "kind", "directed")[base::pmatch(.arg_tags, base::c("weight", "kind", "directed"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `migration_fixture()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  migration_fixture(", base::paste(base::c("graph", "n", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    migration_fixture(", base::paste(base::c("graph", "n", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  list(
    graph = graph,
    n = n,
    weights = weights,
    type = type,
    directed = directed
  )
}

# Second fixture: head/recoverable prefix overlaps. `dim` (recoverable) is a
# strict prefix of the head arg `dimvector`, and the head arg `p` is a strict
# prefix of the recoverable `permutation` -- the two shapes that
# make_lattice()- and sample_correlated_gnp_pair()-style signatures hit. The
# generated block gains a `.arg_forbidden` guard that rejects the forbidden
# prefixes (`d`, `di`) when legacy arguments in `...` engage recovery; with
# empty dots they bind the head arg via plain partial matching.
migration_fixture_prefix <- function(
  dimvector,
  p,
  ...,
  dim = NULL,
  permutation = NULL
) {
  # BEGIN GENERATED ARG_HANDLE: migration_fixture_prefix, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    .arg_forbidden <- base::intersect(base::names(base::sys.call()), base::c("d", "di"))
    if (base::length(.arg_forbidden) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_forbidden)}} matches multiple formal arguments of {.fn migration_fixture_prefix}.", i = "Spell out the full argument name."))
    # Pre-3.0.0 signature: migration_fixture_prefix(dimvector, p, dim, permutation)
    .old_signature <- function(dim, permutation, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn migration_fixture_prefix}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn migration_fixture_prefix}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(dim)) base::c(dim = "dim"),
        if (!base::missing(permutation)) base::c(permutation = "permutation")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(dim)) "dim",
      if (!base::missing(permutation)) "permutation"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("dim", "permutation")[base::pmatch(.arg_tags, base::c("dim", "permutation"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `migration_fixture_prefix()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  migration_fixture_prefix(", base::paste(base::c("dimvector", "p", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    migration_fixture_prefix(", base::paste(base::c("dimvector", "p", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  list(
    dimvector = dimvector,
    p = p,
    dim = dim,
    permutation = permutation
  )
}

# Third fixture: the two hazards a generated block faces in a real function
# body. `names` and `c` are argument names, so the block's own calls would
# resolve to them unless every call is namespace-qualified -- and a *missing*
# formal is worse than a shadowing one, since R forces the promise while looking
# for a function of that name. `attr` was renamed to `weights` while a
# deprecated `attr` formal stayed behind, so `attr =` binds that formal while
# its abbreviations (`a`, `at`, `att`) could mean either and are rejected. This
# is the as_adjacency_matrix()/as_biadjacency_matrix() shape.
migration_fixture_shadow <- function(
  graph,
  ...,
  weights = NULL,
  names = TRUE,
  c = NULL,
  attr = deprecated()
) {
  # BEGIN GENERATED ARG_HANDLE: migration_fixture_shadow, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    .arg_ambiguous <- base::intersect(base::names(base::substitute(...())), base::c("a", "at", "att"))
    if (base::length(.arg_ambiguous) > 0L) cli::cli_abort("Argument {.arg {(.arg_ambiguous[[1L]])}} matches multiple arguments of {.fn migration_fixture_shadow}.")
    # Pre-3.0.0 signature: migration_fixture_shadow(graph, attr, names, c)
    .old_signature <- function(attr, names, c, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn migration_fixture_shadow}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn migration_fixture_shadow}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(attr)) base::c(weights = "attr"),
        if (!base::missing(names)) base::c(names = "names"),
        if (!base::missing(c)) base::c(c = "c")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(names)) "names",
      if (!base::missing(c)) "c"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      .arg_conflict <- base::intersect(.arg_names, base::c(
        if (!base::missing(weights)) "weights"
      ))
      if (base::length(.arg_conflict) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn migration_fixture_shadow} was supplied more than once.", i = "Pass it exactly once, by its new name {.arg {(.arg_conflict)}}."))
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("attr", "names", "c")[base::pmatch(.arg_tags, base::c("attr", "names", "c"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `migration_fixture_shadow()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  migration_fixture_shadow(", base::paste(base::c("graph", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    migration_fixture_shadow(", base::paste(base::c("graph", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  list(graph = graph, weights = weights, names = names, c = c, attr = attr)
}

# `migration_fixture_rename()`: pre-3.0.0 signature f(graph, from, to, kind,
# directed), now f(graph, vertices, to, ..., type, directed) with `from` renamed
# to `vertices` in its head slot and kept as a deprecated formal.
#' @noRd
migration_fixture_rename <- function(
  graph,
  vertices = NULL,
  to = NULL,
  ...,
  type = "out",
  directed = FALSE,
  from = deprecated()
) {
  # BEGIN GENERATED ARG_HANDLE: migration_fixture_rename, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (!base::missing(from)) {
    # Pre-3.0.0 signature: migration_fixture_rename(graph, from, to, kind, directed)
    .legacy_signature <- function(graph, from, to, kind, directed, ...) {
      base::list(env = base::environment(), n_extra = ...length(), extra = base::as.character(base::names(base::substitute(...()))), recovered = base::c(
        if (!base::missing(graph)) base::c(graph = "graph"),
        if (!base::missing(from)) base::c(vertices = "from"),
        if (!base::missing(to)) base::c(to = "to"),
        if (!base::missing(kind)) base::c(type = "kind"),
        if (!base::missing(directed)) base::c(directed = "directed")
      ))
    }
    .arg_call <- base::sys.call()
    .arg_call[[1L]] <- .legacy_signature
    .arg_handle <- base::eval(.arg_call, base::parent.frame())
    .arg_extra <- .arg_handle$extra
    if (.arg_handle$n_extra > base::sum(base::nzchar(.arg_extra))) cli::cli_abort("Too many arguments passed to {.fn migration_fixture_rename}.")
    .arg_explicit <- base::c("graph", "vertices", "to", "type", "directed", "from")[base::pmatch(.arg_extra, base::c("graph", "vertices", "to", "type", "directed", "from"), duplicates.ok = TRUE)]
    if (base::anyNA(.arg_explicit)) cli::cli_abort("Unexpected argument passed to {.fn migration_fixture_rename}: {.arg {(.arg_extra[base::is.na(.arg_explicit)])}}.")
    .arg_recovered <- .arg_handle$recovered
    .arg_names <- base::names(.arg_recovered)
    .arg_conflict <- base::intersect(.arg_names, .arg_explicit)
    if (base::length(.arg_conflict) > 0L) {
      .arg_conflict <- .arg_conflict[[1L]]
      .arg_via <- .arg_recovered[[.arg_conflict]]
      cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn migration_fixture_rename} was supplied more than once.", i = if (base::is.element(.arg_via, base::names(.arg_call))) "It was also supplied via its legacy name {.arg {(.arg_via)}}." else "It was also passed by position, as {.arg {(.arg_via)}} of the old signature."))
    }
    for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
    if (!base::missing(from)) lifecycle::deprecate_soft("3.0.0", "migration_fixture_rename(from = )", "migration_fixture_rename(vertices = )")
    .arg_tail <- .arg_recovered[base::is.element(.arg_recovered, base::c("kind", "directed"))]
    .arg_tail <- .arg_tail[!base::is.element(.arg_tail, base::names(.arg_call)) | base::names(.arg_tail) != .arg_tail]
    if (base::length(.arg_tail) > 0L) {
      .arg_shown <- base::ifelse(base::is.element(.arg_tail, base::names(.arg_call)), base::paste0(.arg_tail, " = "), .arg_tail)
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `migration_fixture_rename()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  migration_fixture_rename(", base::paste(base::c("graph", "vertices", "to", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    migration_fixture_rename(", base::paste(base::c("graph", "vertices", "to", base::paste0(base::names(.arg_tail), " = ")), collapse = ", "), ")")
        )
      )
    }
  } else if (...length() > 0L) {
    .arg_forbidden <- base::intersect(base::names(base::sys.call()), base::c("t"))
    if (base::length(.arg_forbidden) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_forbidden)}} matches multiple formal arguments of {.fn migration_fixture_rename}.", i = "Spell out the full argument name."))
    # Pre-3.0.0 signature: migration_fixture_rename(graph, from, to, kind, directed)
    .old_signature <- function(kind, directed, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn migration_fixture_rename}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn migration_fixture_rename}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(kind)) base::c(type = "kind"),
        if (!base::missing(directed)) base::c(directed = "directed")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(directed)) "directed"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      .arg_conflict <- base::intersect(.arg_names, base::c(
        if (!base::missing(type)) "type"
      ))
      if (base::length(.arg_conflict) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn migration_fixture_rename} was supplied more than once.", i = "Pass it exactly once, by its new name {.arg {(.arg_conflict)}}."))
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("kind", "directed")[base::pmatch(.arg_tags, base::c("kind", "directed"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `migration_fixture_rename()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  migration_fixture_rename(", base::paste(base::c("graph", "vertices", "to", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    migration_fixture_rename(", base::paste(base::c("graph", "vertices", "to", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  list(
    graph = graph,
    vertices = vertices,
    to = to,
    type = type,
    directed = directed
  )
}

# `migration_fixture_rename_nodots()`: pre-3.0.0 signature f(graph, name, index,
# value), now f(graph, name, vertices, value) with `index` renamed to
# `vertices` and no `...` (the set_vertex_attr() shape).
#' @noRd
migration_fixture_rename_nodots <- function(
  graph,
  name,
  vertices = NULL,
  value,
  index = deprecated()
) {
  # BEGIN GENERATED ARG_HANDLE: migration_fixture_rename_nodots, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (!base::missing(index)) {
    # Pre-3.0.0 signature: migration_fixture_rename_nodots(graph, name, index, value)
    .legacy_signature <- function(graph, name, index, value, ...) {
      base::list(env = base::environment(), n_extra = ...length(), extra = base::as.character(base::names(base::substitute(...()))), recovered = base::c(
        if (!base::missing(graph)) base::c(graph = "graph"),
        if (!base::missing(name)) base::c(name = "name"),
        if (!base::missing(index)) base::c(vertices = "index"),
        if (!base::missing(value)) base::c(value = "value")
      ))
    }
    .arg_call <- base::sys.call()
    .arg_call[[1L]] <- .legacy_signature
    .arg_handle <- base::eval(.arg_call, base::parent.frame())
    .arg_extra <- .arg_handle$extra
    if (.arg_handle$n_extra > base::sum(base::nzchar(.arg_extra))) cli::cli_abort("Too many arguments passed to {.fn migration_fixture_rename_nodots}.")
    .arg_explicit <- base::c("graph", "name", "vertices", "value", "index")[base::pmatch(.arg_extra, base::c("graph", "name", "vertices", "value", "index"), duplicates.ok = TRUE)]
    if (base::anyNA(.arg_explicit)) cli::cli_abort("Unexpected argument passed to {.fn migration_fixture_rename_nodots}: {.arg {(.arg_extra[base::is.na(.arg_explicit)])}}.")
    .arg_recovered <- .arg_handle$recovered
    .arg_names <- base::names(.arg_recovered)
    .arg_conflict <- base::intersect(.arg_names, .arg_explicit)
    if (base::length(.arg_conflict) > 0L) {
      .arg_conflict <- .arg_conflict[[1L]]
      .arg_via <- .arg_recovered[[.arg_conflict]]
      cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn migration_fixture_rename_nodots} was supplied more than once.", i = if (base::is.element(.arg_via, base::names(.arg_call))) "It was also supplied via its legacy name {.arg {(.arg_via)}}." else "It was also passed by position, as {.arg {(.arg_via)}} of the old signature."))
    }
    for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
    if (!base::missing(index)) lifecycle::deprecate_soft("3.0.0", "migration_fixture_rename_nodots(index = )", "migration_fixture_rename_nodots(vertices = )")
  }
  # END GENERATED ARG_HANDLE

  list(graph = graph, name = name, vertices = vertices, value = value)
}

# The replacement-function twin of `migration_fixture_rename_nodots()`.
#' @noRd
`migration_fixture_rename<-` <- function(
  graph,
  name,
  vertices = NULL,
  index = deprecated(),
  value
) {
  # BEGIN GENERATED ARG_HANDLE: migration_fixture_rename<-, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (!base::missing(index)) {
    # Pre-3.0.0 signature: migration_fixture_rename<-(graph, name, index, value)
    .legacy_signature <- function(graph, name, index, value, ...) {
      base::list(env = base::environment(), n_extra = ...length(), extra = base::as.character(base::names(base::substitute(...()))), recovered = base::c(
        if (!base::missing(graph)) base::c(graph = "graph"),
        if (!base::missing(name)) base::c(name = "name"),
        if (!base::missing(index)) base::c(vertices = "index"),
        if (!base::missing(value)) base::c(value = "value")
      ))
    }
    .arg_call <- base::sys.call()
    .arg_call[[1L]] <- .legacy_signature
    .arg_tmp <- base::vapply(base::as.list(.arg_call), base::identical, NA, base::as.name("*tmp*"))
    if (base::any(.arg_tmp)) .arg_call[.arg_tmp] <- base::list(graph)
    .arg_handle <- base::eval(.arg_call, base::parent.frame())
    .arg_extra <- .arg_handle$extra
    if (.arg_handle$n_extra > base::sum(base::nzchar(.arg_extra))) cli::cli_abort("Too many arguments passed to {.fn migration_fixture_rename<-}.")
    .arg_explicit <- base::c("graph", "name", "vertices", "value", "index")[base::pmatch(.arg_extra, base::c("graph", "name", "vertices", "value", "index"), duplicates.ok = TRUE)]
    if (base::anyNA(.arg_explicit)) cli::cli_abort("Unexpected argument passed to {.fn migration_fixture_rename<-}: {.arg {(.arg_extra[base::is.na(.arg_explicit)])}}.")
    .arg_recovered <- .arg_handle$recovered
    .arg_names <- base::names(.arg_recovered)
    .arg_conflict <- base::intersect(.arg_names, .arg_explicit)
    if (base::length(.arg_conflict) > 0L) {
      .arg_conflict <- .arg_conflict[[1L]]
      .arg_via <- .arg_recovered[[.arg_conflict]]
      cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn migration_fixture_rename<-} was supplied more than once.", i = if (base::is.element(.arg_via, base::names(.arg_call))) "It was also supplied via its legacy name {.arg {(.arg_via)}}." else "It was also passed by position, as {.arg {(.arg_via)}} of the old signature."))
    }
    for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
    if (!base::missing(index)) lifecycle::deprecate_soft("3.0.0", "`migration_fixture_rename<-`(index = )", "`migration_fixture_rename<-`(vertices = )")
  }
  # END GENERATED ARG_HANDLE

  graph[[name]] <- list(vertices = vertices, value = value)
  graph
}

# `migration_fixture_passthrough()`: pre-3.0.0 signature f(x, from, to, ...),
# now f(x, vertices, to, ...) with `from` renamed to `vertices` and `...`
# passed on.
#' @noRd
migration_fixture_passthrough <- function(
  x,
  vertices = NULL,
  to = NULL,
  ...,
  from = deprecated()
) {
  # BEGIN GENERATED ARG_HANDLE: migration_fixture_passthrough, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (!base::missing(from)) {
    # Pre-3.0.0 signature: migration_fixture_passthrough(x, from, to)
    .legacy_signature <- function(x, from, to, ...) {
      base::list(env = base::environment(), n_extra = ...length(), extra = base::as.character(base::names(base::substitute(...()))), recovered = base::c(
        if (!base::missing(x)) base::c(x = "x"),
        if (!base::missing(from)) base::c(vertices = "from"),
        if (!base::missing(to)) base::c(to = "to")
      ))
    }
    .arg_call <- base::sys.call()
    .arg_call[[1L]] <- .legacy_signature
    .arg_handle <- base::eval(.arg_call, base::parent.frame())
    .arg_extra <- .arg_handle$extra
    if (base::length(.arg_extra) < .arg_handle$n_extra) .arg_extra <- base::rep("", .arg_handle$n_extra)
    .arg_explicit <- base::c("x", "vertices", "to", "from")[base::pmatch(.arg_extra, base::c("x", "vertices", "to", "from"), duplicates.ok = TRUE)]
    if (base::sum(base::is.na(.arg_explicit)) != ...length()) cli::cli_abort(base::c("Can't match this call to the pre-3.0.0 signature of {.fn migration_fixture_passthrough}.", i = "Name its arguments."))
    .arg_explicit <- .arg_explicit[!base::is.na(.arg_explicit)]
    .arg_recovered <- .arg_handle$recovered
    .arg_names <- base::names(.arg_recovered)
    .arg_conflict <- base::intersect(.arg_names, .arg_explicit)
    if (base::length(.arg_conflict) > 0L) {
      .arg_conflict <- .arg_conflict[[1L]]
      .arg_via <- .arg_recovered[[.arg_conflict]]
      cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn migration_fixture_passthrough} was supplied more than once.", i = if (base::is.element(.arg_via, base::names(.arg_call))) "It was also supplied via its legacy name {.arg {(.arg_via)}}." else "It was also passed by position, as {.arg {(.arg_via)}} of the old signature."))
    }
    for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
    if (!base::missing(from)) lifecycle::deprecate_soft("3.0.0", "migration_fixture_passthrough(from = )", "migration_fixture_passthrough(vertices = )")
  }
  # END GENERATED ARG_HANDLE

  list(x = x, vertices = vertices, to = to, dots = list(...))
}

skip_if_no_glpk <- function() {
  if (!has_glpk()) skip("No GLPK library")
}

skip_if_no_graphml <- function() {
  if (!has_graphml()) skip("No GraphML support")
}

# graph_from_graphdb(...), skipping the test when the graph database cannot be
# downloaded (offline, outage, sandboxed mirrors answering 403).
# Before the error, an unreachable database makes file() warn
# "cannot open URL", so warnings are held back until the call has returned;
# after a successful download they are signalled again, so the caller still
# sees every one (expect_silent() fails on them).
graph_from_graphdb_or_skip <- function(...) {
  warnings <- list()
  g <- tryCatch(
    withCallingHandlers(
      graph_from_graphdb(...),
      warning = function(w) {
        warnings[[length(warnings) + 1L]] <<- w
        invokeRestart("muffleWarning")
      }
    ),
    error = function(e) e
  )
  if (inherits(g, "error")) {
    skip(paste("graph database unreachable:", conditionMessage(g)))
  }
  for (w in warnings) {
    warning(w)
  }
  g
}

# Drop-in replacement for withr::local_seed() in tests.
# Sets the RNG seed (and optionally pins the RNG version via `rng_version`,
# e.g. "3.5.0") and restores the pre-call global RNG state when `.local_envir`
# exits (the current test_that block, or the enclosing helper function when
# called from one).
#
# Self-contained: it does its own save/restore, so it does not depend on withr's
# local_seed() (whose RNG-version/kind restore has had ordering regressions, see
# https://github.com/r-lib/withr/issues/167).
# withr::defer is used only as the deferral primitive; it fires reliably in both
# test blocks and function frames.
#
# The RNG version is pinned here rather than via a separate helper.
# Pairing a separate RNG-version helper (with its own deferred restore) alongside
# the seed restore ran the two restores in the wrong order and leaked the seed --
# e.g. restoring the kind after the seed discards the seed again.
# Folding the version pin into this one, correctly ordered restore point avoids
# that, so the seed never leaks.
igraph_local_seed <- function(
  seed,
  rng_version = NULL,
  # kind/normal.kind/sample.kind mirror set.seed()'s arguments of the same names.
  kind = NULL,
  normal.kind = NULL,
  sample.kind = NULL,
  .local_envir = parent.frame()
) {
  initial_kind <- RNGkind()
  initial_seed <- get0(".Random.seed", envir = globalenv(), inherits = FALSE)
  withr::defer(
    restore_rng_state(initial_kind, initial_seed),
    envir = .local_envir
  )

  if (!is.null(rng_version)) {
    # suppressWarnings: same "non-uniform 'Rounding' sampler used" note as in
    # restore_rng_state() -- RNGversion("3.5.0") selects that older sampler.
    suppressWarnings(RNGversion(rng_version))
  }

  set.seed(
    seed,
    kind = kind,
    normal.kind = normal.kind,
    sample.kind = sample.kind
  )

  # Return the previous seed invisibly, mirroring withr::local_dir()'s
  # and withr::local_locale()'s contract.
  # Interestingly, withr::local_seed() returns the new seed.
  invisible(initial_seed)
}

# Block form of igraph_local_seed(), mirroring withr::with_seed(): set the seed,
# evaluate `code`, then restore the previous global RNG state.
# `code` is a promise forced here -- after the seed is set -- and the seed is
# restored when this function returns, so the seeding is scoped to exactly the
# block.
# Use this (rather than igraph_local_seed) when a single test needs several
# independently seeded blocks with other code between them.
igraph_with_seed <- function(seed, code, rng_version = NULL, ...) {
  igraph_local_seed(seed, rng_version = rng_version, ...)
  code
}

# Restore the global RNG state (kind + .Random.seed) to a previously captured
# snapshot.
# `kind` is the result of RNGkind() and `state` is .Random.seed before the seed
# was set (or NULL if no RNG had been used yet).
# The kind is restored first -- changing the RNG kind discards .Random.seed --
# so that the seed assignment is the final word and the state round-trips exactly.
restore_rng_state <- function(kind, state) {
  # suppressWarnings: restoring an older sampler (e.g. the "Rounding"
  # sample.kind that RNGversion("3.5.0") selects) otherwise emits R's
  # "non-uniform 'Rounding' sampler used" note.
  # We're only putting back a state that was already in effect, so the note is
  # noise.
  suppressWarnings(do.call(RNGkind, as.list(kind)))
  if (is.null(state)) {
    if (exists(".Random.seed", envir = globalenv(), inherits = FALSE)) {
      rm(".Random.seed", envir = globalenv())
    }
  } else {
    assign(".Random.seed", state, envir = globalenv())
  }
}

expect_isomorphic <- function(g1, g2, ...) {
  expect_true(isomorphic(g1, g2, ...))
}

expect_not_isomorphic <- function(g1, g2, ...) {
  expect_false(isomorphic(g1, g2, ...))
}

expect_vcount <- function(graph, expected, ...) {
  expect_equal(object = vcount(graph), expected = expected, ...)
}

expect_ecount <- function(graph, expected, ...) {
  expect_equal(object = ecount(graph), expected = expected, ...)
}

expect_identical_graphs <- function(g1, g2, ...) {
  expect_true(identical_graphs(g1, g2, ...))
}

expect_not_identical_graphs <- function(g1, g2, ...) {
  expect_false(identical_graphs(g1, g2, ...))
}

scrub_igraph_file_paths <- function(y) {
  # Scrub file name and line number from error/warning messages
  # Handles "Source: filename:linenumber" and "At path/to/file:line :" patterns
  # The "At" pattern may have an optional space before the final colon
  y <- gsub("Source: [^:]+:(\\d+|xx|<linenumber>)", "Source: <file>:<line>", y)
  y <- gsub("At [^:]+:(\\d+|xx) ?:", "At <file>:<line>:", y)
  y
}

# What the two snapshot helpers below scrub: file paths and line numbers,
# and the package name, which differs between flavors (helper-snapshot.R).
scrub_igraph_snapshot <- function(y) {
  transform_package_name(scrub_igraph_file_paths(y))
}

expect_snapshot_igraph_error <- function(x, ...) {
  inject(expect_snapshot(
    {{ x }},
    error = TRUE,
    transform = scrub_igraph_snapshot,
    ...
  ))
}

expect_snapshot_igraph <- function(x, ...) {
  inject(expect_snapshot(
    {{ x }},
    transform = scrub_igraph_snapshot,
    ...
  ))
}

# Two identically-shaped named triangles sharing a `weight` vertex/edge
# attribute, used by the attribute-combination tests for graph operators.
make_named_pair <- function() {
  g1 <- graph_from_literal(A - B, B - C, C - A)
  g2 <- graph_from_literal(A - B, B - C, C - A)
  V(g1)$weight <- c(1, 2, 3)
  V(g2)$weight <- c(10, 20, 30)
  E(g1)$weight <- c(1, 2, 3)
  E(g2)$weight <- c(10, 20, 30)
  list(g1 = g1, g2 = g2)
}

# Checks an argument rename (#2788):
# a call using the legacy name `old` soft-deprecates
# and returns the same result as the call using the new name `new`.
# `args` holds the other arguments; both calls run under the same seed.
# The calls are evaluated in the caller's frame:
# a call made from this helper would count as internal to the package,
# which keeps the soft deprecation silent.
expect_legacy_arg <- function(
  fun,
  args,
  old,
  new,
  value,
  env = parent.frame()
) {
  rlang::local_options(lifecycle_verbosity = "warning")
  legacy <- as.call(c(fun, args, stats::setNames(list(value), old)))
  current <- as.call(c(fun, args, stats::setNames(list(value), new)))
  lifecycle::expect_deprecated(
    res_legacy <- igraph_with_seed(42, eval(legacy, env))
  )
  res <- igraph_with_seed(42, eval(current, env))
  expect_true(same_result(res_legacy, res))
}

# Like identical(), but compares graphs with identical_graphs(), also inside lists.
same_result <- function(x, y) {
  if (is_igraph(x) && is_igraph(y)) {
    return(identical_graphs(x, y))
  }
  if (is.list(x) && is.list(y) && !is_igraph(x) && !is_igraph(y)) {
    x <- unclass(x)
    y <- unclass(y)
    return(
      identical(names(x), names(y)) &&
        length(x) == length(y) &&
        all(vapply(
          seq_along(x),
          function(i) same_result(x[[i]], y[[i]]),
          logical(1)
        ))
    )
  }
  isTRUE(all.equal(x, y))
}

# Sets the deprecated `return.vs.es = FALSE` for the rest of the calling test,
# for tests of that still supported path.
# Only setting it is quiet, so that deprecations the test checks itself
# still come through; "quiet" also holds when IGRAPH_LIFECYCLE_ERRORS makes
# deprecations errors (setup-lifecycle.R).
local_return_vs_es_false <- function(.local_envir = parent.frame()) {
  rlang::with_options(
    lifecycle_verbosity = "quiet",
    local_igraph_options(return.vs.es = FALSE, .in = .local_envir)
  )
}

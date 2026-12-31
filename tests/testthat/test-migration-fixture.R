# jarl-ignore-file missing_argument: this is the test's point
# Tests for the in-place argument-migration generator (tools/generate-migrations.R)
# via the fixture `migration_fixture()` (R/migration-fixture.R). Old signature
# f(graph, n, weight, kind, directed); new f(graph, n, ..., weights, type,
# directed) with weight -> weights and kind -> type (directed survives). The
# head args (graph, n) stay before `...` and are matched by base R.

# ---- behaviour --------------------------------------------------------------

test_that("a correct new-API call is returned unchanged (and is silent)", {
  rlang::local_options(lifecycle_verbosity = "warning")
  expect_no_warning(
    res <- migration_fixture(
      "g",
      5,
      weights = 1:3,
      type = "in",
      directed = TRUE
    )
  )
  expect_equal(
    res,
    list(graph = "g", n = 5, weights = 1:3, type = "in", directed = TRUE)
  )
})

test_that("empty dots fall back to the formal defaults", {
  expect_equal(
    migration_fixture("g", 5),
    list(graph = "g", n = 5, weights = NULL, type = "out", directed = FALSE)
  )
})

test_that("a legacy positional call is recovered", {
  rlang::local_options(lifecycle_verbosity = "warning")
  lifecycle::expect_deprecated(
    res <- migration_fixture("g", 5, 1:3, "in", TRUE)
  )
  expect_equal(
    res,
    list(graph = "g", n = 5, weights = 1:3, type = "in", directed = TRUE)
  )
})

test_that("renamed-away old names are recovered by name", {
  rlang::local_options(lifecycle_verbosity = "warning")
  lifecycle::expect_deprecated(res <- migration_fixture("g", 5, weight = 1:3))
  expect_equal(res$weights, 1:3)
  lifecycle::expect_deprecated(res <- migration_fixture("g", 5, kind = "in"))
  expect_equal(res$type, "in")
})

test_that("abbreviations are recovered by partial match", {
  rlang::local_options(lifecycle_verbosity = "warning")
  lifecycle::expect_deprecated(res <- migration_fixture("g", 5, kin = "in"))
  expect_equal(res$type, "in")
  lifecycle::expect_deprecated(res <- migration_fixture("g", 5, dir = TRUE))
  expect_true(res$directed)
})

test_that("positional and named recovery can be mixed in one call", {
  rlang::local_options(lifecycle_verbosity = "warning")
  lifecycle::expect_deprecated(
    res <- migration_fixture("g", 5, 1:3, dir = TRUE)
  )
  expect_equal(res$weights, 1:3)
  expect_true(res$directed)
  expect_equal(res$type, "out")
})

test_that("head args go through base R partial matching, not our recovery", {
  # Abbreviating a head arg (before `...`) is plain R partial matching, not our
  # recovery. With `warnPartialMatchArgs` on, R emits its own partial-match
  # warning and our deprecation does not fire; when a tail arg is abbreviated
  # too, both warnings appear -- R's for the head, ours for the tail.
  #
  # Pin the option to FALSE before flipping it on: on R < 4.3, restoring
  # `warnPartialMatchArgs` to NULL (unset) does not switch the warning off
  # again, so it would leak into every later test and (on R 4.2) add a
  # partial-match warning to the `migration_fixture_prefix()` snapshots below.
  options(warnPartialMatchArgs = FALSE)
  rlang::local_options(
    lifecycle_verbosity = "warning",
    warnPartialMatchArgs = TRUE
  )
  expect_snapshot(migration_fixture(gr = "G", n = 5))
  expect_snapshot_igraph(migration_fixture(g = "G", 5, kind = "in"))
})

test_that("recovery emits a single deprecation warning, not one per slot", {
  rlang::local_options(lifecycle_verbosity = "warning")
  warnings <- character()
  withCallingHandlers(
    migration_fixture("g", 5, 1:3, "in", TRUE),
    lifecycle_warning_deprecated = function(w) {
      warnings <<- c(warnings, conditionMessage(w))
      invokeRestart("muffleWarning")
    }
  )
  expect_length(warnings, 1L)
})

# ---- empty argument slots (#2646) -------------------------------------------

# A call may leave a slot empty: a trailing comma, or a skipped positional,
# which is what magrittr writes for `x %>% f(., , directed = TRUE)`. Those used
# to match a formal by position and leave it missing; now they land in `...`.

test_that("a trailing comma is not an argument to recover", {
  rlang::local_options(lifecycle_verbosity = "warning")
  expect_no_warning(res <- migration_fixture("g", 5, ))
  expect_equal(
    res,
    list(graph = "g", n = 5, weights = NULL, type = "out", directed = FALSE)
  )
})

test_that("a trailing comma after new-API arguments is ignored", {
  rlang::local_options(lifecycle_verbosity = "warning")
  expect_no_warning(res <- migration_fixture("g", 5, type = "in", ))
  expect_equal(res$type, "in")
})

test_that("an empty slot still consumes its position during recovery", {
  # Old signature f(graph, n, weight, kind, directed): the empty slot took
  # `weight`, so "in"/TRUE must land on `type`/`directed`, not `weights`/`type`.
  rlang::local_options(lifecycle_verbosity = "warning")
  lifecycle::expect_deprecated(
    res <- migration_fixture("g", 5, , "in", TRUE)
  )
  expect_equal(
    res,
    list(graph = "g", n = 5, weights = NULL, type = "in", directed = TRUE)
  )
})

test_that("a kept name passed past `...` takes its slot by name, as before", {
  # Old signature f(dimvector, p, dim, permutation): `dim =` bound `dim` by
  # name, so the positional 2 went to `permutation`, not to `dim` (B·1).
  rlang::local_options(lifecycle_verbosity = "warning")
  lifecycle::expect_deprecated(
    res <- migration_fixture_prefix("x", 0.5, 2, dim = 3)
  )
  expect_equal(
    res,
    list(dimvector = "x", p = 0.5, dim = 3, permutation = 2)
  )
})

test_that("a kept name passed past `...` beside a renamed one", {
  # Old signature f(graph, attr, names, c): `names =` took its slot by name,
  # so 1:3 went to `attr` (now `weights`) and 9 to `c`.
  rlang::local_options(lifecycle_verbosity = "warning")
  lifecycle::expect_deprecated(
    res <- migration_fixture_shadow("g", 1:3, names = FALSE, 9)
  )
  expect_equal(res$weights, 1:3)
  expect_false(res$names)
  expect_equal(res$c, 9)
})

test_that("recovered values are evaluated lazily, once", {
  rlang::local_options(lifecycle_verbosity = "quiet")
  forced <- 0L
  res <- migration_fixture("g", 5, {
    forced <- forced + 1L
    1:3
  })
  expect_equal(res$weights, 1:3)
  expect_identical(forced, 1L)
})

test_that("a recovered value the function never uses is never evaluated", {
  # GWENA: `layout_as_bipartite(g) %>% norm_coords(l, xmin = , ...)` with `l`
  # undefined. Under the old signature the stray `l` landed in the unused
  # `zmin` of a two-column layout and was never evaluated.
  rlang::local_options(lifecycle_verbosity = "quiet")
  layout <- layout_in_circle(make_ring(4))
  expect_equal(
    norm_coords(
      layout,
      stop("never evaluated"),
      xmin = -1,
      xmax = 1,
      ymin = -1,
      ymax = 1
    ),
    norm_coords(layout, xmin = -1, xmax = 1, ymin = -1, ymax = 1)
  )
})

test_that("several empty slots each consume a position", {
  rlang::local_options(lifecycle_verbosity = "warning")
  lifecycle::expect_deprecated(
    res <- migration_fixture("g", 5, , , TRUE)
  )
  expect_equal(res$directed, TRUE)
  expect_equal(res$weights, NULL)
  expect_equal(res$type, "out")
})

test_that("a `...` of nothing but empty slots does not engage recovery", {
  rlang::local_options(lifecycle_verbosity = "warning")
  expect_no_warning(res <- migration_fixture("g", 5, , ))
  expect_equal(
    res,
    list(graph = "g", n = 5, weights = NULL, type = "out", directed = FALSE)
  )
})

test_that("a named slot left empty is not an argument either", {
  rlang::local_options(lifecycle_verbosity = "warning")
  lifecycle::expect_deprecated(res <- migration_fixture("g", 5, kind = , 1:3))
  expect_equal(res$weights, 1:3)
  expect_equal(res$type, "out")
})

test_that("empty argument slot messages", {
  # The "Detected call" line is the readable form of the position bookkeeping:
  # a skipped slot leaves its own old argument out and shifts the rest along,
  # so these read as the old-signature calls they are equivalent to.
  rlang::local_options(lifecycle_verbosity = "warning")
  expect_snapshot(migration_fixture("g", 5, ))
  expect_snapshot_igraph(migration_fixture("g", 5, , "in", TRUE))
  expect_snapshot_igraph(migration_fixture("g", 5, , , TRUE))
  expect_snapshot_igraph(migration_fixture("g", 5, kind = , 1:3))
  # An empty named slot is filled by a later positional value, so that value is
  # shown as positional, not under the empty tag.
  expect_snapshot_igraph(migration_fixture("g", 5, weight = , 1:3))
  expect_snapshot_igraph(migration_fixture("g", 5, kind = , "in", weight = 1))
})

test_that("a slot past the last recoverable one is surplus, empty or not", {
  # The old signature f(graph, n, weight, kind, directed) had nothing left to
  # match a sixth argument against either, so the trailing comma is an error
  # here rather than the no-op it is while a recoverable slot is still free.
  expect_snapshot(migration_fixture("g", 5, 1, 2, 3, ), error = TRUE)
})

# ---- prefix-overlap fixture -------------------------------------------------

# migration_fixture_prefix(dimvector, p, ..., dim = NULL, permutation = NULL):
# `dim` is a strict prefix of the head arg `dimvector`, `p` is a strict prefix
# of the recoverable `permutation`. Previously the generator rejected such
# signatures outright; now it allows them and enumerates the forbidden
# prefixes (`d`, `di`), which error only when legacy arguments in `...`
# engage the recovery layer.

test_that("full tail names bind exactly despite the head prefix overlap", {
  expect_no_condition(
    res <- migration_fixture_prefix(c(2, 2), 0.5, dim = 2)
  )
  expect_equal(
    res,
    list(dimvector = c(2, 2), p = 0.5, dim = 2, permutation = NULL)
  )
})

test_that("legacy positional calls are recovered across the overlap", {
  rlang::local_options(lifecycle_verbosity = "warning")
  lifecycle::expect_deprecated(
    res <- migration_fixture_prefix(c(2, 2), 0.5, 2, "perm")
  )
  expect_equal(
    res,
    migration_fixture_prefix(c(2, 2), 0.5, dim = 2, permutation = "perm")
  )
})

test_that("abbreviations longer than the head arg are recovered", {
  rlang::local_options(lifecycle_verbosity = "warning")
  # `perm` is no prefix of the head `p`, so it reaches `...` and recovery.
  lifecycle::expect_deprecated(
    res <- migration_fixture_prefix(c(2, 2), 0.5, perm = "x")
  )
  expect_identical(res$permutation, "x")
})

test_that("forbidden prefixes error only when legacy arguments engage recovery", {
  ## The snapshot differs on R 4.2: `warnPartialMatchArgs` enabled earlier in
  ## this file leaks through its scoped restore there (see above), adding a
  ## partial-match warning to the recorded condition. Skip on older R.
  skip_if(getRversion() < "4.3")

  # `di =` steals the head slot `dimvector`, `c(2, 2)` shifts into `p`,
  # and `0.5` lands in `...`:
  # recovery would rescue this never-valid call behind a deprecation
  # warning, so the guard errors instead.
  expect_snapshot(
    migration_fixture_prefix(c(2, 2), 0.5, di = 2),
    error = TRUE
  )
  # A named legacy argument in `...` engages recovery just the same.
  expect_error(
    migration_fixture_prefix(c(2, 2), 0.5, d = 2, perm = "x"),
    "matches multiple formal arguments"
  )
})

test_that("forbidden prefixes with empty dots bind the head arg silently", {
  # Previously broken calls that now work in a well-defined, silent way
  # are accepted:
  # `d =` was an ambiguity error under the old signature and now binds
  # `dimvector` via ordinary base R partial matching.
  # Only the warning-rescued combination -- a forbidden prefix plus legacy
  # arguments in `...` -- stays an error.
  expect_no_condition(res <- migration_fixture_prefix(d = c(2, 2), p = 0.5))
  expect_equal(
    res,
    list(dimvector = c(2, 2), p = 0.5, dim = NULL, permutation = NULL)
  )
})

test_that("the guard ignores calls without hazardous tags", {
  # Unnamed / fully named calls never trip the guard, including do.call().
  expect_no_condition(
    res <- do.call(migration_fixture_prefix, list(c(2, 2), 0.5))
  )
  expect_null(res$dim)
  expect_no_condition(
    migration_fixture_prefix(dimvector = c(2, 2), p = 0.5, dim = 1)
  )
})

# ---- deprecation message snapshots -----------------------------------------

test_that("recovery deprecation messages", {
  # No assignment, so the snapshot also shows the recovered values the call
  # resolved to.
  rlang::local_options(lifecycle_verbosity = "warning")
  expect_snapshot_igraph(migration_fixture("g", 5, 1:3, "in", TRUE))
  expect_snapshot_igraph(migration_fixture("g", 5, 1:3))
  expect_snapshot_igraph(migration_fixture("g", 5, weight = 1:3))
  expect_snapshot_igraph(migration_fixture("g", 5, kind = "in"))
  expect_snapshot_igraph(migration_fixture("g", 5, kin = "in"))
  expect_snapshot_igraph(migration_fixture("g", 5, dir = TRUE))
  # `weig` prefixes both the old `weight` and the new `weights`, but they are
  # the same argument, so it recovers instead of being rejected.
  expect_snapshot_igraph(migration_fixture("g", 5, weig = 1))
  # mixed: a positional value and a named abbreviation in the same call
  expect_snapshot_igraph(migration_fixture("g", 5, 1:3, dir = TRUE))
  # named before positional: the positional value fills the first free slot
  expect_snapshot_igraph(migration_fixture("g", 5, "in", weight = 1:3))
  # several named and a positional one, shown in the old signature's order
  expect_snapshot_igraph(migration_fixture(
    "g",
    5,
    dir = TRUE,
    kind = "in",
    1:3
  ))
  # `directed` is bound by the host function, so only the legacy rest is shown
  expect_snapshot_igraph(migration_fixture(
    "g",
    5,
    1:3,
    kin = "in",
    directed = TRUE
  ))
  # tags survive being forwarded through another function's dots
  wrapper <- function(...) migration_fixture("g", 5, ...)
  expect_snapshot_igraph(wrapper(kin = "in"))
})

test_that("error message snapshots", {
  # These overflow into `.old_signature()`'s own `...`, which reports them
  # rather than letting base R's "unused argument" out.
  expect_snapshot(migration_fixture("g", 5, foo = 1), error = TRUE)
  expect_snapshot(migration_fixture("g", 5, 1:3, weights = 9), error = TRUE)
  expect_snapshot(migration_fixture("g", 5, 1, 2, 3, 4), error = TRUE)
})

# ---- generator-level tests (source checkout only) --------------------------

test_that("the generated block is in sync with the registry", {
  # tools/ is excluded from the built package (.Rbuildignore), so this only runs
  # from a source checkout (local dev + CI). The after-install action guards
  # drift in CI.
  gen_env <- migration_generator_env()
  registry <- gen_env$migration_registry_files(
    test_path("..", "..")
  )
  migrations <- gen_env$load_migrations(registry)
  by_fn <- stats::setNames(
    migrations,
    vapply(migrations, function(e) e$fn, character(1))
  )

  fixture <- test_path("..", "..", "R", "migration-fixture.R")
  lines <- readLines(fixture, warn = FALSE)
  spliced <- gen_env$splice_blocks(lines, by_fn)
  expect_identical(spliced$lines, lines)
})

test_that("ambiguous_tags() only flags prefixes with distinct targets", {
  gen_env <- migration_generator_env()

  # The old name is a prefix of the new one, so `alg` matches both -- but both
  # resolve to `algorithm`, and the call is recoverable.
  norm <- gen_env$normalise_migration(
    "prefix_rename",
    list(
      old = function(graph, algo = algorithm) {},
      new = function(graph, ..., algorithm = "prpack") {},
      when = "3.0.0"
    )
  )
  expect_identical(gen_env$ambiguous_tags(norm), character(0))

  # Two recoverable names with distinct targets: the shared prefix stays
  # ambiguous.
  norm <- gen_env$normalise_migration(
    "distinct_targets",
    list(
      old = function(graph, damping, directed) {},
      new = function(graph, ..., damping = 0.85, directed = TRUE) {},
      when = "3.0.0"
    )
  )
  expect_identical(gen_env$ambiguous_tags(norm), "d")
})

test_that("ambiguous_tags() ignores tail names that exist only in the new API", {
  gen_env <- migration_generator_env()

  # `vertex_ids` is new: no old call could use it, and `...` never recovers
  # it, so `vert` still means `vertices` as it did before the migration.
  norm <- gen_env$normalise_migration(
    "new_only_tail",
    list(
      old = function(d, directed, vertices) {},
      new = function(
        d,
        directed = TRUE,
        ...,
        vertices = NULL,
        vertex_ids = FALSE
      ) {},
      when = "3.0.0"
    )
  )
  expect_identical(gen_env$ambiguous_tags(norm), character(0))

  # Old names keep their ambiguity: `d` prefixes `damping` and `directed`,
  # while the new-only `dense` adds no `de`/`den` tags.
  norm <- gen_env$normalise_migration(
    "renamed_tail",
    list(
      old = function(graph, damping, directed) {},
      new = function(
        graph,
        ...,
        damping = 0.85,
        directed = TRUE,
        dense = FALSE
      ) {},
      when = "3.0.0"
    )
  )
  expect_identical(gen_env$ambiguous_tags(norm), "d")
})

test_that("normalise_migration() handles head/recoverable prefix overlaps", {
  # Head args are matched by base R (with partial matching) before `...`.
  # Exact matching protects full names, so prefix overlaps are allowed; the
  # generator enumerates the forbidden prefixes (strict prefixes of a head
  # arg that also prefix a recoverable name) for the runtime guard, which
  # rejects them only when legacy arguments in `...` engage recovery.
  gen_env <- migration_generator_env()

  # Head arg `type` is a prefix of the recoverable `typeof`: allowed. The
  # strict prefixes of `type` all prefix `typeof` too, so they are forbidden
  # in combination with legacy arguments in `...`.
  norm <- gen_env$normalise_migration(
    "head_prefix",
    list(
      old = function(graph, type, typeof) {},
      new = function(graph, type = "x", ..., typeof = NULL) {},
      when = "3.0.0"
    )
  )
  expect_identical(norm$forbidden_tags, c("t", "ty", "typ"))

  # Recoverable `type` is a prefix of the head arg `typeof`: allowed. A
  # supplied `type =` binds the post-`...` formal exactly; only the shorter
  # tags (which were ambiguous before) are enumerated.
  norm <- gen_env$normalise_migration(
    "recover_prefix",
    list(
      old = function(graph, typeof, type) {},
      new = function(graph, typeof = "x", ..., type = NULL) {},
      when = "3.0.0"
    )
  )
  expect_identical(norm$forbidden_tags, c("t", "ty", "typ"))

  # Sharing a leading letter (`graph` vs `groups`) enumerates the shared
  # prefixes too -- `f(g = )` binding `graph` is fine on its own, but not
  # when the recovery layer would rescue the rest of the call.
  norm <- gen_env$normalise_migration(
    "ok_shared_letter",
    list(
      old = function(graph, groups) {},
      new = function(graph, ..., groups = NULL) {},
      when = "3.0.0"
    )
  )
  expect_identical(norm$forbidden_tags, c("g", "gr"))

  # A tag that abbreviates two head args stays out of the forbidden list:
  # base R errors on it by itself before the body ever runs.
  norm <- gen_env$normalise_migration(
    "two_heads",
    list(
      old = function(g1, g2, graph.attr.comb) {},
      new = function(g1, g2, ..., graph.attr.comb = NULL) {},
      when = "3.0.0"
    )
  )
  expect_identical(norm$forbidden_tags, character(0))

  # No overlap at all: no tags, no guard.
  norm <- gen_env$normalise_migration(
    "no_overlap",
    list(
      old = function(graph, n, weights) {},
      new = function(graph, n, ..., weights = NULL) {},
      when = "3.0.0"
    )
  )
  expect_identical(norm$forbidden_tags, character(0))

  # A renamed-away old name that is a prefix of a head arg stays fatal: the
  # old name is no longer a formal, so a valid legacy `f(weight = )` would
  # silently bind the head arg -- no runtime guard can restore it.
  expect_error(
    gen_env$normalise_migration(
      "renamed_prefix",
      list(
        old = function(graph, weightx, weight = weights) {},
        new = function(graph, weightx = 1, ..., weights = NULL) {},
        when = "3.0.0"
      )
    ),
    "renamed-away"
  )
})

test_that("the BEGIN marker may carry a trailing note", {
  gen_env <- migration_generator_env()

  marker <- "  # BEGIN GENERATED ARG_HANDLE: foo, do not edit, see x"
  m <- regmatches(marker, regexec(gen_env$begin_re, marker))[[1]]
  expect_identical(m[[3]], "foo")
})

test_that("an argument passed at its own default still counts as supplied", {
  # The block asks `missing()` rather than comparing against the default, so
  # `weights = NULL` is a conflict with a positional recovering into `weights`
  # even though NULL is what `weights` defaults to.
  expect_error(
    migration_fixture("g", 5, weights = NULL, 1:3),
    "supplied more than once"
  )
  expect_snapshot(
    migration_fixture("g", 5, weights = NULL, 1:3),
    error = TRUE
  )
})

# ---- shadowing and renamed-away names (migration_fixture_shadow) ------------

# migration_fixture_shadow(graph, ..., weights, names, c, attr): `names` and `c`
# are argument names that the generated block would otherwise call as functions,
# and `attr` was renamed to `weights` while a deprecated `attr` formal stayed.

test_that("formals shadowing the block's own calls do not break it", {
  # `names` and `c` are missing here, which is the dangerous case: R forces a
  # missing formal while looking for a function of that name, so an unqualified
  # `names(substitute(...()))` in the block would die with "argument \"names\"
  # is missing" rather than recover anything.
  rlang::local_options(lifecycle_verbosity = "warning")
  lifecycle::expect_deprecated(res <- migration_fixture_shadow("g", 1:3))
  expect_equal(res$weights, 1:3)
  expect_true(res$names)
  expect_null(res$c)
})

test_that("shadowing formals survive the error paths too", {
  # Same hazard, reached before anything is recovered.
  expect_error(
    migration_fixture_shadow("g", foo = 1),
    "Unexpected argument"
  )
  expect_error(
    migration_fixture_shadow("g", 1, 2, 3, 4),
    "Too many arguments"
  )
})

test_that("a shadowing formal can still be recovered", {
  rlang::local_options(lifecycle_verbosity = "warning")
  # `names = FALSE` is an exact match for the formal past `...`, so it binds
  # there and nothing is recovered. The abbreviation reaches `...` instead, and
  # partial-matches the old `names` -- while `names` is *also* the function the
  # block calls to read its own dot tags.
  expect_no_warning(res <- migration_fixture_shadow("g", names = FALSE))
  expect_false(res$names)
  lifecycle::expect_deprecated(
    res <- migration_fixture_shadow("g", nam = FALSE)
  )
  expect_false(res$names)
  # `c` has no abbreviation of its own, so it is reachable only by position.
  lifecycle::expect_deprecated(res <- migration_fixture_shadow("g", 1, 2, 3))
  expect_equal(res$c, 3)
  expect_equal(res$weights, 1)
})

test_that("a name renamed away binds the formal that kept it", {
  # `attr =` is an exact match for the retained (deprecated) formal, so it never
  # reaches `...` and nothing is recovered; only the abbreviations are ambiguous.
  expect_no_condition(res <- migration_fixture_shadow("g", attr = "w"))
  expect_equal(res$attr, "w")
  expect_null(res$weights)
})

test_that("abbreviations of a renamed-away name are rejected", {
  # `at` could be the old `attr` (now `weights`) or the formal still called
  # `attr`. Base R sees only the old names in `.old_signature()` and would
  # resolve it to `weights`, so the block rejects it before that happens.
  expect_error(
    migration_fixture_shadow("g", at = "w"),
    "matches multiple arguments"
  )
})

test_that("shadow fixture messages", {
  rlang::local_options(lifecycle_verbosity = "warning")
  expect_snapshot_igraph(migration_fixture_shadow("g", 1:3))
  expect_snapshot_igraph(migration_fixture_shadow("g", nam = FALSE))
  expect_snapshot_igraph(migration_fixture_shadow("g", 1, 2, 3))
  expect_snapshot(migration_fixture_shadow("g", at = "w"), error = TRUE)
  expect_snapshot(migration_fixture_shadow("g", foo = 1), error = TRUE)
  expect_snapshot(migration_fixture_shadow("g", 1, 2, 3, 4), error = TRUE)
  expect_snapshot(
    migration_fixture_shadow("g", 1:3, weights = 9),
    error = TRUE
  )
})


test_that("unasserted lifecycle deprecations are errors in tests when opted in", {
  # With IGRAPH_LIFECYCLE_ERRORS=true, setup-lifecycle.R bumps the per-test
  # lifecycle_verbosity that testthat forces to "warning" up to "error", so a
  # deprecation no expectation asserts -- even from an *indirect* call that
  # deprecate_soft() would keep silent for users -- fails its test outright.
  # This is the baseline that keeps internal callers of migrated signatures
  # honest; one job in the full rcc matrix runs the suite in this mode.
  indirect <- function() {
    migration_fixture(make_ring(3), 1, type = "out", 2)
  }

  if (Sys.getenv("IGRAPH_LIFECYCLE_ERRORS") == "true") {
    expect_identical(getOption("lifecycle_verbosity"), "error")
    expect_error(indirect(), "positional, abbreviated or renamed")
  } else {
    # Vanilla testthat edition 3: deprecations signal as plain warnings.
    expect_identical(getOption("lifecycle_verbosity"), "warning")
    expect_warning(indirect(), "positional, abbreviated or renamed")
  }

  # Asserted deprecations work in both modes: expect_deprecated() pins the
  # verbosity back to "warning" internally.
  lifecycle::expect_deprecated(indirect())
})

# ---- head renames -------------------------------------------------------------
#
# `migration_fixture_rename()`: old f(graph, from, to, kind, directed), new
# f(graph, vertices, to, ..., type, directed) with `from` kept behind as a
# deprecated formal. A call naming `from` was written against the old
# signature and is matched again, whole, against it.

test_that("an old head name binds its new name", {
  lifecycle::expect_deprecated(res <- migration_fixture_rename("g", from = 1))
  expect_equal(res$vertices, 1)
  expect_null(res$to)
})

test_that("an old head name followed by a positional value keeps the old order", {
  # Under the new signature base R hands `2` to `vertices`; the old one gave it
  # to `to`.
  lifecycle::expect_deprecated(
    res <- migration_fixture_rename("g", from = 1, 2)
  )
  expect_equal(
    res,
    list(graph = "g", vertices = 1, to = 2, type = "out", directed = FALSE)
  )
})

test_that("positional old tail arguments are recovered on the same path", {
  rlang::local_options(lifecycle_verbosity = "warning")
  expect_snapshot_igraph(
    res <- migration_fixture_rename("g", from = 1, 2, "in", TRUE)
  )
  expect_equal(
    res,
    list(graph = "g", vertices = 1, to = 2, type = "in", directed = TRUE)
  )
})

test_that("new names past `...` keep their binding next to an old head name", {
  lifecycle::expect_deprecated(
    res <- migration_fixture_rename("g", from = 1, 2, directed = TRUE)
  )
  expect_equal(res$to, 2)
  expect_true(res$directed)
})

test_that("an old head name is matched through a wrapper's `...`", {
  wrapper <- function(...) migration_fixture_rename(...)
  lifecycle::expect_deprecated(res <- wrapper("g", from = 1, 2))
  expect_equal(res$vertices, 1)
  expect_equal(res$to, 2)
})

test_that("each argument of a re-matched call is evaluated once", {
  count <- 0
  bump <- function(x) {
    count <<- count + 1
    x
  }
  lifecycle::expect_deprecated(
    migration_fixture_rename(bump("g"), from = bump(1), bump(2))
  )
  expect_equal(count, 3)
})

test_that("a call without an old head name takes the `...` path", {
  rlang::local_options(lifecycle_verbosity = "warning")
  expect_no_warning(res <- migration_fixture_rename("g", 1, 2, type = "in"))
  expect_equal(res$vertices, 1)
  lifecycle::expect_deprecated(res <- migration_fixture_rename("g", 1, 2, "in"))
  expect_equal(res$type, "in")
})

test_that("a re-matched call reports what the old signature cannot take", {
  rlang::local_options(lifecycle_verbosity = "quiet")
  expect_snapshot(error = TRUE, {
    migration_fixture_rename("g", from = 1, vertices = 2)
    migration_fixture_rename("g", from = 1, 2, "in", type = "out")
    migration_fixture_rename("g", from = 1, 2, "in", TRUE, 99)
    migration_fixture_rename("g", from = 1, bogus = 3)
  })
})

test_that("a rename-only migration without `...` keeps the old order", {
  # The set_vertex_attr(g, "x", index = i, v) shape.
  lifecycle::expect_deprecated(
    res <- migration_fixture_rename_nodots("g", "x", index = 1:3, 4:6)
  )
  expect_equal(res, list(graph = "g", name = "x", vertices = 1:3, value = 4:6))

  rlang::local_options(lifecycle_verbosity = "warning")
  expect_no_warning(res <- migration_fixture_rename_nodots("g", "x", 1:3, 4:6))
  expect_equal(res$vertices, 1:3)
})

test_that("a replacement function keeps the old order too", {
  x <- list()
  lifecycle::expect_deprecated(
    migration_fixture_rename(x, "a", index = 2) <- 9
  )
  expect_equal(x$a, list(vertices = 2, value = 9))
})

test_that("a replacement function called from compiled code finds its target", {
  # Compiled code does not bind the `*tmp*` named in the call of a complex
  # assignment, so the old signature is matched without evaluating it.
  set_a <- compiler::cmpfun(function(x) {
    migration_fixture_rename(x, "a", index = 2) <- 9
    x
  })
  lifecycle::expect_deprecated(x <- set_a(list()))
  expect_equal(x$a, list(vertices = 2, value = 9))
})

test_that("a replacement function called directly evaluates its target once", {
  n <- 0
  make <- function() {
    n <<- n + 1
    list()
  }
  lifecycle::expect_deprecated(
    x <- `migration_fixture_rename<-`(make(), "a", index = 2, value = 9)
  )
  expect_equal(n, 1)
  expect_equal(x$a, list(vertices = 2, value = 9))
})

test_that("a function that passes `...` on keeps it next to an old head name", {
  lifecycle::expect_deprecated(
    res <- migration_fixture_passthrough(1, from = 2, 3, extra = 4)
  )
  expect_equal(res, list(x = 1, vertices = 2, to = 3, dots = list(extra = 4)))

  # Without an old head name, `...` is left alone entirely.
  rlang::local_options(lifecycle_verbosity = "warning")
  expect_no_warning(res <- migration_fixture_passthrough(1, 2, 3, 4, extra = 5))
  expect_equal(res$dots, list(4, extra = 5))
})

test_that("a passed-on `...` that would shift is reported", {
  rlang::local_options(lifecycle_verbosity = "quiet")
  # The old signature gives `4` to `...`; base R has already bound it to `to`.
  expect_snapshot(
    migration_fixture_passthrough(1, from = 2, 3, 4),
    error = TRUE
  )
})

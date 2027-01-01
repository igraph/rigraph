test_that("print.id in snapshot", {
  local_igraph_options(print.id = FALSE)
  expect_false(igraph_opt("print.id"))

  expect_snapshot({
    igraph_opt("print.id")
  })
})

# This test fails in RStudio IDE when clicking "Run Tests" in the file pane
test_that("print.id in snapshot (2)", {
  local_igraph_options(print.id = FALSE)
  expect_false(igraph_opt("print.id"))

  expect_snapshot({
    igraph_opt("print.id")
  })
})

test_that("igraph_options works", {
  old <- igraph_options(verbose = TRUE)
  on.exit(igraph_options(old))
  expect_true(igraph_opt("verbose"))

  igraph_options(verbose = FALSE)
  expect_false(igraph_opt("verbose"))
})

test_that("we can restore old options", {
  old_1 <- igraph_opt("sparsematrices")
  old_2 <- igraph_opt("annotate.plot")

  old <- igraph_options(
    sparsematrices = FALSE,
    annotate.plot = TRUE
  )

  expect_false(igraph_opt("sparsematrices"))
  expect_true(igraph_opt("annotate.plot"))

  igraph_options(old)

  expect_equal(igraph_opt("sparsematrices"), old_1)
  expect_equal(igraph_opt("annotate.plot"), old_2)
})

test_that("with_igraph_opt works", {
  on.exit(try(igraph_options(old)), add = TRUE)
  old <- igraph_options(sparsematrices = TRUE)

  res <- with_igraph_opt(
    list(sparsematrices = FALSE),
    make_ring(3)[]
  )

  expect_true(igraph_opt("sparsematrices"))
  expect_true(inherits(res, "matrix"))
})

test_that("setting `return.vs.es` to FALSE is deprecated, but still works", {
  g <- make_ring(3)

  lifecycle::expect_deprecated(local_igraph_options(return.vs.es = FALSE))
  expect_false(igraph_opt("return.vs.es"))
  expect_false(inherits(neighbors(g, 1), "igraph.vs"))

  lifecycle::expect_deprecated(
    res <- with_igraph_opt(list(return.vs.es = FALSE), neighbors(g, 1))
  )
  expect_false(inherits(res, "igraph.vs"))
})

test_that("with_igraph_opt() raises the deprecation itself when it is an error", {
  rlang::local_options(lifecycle_verbosity = "error")
  g <- make_ring(3)

  expect_error(
    with_igraph_opt(list(return.vs.es = FALSE), neighbors(g, 1)),
    class = "defunctError"
  )
  expect_true(igraph_opt("return.vs.es"))
})

test_that("setting `return.vs.es` to TRUE, or reading it, is not deprecated", {
  rlang::local_options(lifecycle_verbosity = "error")

  expect_no_condition(local_igraph_options(return.vs.es = TRUE))
  expect_true(igraph_opt("return.vs.es"))
  expect_no_condition(igraph_options("return.vs.es"))
})

# ---- ellipsis migration: argument coverage ----------------------------

test_that("igraph_opt() falls back to `default` for unset options", {
  # An unset option falls back to the given default.
  expect_identical(igraph_opt("no.such.option", default = 42), 42)

  # A set option wins over the default.
  local_igraph_options(annotate.plot = TRUE)
  expect_true(igraph_opt("annotate.plot", default = FALSE))
})

test_that("igraph_opt() recovers a positional `default` with a deprecation", {
  rlang::local_options(lifecycle_verbosity = "warning")

  lifecycle::expect_deprecated(
    res <- igraph_opt("no.such.option", 42)
  )
  expect_identical(res, igraph_opt("no.such.option", default = 42))
})

test_that("igraph_options() with a name returns the current value", {
  local_igraph_options(print.id = FALSE, verbose = TRUE)
  expect_identical(igraph_options("print.id"), list(print.id = FALSE))
  expect_identical(
    igraph_options(c("print.id", "verbose")),
    list(print.id = FALSE, verbose = TRUE)
  )
})

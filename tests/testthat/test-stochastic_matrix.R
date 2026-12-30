test_that("stochastic_matrix works", {
  g <- make_star(5, mode = "undirected")
  adj_mat <- as_adjacency_matrix(g)
  stoch_mat_manual <- adj_mat / degree(g)
  stoch_mat_calc <- stochastic_matrix(g)
  expect_equal(
    as_unnamed_dense_matrix(stoch_mat_manual),
    as_unnamed_dense_matrix(stoch_mat_calc)
  )

  stoch_mat_calc_col <- stochastic_matrix(g, column_wise = TRUE)
  expect_equal(
    t(as_unnamed_dense_matrix(stoch_mat_manual)),
    as_unnamed_dense_matrix(stoch_mat_calc_col)
  )
})

test_that("stochastic_matrix() handles `weights`", {
  unweighted <- make_star(4, mode = "undirected")
  weighted <- unweighted
  E(weighted)$weight <- 1:3
  center <- function(...) {
    as_unnamed_dense_matrix(stochastic_matrix(...))[1, ]
  }

  for (sparse in c(FALSE, TRUE)) {
    expect_equal(center(weighted, sparse = sparse), c(0, 1, 2, 3) / 6)
    expect_equal(
      center(weighted, weights = NA, sparse = sparse),
      c(0, 1, 1, 1) / 3
    )
    # An explicit vector overrides the attribute.
    expect_equal(
      center(weighted, weights = c(2, 1, 1), sparse = sparse),
      c(0, 2, 1, 1) / 4
    )
  }
})

# ---- ellipsis migration: argument coverage ----------------------------------
# `column.wise` is covered by name above; here we add the `sparse` tail argument
# and the legacy positional recovery path.

test_that("stochastic_matrix() returns a sparse matrix when `sparse = TRUE`", {
  g <- make_star(5, mode = "undirected")
  W <- stochastic_matrix(g, sparse = TRUE)
  expect_s4_class(W, "Matrix")
  # The sparse and dense forms describe the same stochastic matrix.
  expect_equal(
    as_unnamed_dense_matrix(W),
    as_unnamed_dense_matrix(stochastic_matrix(g, sparse = FALSE))
  )
})

test_that("stochastic_matrix() recovers a legacy positional `column.wise`", {
  g <- make_star(5, mode = "undirected")
  lifecycle::expect_deprecated(
    W <- stochastic_matrix(g, TRUE)
  )
  expect_identical(W, stochastic_matrix(g, column_wise = TRUE))
})

test_that("stochastic_matrix(column.wise = ) is renamed to `column_wise`", {
  g <- make_ring(5)
  expect_legacy_arg(
    stochastic_matrix,
    list(g),
    "column.wise",
    "column_wise",
    TRUE
  )
})

test_that("stochastic_matrix() rejects a non-scalar column_wise", {
  expect_snapshot(
    stochastic_matrix(make_ring(3), column_wise = c(TRUE, FALSE)),
    error = TRUE
  )
})

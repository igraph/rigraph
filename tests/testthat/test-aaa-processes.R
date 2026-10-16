# FIXME: ASAN tests for this file are crashing on CRAN, can we replicate?
skip_on_cran()

# 303. sir_impl

test_that("sir_impl basic", {
  igraph_local_seed(20250909)
  g <- path_graph_impl(
    n = 3
  )

  expect_snapshot(sir_impl(
    graph = g,
    beta = 0.1,
    gamma = 0.1
  ))
  expect_snapshot(sir_impl(
    graph = g,
    beta = 0.1,
    gamma = 0.1,
    no_sim = 2
  ))

  # Structured tests
  result <- sir_impl(
    graph = g,
    beta = 0.1,
    gamma = 0.1
  )
  expect_s3_class(result, "sir")
})

test_that("sir_impl errors", {
  igraph_local_seed(20250909)
  expect_snapshot_igraph_error(sir_impl(
    graph = NULL,
    beta = 0.1,
    gamma = 0.1
  ))
})

# upstream igraph@65bdaea: the microscopic update functions are removed,
# and no R code calls them.

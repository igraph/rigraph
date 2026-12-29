test_that("cocitation works", {
  g <- make_full_graph(10, directed = TRUE)
  cocite_mat <- matrix(8, 10, 10) - diag(8, 10)
  expect_equal(cocitation(g), cocite_mat)
})

test_that("bibcoupling works", {
  g <- make_full_graph(10, directed = TRUE)
  bib_mat <- matrix(8, 10, 10) - diag(8, 10)
  expect_equal(bibcoupling(g), bib_mat)
})

test_that("cocitation(v = ) and bibcoupling(v = ) are deprecated but still work", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_tree(10, mode = "out")

  lifecycle::expect_deprecated(res_cocit <- cocitation(g, v = 2:4))
  expect_identical(res_cocit, cocitation(g, vertices = 2:4))

  lifecycle::expect_deprecated(res_bib <- bibcoupling(g, v = 1:3))
  expect_identical(res_bib, bibcoupling(g, vertices = 1:3))
})

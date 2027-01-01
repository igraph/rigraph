test_that("centr_degree works", {
  g <- make_star(5, mode = "undirected")
  g_centr <- centr_degree(g, normalized = FALSE)
  g_centr_tmax <- centr_degree_tmax(g, loops = FALSE)
  expect_equal(g_centr$centralization, g_centr_tmax)
})

test_that("centr_betw works", {
  g <- make_star(5, mode = "undirected")
  g_centr <- centr_betw(g, normalized = FALSE)
  g_centr_tmax <- centr_betw_tmax(g)
  expect_equal(g_centr$centralization, g_centr_tmax)
})

test_that("centr_clo works", {
  g <- make_star(5, mode = "undirected")
  g_centr <- centr_clo(g, normalized = FALSE)
  g_centr_tmax <- centr_clo_tmax(g)
  expect_equal(g_centr$centralization, g_centr_tmax)
})


test_that("centr_eigen works", {
  # centr_eigen() runs the ARPACK eigensolver, which draws from the RNG to seed
  # its starting vector; pin the seed so the global RNG state isn't disturbed.
  igraph_local_seed(42)
  g <- make_star(2, mode = "undirected")
  g_centr <- centr_eigen(g, normalized = FALSE)
  g_centr_tmax <- centr_eigen_tmax(g)
  expect_equal(g_centr$centralization, g_centr_tmax)
})

test_that("centr_eigen() and centr_eigen_tmax() reject `scale`", {
  g <- make_star(5, mode = "undirected")
  expect_error(centr_eigen(g, scale = TRUE), class = "defunctError")
  expect_error(centr_eigen_tmax(g, scale = TRUE), class = "defunctError")
  # Positionally, under the pre-3.0.0 signature, too.
  withr::local_options(lifecycle_verbosity = "quiet")
  expect_error(centr_eigen(g, FALSE, TRUE), class = "defunctError")
  expect_error(centr_eigen_tmax(g, 5, FALSE, TRUE), class = "defunctError")
})

test_that("centralization.evcent() works without passing on `scale`", {
  igraph_local_seed(42)
  g <- make_star(5, mode = "undirected")
  withr::local_options(lifecycle_verbosity = "quiet")
  expect_equal(
    centralization.evcent(g)$centralization,
    centr_eigen(g)$centralization
  )
})

test_that("centralization.evcent() warns that `scale` is ignored", {
  g <- make_star(5, mode = "undirected")
  rlang::local_options(lifecycle_verbosity = "warning")
  for (scale in c(FALSE, TRUE)) {
    warnings <- capture_warnings(res <- centralization.evcent(g, scale = scale))
    expect_match(warnings, "`scale` argument", all = FALSE)
    expect_equal(res, suppressWarnings(centralization.evcent(g)))
  }
})

# ---- ellipsis migration: argument coverage ----------------------------

test_that("centr_degree() covers migrated tail args and positional recovery", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_star(5, mode = "in")

  res <- centr_degree(g, mode = "in", loops = FALSE, normalized = FALSE)
  # Only the centre receives edges, so the centralization is (n - 1)^2.
  expect_equal(res$res, c(4, 0, 0, 0, 0))
  expect_equal(res$centralization, 16)
  expect_equal(res$theoretical_max, 16)

  lifecycle::expect_deprecated(
    res_legacy <- centr_degree(g, "in")
  )
  expect_identical(res_legacy, centr_degree(g, mode = "in"))
})

test_that("centr_betw() covers migrated tail args and positional recovery", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_star(5, mode = "undirected")

  res <- centr_betw(g, directed = FALSE, normalized = FALSE)
  # The centre lies on the geodesics of all 6 leaf pairs.
  expect_equal(res$res, c(6, 0, 0, 0, 0))
  expect_equal(res$centralization, 24)
  expect_equal(res$theoretical_max, 24)

  lifecycle::expect_deprecated(
    res_legacy <- centr_betw(g, FALSE)
  )
  expect_identical(res_legacy, centr_betw(g, directed = FALSE))
})

test_that("centr_betw_tmax() covers migrated tail args and positional recovery", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_star(5, mode = "undirected")

  # The graph form and the vertex-count form must agree.
  expect_equal(centr_betw_tmax(g, directed = FALSE), 24)
  expect_equal(centr_betw_tmax(n = 5, directed = FALSE), 24)
  # And they match what centr_betw() reports.
  expect_equal(
    centr_betw(g, directed = FALSE, normalized = FALSE)$theoretical_max,
    centr_betw_tmax(g, directed = FALSE)
  )

  lifecycle::expect_deprecated(
    res_legacy <- centr_betw_tmax(g, 0, FALSE)
  )
  expect_identical(res_legacy, centr_betw_tmax(g, directed = FALSE))
})

test_that("centr_clo() covers migrated tail args and positional recovery", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_ring(5, directed = TRUE)

  res <- centr_clo(g, mode = "in", normalized = FALSE)
  # On a directed ring every vertex has the same in-closeness 4 / 10.
  expect_equal(res$res, rep(0.4, 5))
  expect_equal(res$centralization, 0)
  expect_equal(res$theoretical_max, 3.2)
  # Ignoring edge directions shortens the paths to 4 / 6.
  expect_equal(
    centr_clo(g, mode = "all", normalized = FALSE)$res,
    rep(2 / 3, 5)
  )

  lifecycle::expect_deprecated(
    res_legacy <- centr_clo(g, "in")
  )
  expect_identical(res_legacy, centr_clo(g, mode = "in"))
})

test_that("centr_clo_tmax() covers migrated tail args and positional recovery", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_ring(5, directed = TRUE)

  # The graph form and the vertex-count form must agree.
  expect_equal(centr_clo_tmax(g, mode = "in"), 3.2)
  expect_equal(centr_clo_tmax(n = 5, mode = "in"), 3.2)
  # And they match what centr_clo() reports.
  expect_equal(
    centr_clo(g, mode = "in", normalized = FALSE)$theoretical_max,
    centr_clo_tmax(g, mode = "in")
  )

  lifecycle::expect_deprecated(
    res_legacy <- centr_clo_tmax(g, 0, "in")
  )
  expect_identical(res_legacy, centr_clo_tmax(g, mode = "in"))
})

test_that("centralize() covers migrated tail args and positional recovery", {
  rlang::local_options(lifecycle_verbosity = "warning")
  scores <- degree(make_star(5, mode = "undirected"))

  # The star's degree sequence gives sum(max - x) = 12.
  expect_equal(centralize(scores, theoretical_max = 12, normalized = TRUE), 1)
  expect_equal(centralize(scores, normalized = FALSE), 12)

  lifecycle::expect_deprecated(
    res_legacy <- centralize(scores, 12)
  )
  expect_identical(res_legacy, centralize(scores, theoretical_max = 12))
})

# ---- nodes -> n rename ------------------------------------------------

test_that("centr_*_tmax(nodes = ) is deprecated but still works", {
  lifecycle::expect_deprecated(
    res_betw <- centr_betw_tmax(nodes = 5, directed = FALSE)
  )
  expect_identical(res_betw, centr_betw_tmax(n = 5, directed = FALSE))

  lifecycle::expect_deprecated(
    res_degree <- centr_degree_tmax(nodes = 5, mode = "all", loops = TRUE)
  )
  expect_identical(
    res_degree,
    centr_degree_tmax(n = 5, mode = "all", loops = TRUE)
  )

  lifecycle::expect_deprecated(
    res_clo <- centr_clo_tmax(nodes = 5, mode = "all")
  )
  expect_identical(res_clo, centr_clo_tmax(n = 5, mode = "all"))

  lifecycle::expect_deprecated(
    res_eigen <- centr_eigen_tmax(nodes = 5, mode = "all")
  )
  expect_identical(res_eigen, centr_eigen_tmax(n = 5, mode = "all"))
})

test_that("centralize(theoretical.max = ) is renamed to `theoretical_max`", {
  expect_legacy_arg(
    centralize,
    list(c(1, 2, 3)),
    "theoretical.max",
    "theoretical_max",
    10
  )
})

test_that("centr_eigen() and centr_eigen_tmax() take `mode` (#3146)", {
  igraph_local_seed(42)
  g <- make_graph(c(1, 2, 2, 3, 3, 1, 3, 4, 4, 1), directed = TRUE)

  lifecycle::expect_deprecated(old <- centr_eigen(g, directed = TRUE))
  expect_equal(old$centralization, centr_eigen(g, mode = "out")$centralization)
  lifecycle::expect_deprecated(def <- centr_eigen(g))
  expect_equal(def$centralization, centr_eigen(g, mode = "all")$centralization)

  lifecycle::expect_deprecated(
    old_tmax <- centr_eigen_tmax(n = 5, directed = TRUE)
  )
  expect_identical(old_tmax, centr_eigen_tmax(n = 5, mode = "out"))
  expect_identical(
    centr_eigen_tmax(n = 5),
    centr_eigen_tmax(n = 5, mode = "all")
  )
})

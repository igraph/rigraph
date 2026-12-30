# Helper functions used here live in helper-test-functions.R.

test_that("Graphlets work for some simple graphs", {
  full <- make_full_graph(5)
  E(full)$weight <- 1
  full_glet <- graphlet_basis(full)

  expect_named(full_glet, c("cliques", "thresholds"))
  expect_length(full_glet$cliques, 1)
  expect_equal(sort(full_glet$cliques[[1]]), V(full)[seq_len(vcount(full))])
  expect_equal(full_glet$thresholds, 1)

  E(full)[1 %--% 2]$weight <- 2
  full_glet2 <- sortgl(graphlet_basis(full))

  expect_equal(
    full_glet2,
    list(
      cliques = lapply(
        list(1:2, 1:5),
        unsafe_create_vs,
        graph = full,
        verts = V(full)
      ),
      thresholds = c(2, 1)
    )
  )
})

test_that("Graphlets filtering works", {
  df <- data.frame(
    from = c("A", "A", "B", "B", "B", "C", "C", "D"),
    to = c("B", "C", "C", "D", "E", "D", "E", "E"),
    weight = c(8, 8, 8, 5, 5, 5, 5, 5)
  )

  g <- graph_from_data_frame(
    df,
    directed = FALSE,
    vertices = data.frame(LETTERS[1:5])
  )
  glet <- sortgl(graphlet_basis(g))

  expect_equal(unvs(glet$cliques), list(1:3, 2:5))
  expect_equal(glet$thresholds, c(8, 5))
})

test_that("Graphlets work for a bigger graph", {
  igraph_local_seed(42)
  g <- make_graph("zachary")
  E(g)$weight <- sample(1:5, ecount(g), replace = TRUE)

  gl <- graphlet_basis(g)
  gl2 <- graphlets.old(g)

  glo <- sort(sapply(unvs(gl$cliques), paste, collapse = "-"))
  gl2o <- sort(sapply(gl2, paste, collapse = "-"))

  expect_equal(glo, gl2o)
})

test_that("Graphlet projection works", {
  D1 <- matrix(0, 5, 5)
  D2 <- matrix(0, 5, 5)
  D3 <- matrix(0, 5, 5)
  D1[1:3, 1:3] <- 2
  D2[3:5, 3:5] <- 3
  D3[2:5, 2:5] <- 1
  g <- graph_from_adjacency_matrix(
    D1 + D2 + D3,
    mode = "undirected",
    weighted = TRUE,
    loops = "none"
  )
  g <- simplify(g)

  gl <- graphlet_basis(g)
  glp <- graphlets(g)
  glp2 <- graphlets.project.old(g, cliques = gl$cliques, iter = 1000)

  expect_equal(glp, glp2)
})

# ---- ellipsis migration: argument coverage ----------------------------

# Shared fixture: the weighted overlapping-groups graph from the examples.
# Its `weight` edge attribute has four distinct threshold levels.
make_graphlet_graph <- function() {
  D1 <- matrix(0, 5, 5)
  D2 <- matrix(0, 5, 5)
  D3 <- matrix(0, 5, 5)
  D1[1:3, 1:3] <- 2
  D2[3:5, 3:5] <- 3
  D3[2:5, 2:5] <- 1
  simplify(graph_from_adjacency_matrix(
    D1 + D2 + D3,
    mode = "undirected",
    weighted = TRUE,
    loops = "none"
  ))
}

test_that("graphlet_basis() covers weights", {
  g <- make_graphlet_graph()

  # The attribute weights yield a four-clique candidate basis,
  # uniform explicit weights override them and collapse the basis
  # to the two maximal cliques.
  expect_length(graphlet_basis(g)$cliques, 4)
  res <- graphlet_basis(g, weights = rep(1, ecount(g)))
  expect_named(res, c("cliques", "thresholds"))
  expect_length(res$cliques, 2)
  expect_equal(res$thresholds, c(1, 1))

  # Legacy positional `weights` is recovered with a deprecation warning.
  lifecycle::expect_deprecated(
    res_legacy <- graphlet_basis(g, rep(1, ecount(g)))
  )
  expect_identical(res_legacy, res)
})

test_that("graphlet_proj() covers all tail arguments", {
  g <- make_graphlet_graph()
  cl <- graphlet_basis(g)$cliques

  # The projection returns one non-negative weight per basis clique.
  res <- graphlet_proj(
    g,
    weights = E(g)$weight,
    cliques = cl,
    n_iter = 100,
    mu = rep(2, length(cl))
  )
  expect_type(res, "double")
  expect_length(res, length(cl))
  expect_true(all(res >= 0))

  # Legacy positional `weights` is recovered with a deprecation warning.
  lifecycle::expect_deprecated(
    res_legacy <- graphlet_proj(g, E(g)$weight, cliques = cl)
  )
  expect_identical(
    res_legacy,
    graphlet_proj(g, weights = E(g)$weight, cliques = cl)
  )
})

test_that("graphlets() covers all tail arguments", {
  g <- make_graphlet_graph()
  w <- rep(1, ecount(g))

  # Uniform weights collapse the basis to the two maximal cliques.
  res <- graphlets(g, weights = w, n_iter = 50)
  expect_named(res, c("cliques", "Mu"))
  expect_length(res$cliques, 2)
  expect_length(res$Mu, length(res$cliques))

  # Legacy positional `weights` is recovered with a deprecation warning.
  lifecycle::expect_deprecated(
    res_legacy <- graphlets(g, w)
  )
  expect_identical(res_legacy, graphlets(g, weights = w))
})

test_that("graphlets(niter = ) and graphlet_proj(niter = ) are deprecated but still work", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_graphlet_graph()
  cl <- graphlet_basis(g)$cliques
  lifecycle::expect_deprecated(res <- graphlets(g, niter = 50))
  expect_equal(res, graphlets(g, n_iter = 50))
  lifecycle::expect_deprecated(
    res <- graphlet_proj(g, cliques = cl, niter = 50)
  )
  expect_equal(res, graphlet_proj(g, cliques = cl, n_iter = 50))
})

test_that("graphlet_proj(Mu = ) is renamed to `mu`", {
  g <- make_graphlet_graph()
  cl <- graphlet_basis(g)$cliques
  expect_legacy_arg(
    graphlet_proj,
    list(g, cliques = cl, n_iter = 10),
    "Mu",
    "mu",
    rep(2, length(cl))
  )
})

test_that("graphlet_proj() does not use the `weight` attribute with `weights = NA`", {
  g <- make_full_graph(3)
  E(g)$weight <- 1:3
  expect_error(
    graphlet_proj(g, weights = NA, cliques = list(1:3)),
    "require weighted graphs"
  )
})

test_that("graphlet_proj() rejects invalid vertices in `cliques` before reaching C", {
  # Each of these used to crash R or read out of bounds in C (#3198).
  g <- make_full_graph(5)
  E(g)$weight <- 1
  expect_snapshot_igraph_error(graphlet_proj(g, cliques = list(c(1, 2, 99))))
  expect_snapshot_igraph_error(graphlet_proj(
    g,
    cliques = list(1:3, c(1, 2, 6))
  ))
  expect_snapshot_igraph_error(graphlet_proj(g, cliques = list(c(0, 1, 2))))
  expect_snapshot_igraph_error(graphlet_proj(g, cliques = list(c(1, 2, NA))))
  expect_snapshot_igraph_error(graphlet_proj(g, cliques = list(c(-1, 2, 3))))
  expect_snapshot_igraph_error(graphlet_proj(g, cliques = list(c(1, 2, 2.5))))
  expect_snapshot_igraph_error(graphlet_proj(g, cliques = list(c("a", "b"))))
  expect_snapshot_igraph_error(graphlet_proj(g, cliques = list(list(1, 2))))
  expect_snapshot_igraph_error(graphlet_proj(g, cliques = 1:3))
})

test_that("graphlet_proj() rejects `cliques = NULL`", {
  g <- make_full_graph(5)
  E(g)$weight <- 1
  expect_snapshot_igraph_error(graphlet_proj(g, cliques = NULL))
})

test_that("graphlet_proj() accepts vertex names and vertex sequences in `cliques`", {
  g <- make_full_graph(4)
  E(g)$weight <- 1
  cl <- list(c(1, 2, 3), c(2, 3, 4))
  res <- graphlet_proj(g, cliques = cl, n_iter = 10)

  V(g)$name <- c("a", "b", "c", "d")
  expect_equal(
    graphlet_proj(
      g,
      cliques = list(c("a", "b", "c"), c("b", "c", "d")),
      n_iter = 10
    ),
    res
  )
  expect_equal(
    graphlet_proj(g, cliques = list(V(g)[1:3], V(g)[2:4]), n_iter = 10),
    res
  )
})

test_that("graphlet_proj() treats a NULL element of `cliques` as an empty set", {
  g <- make_full_graph(4)
  E(g)$weight <- 1
  expect_equal(
    graphlet_proj(g, cliques = list(1:3, NULL), n_iter = 10),
    graphlet_proj(g, cliques = list(1:3, integer()), n_iter = 10)
  )
})

test_that("graphlet_proj() rejects a vertex sequence from another graph", {
  g <- make_full_graph(4)
  E(g)$weight <- 1
  g2 <- make_full_graph(4)
  expect_snapshot_igraph_error(graphlet_proj(g, cliques = list(V(g2)[1:3])))
})

test_that("graphlet_proj() starts from the given `mu`", {
  g <- make_full_graph(4)
  E(g)$weight <- 1
  cl <- list(c(1, 2, 3), c(2, 3, 4))
  expect_equal(graphlet_proj(g, cliques = cl, n_iter = 0), c(1, 1))
  expect_equal(
    graphlet_proj(g, cliques = cl, n_iter = 0, mu = c(100, 7)),
    c(100, 7)
  )
})

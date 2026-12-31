test_that("graph_from_biadjacency_matrix() works -- dense", {
  igraph_local_seed(42)

  inc <- matrix(sample(0:1, 15, repl = TRUE), 3, 5)
  colnames(inc) <- letters[1:5]
  rownames(inc) <- LETTERS[1:3]

  expect_snapshot((g <- graph_from_biadjacency_matrix(inc)))
  expect_false(is_weighted(g))

  expect_snapshot(
    (weighted_g <- graph_from_biadjacency_matrix(inc, weighted = TRUE))
  )
  expect_true(is_weighted(weighted_g))
})


test_that("graph_from_biadjacency_matrix() works -- dense + multiple", {
  igraph_local_seed(42)

  inc <- matrix(sample(0:2, 15, repl = TRUE), 3, 5)
  colnames(inc) <- letters[1:5]
  rownames(inc) <- LETTERS[1:3]

  expect_snapshot((g <- graph_from_biadjacency_matrix(inc, multiple = TRUE)))
  expect_false(is_weighted(g))
})


test_that("graph_from_biadjacency_matrix() works - dense, modes", {
  igraph_local_seed(42)

  inc <- matrix(sample(0:1, 15, repl = TRUE), 3, 5)
  colnames(inc) <- letters[1:5]
  rownames(inc) <- LETTERS[1:3]

  out_g <- graph_from_biadjacency_matrix(inc, directed = TRUE, mode = "out")
  expect_true(is_directed(out_g))
  expect_length(E(out_g), 7)
  expect_equal(as_adj_list(out_g, mode = "out")$A %>% as.numeric(), c(6, 7))

  in_g <- graph_from_biadjacency_matrix(inc, directed = TRUE, mode = "in")
  expect_true(is_directed(in_g))
  expect_length(E(in_g), 7)
  expect_equal(as_adj_list(in_g, mode = "in")$A %>% as.numeric(), c(6, 7))

  mutual_g <- graph_from_biadjacency_matrix(inc, directed = TRUE, mode = "all")
  expect_true(is_directed(mutual_g))
  expect_length(E(mutual_g), 14)
  expect_equal(
    as_adj_list(mutual_g, mode = "all")$A %>% as.numeric(),
    c(6, 6, 7, 7)
  )
})

test_that("graph_from_biadjacency_matrix() works - dense, modes, weighted", {
  igraph_local_seed(42)

  inc <- matrix(sample(0:2, 15, repl = TRUE), 3, 5)
  colnames(inc) <- letters[1:5]
  rownames(inc) <- LETTERS[1:3]

  out_g <- graph_from_biadjacency_matrix(
    inc,
    directed = TRUE,
    mode = "out",
    weighted = TRUE
  )
  expect_true(is_directed(out_g))
  expect_length(E(out_g), 8)
  expect_equal(as_adj_list(out_g, mode = "out")$A %>% as.numeric(), c(6, 7, 8))

  in_g <- graph_from_biadjacency_matrix(
    inc,
    directed = TRUE,
    mode = "in",
    weighted = TRUE
  )
  expect_true(is_directed(in_g))
  expect_length(E(in_g), 8)
  expect_equal(as_adj_list(in_g, mode = "in")$A %>% as.numeric(), c(6, 7, 8))

  mutual_g <- graph_from_biadjacency_matrix(
    inc,
    directed = TRUE,
    mode = "all",
    weighted = TRUE
  )
  expect_true(is_directed(mutual_g))
  expect_length(E(mutual_g), 16)
  expect_equal(
    as_adj_list(mutual_g, mode = "all")$A %>% as.numeric(),
    c(6, 6, 7, 7, 8, 8)
  )

  inc_frac <- matrix(runif(15), 3, 5)
  colnames(inc_frac) <- letters[1:5]
  rownames(inc_frac) <- LETTERS[1:3]
  frac_g <- graph_from_biadjacency_matrix(
    inc_frac,
    directed = TRUE,
    mode = "out",
    weighted = TRUE
  )
  expect_equal(inc_frac, as_biadjacency_matrix(frac_g, weights = "weight"))
})

test_that("graph_from_biadjacency_matrix() works -- sparse", {
  igraph_local_seed(42)

  inc <- matrix(sample(0:1, 15, repl = TRUE), 3, 5)
  inc <- Matrix::Matrix(inc, sparse = TRUE)
  colnames(inc) <- letters[1:5]
  rownames(inc) <- LETTERS[1:3]

  expect_snapshot((g <- graph_from_biadjacency_matrix(inc)))
  expect_false(is_weighted(g))

  expect_snapshot(
    (weighted_g <- graph_from_biadjacency_matrix(inc, weighted = TRUE))
  )
  expect_true(is_weighted(weighted_g))
})

test_that("graph_from_biadjacency_matrix() works -- sparse + multiple", {
  igraph_local_seed(42)

  inc <- matrix(sample(0:2, 15, repl = TRUE), 3, 5)
  inc <- Matrix::Matrix(inc, sparse = TRUE)
  colnames(inc) <- letters[1:5]
  rownames(inc) <- LETTERS[1:3]

  expect_snapshot((g <- graph_from_biadjacency_matrix(inc, multiple = TRUE)))
  expect_false(is_weighted(g))
})

test_that("graph_from_biadjacency_matrix() works - sparse, modes", {
  igraph_local_seed(42)

  inc <- matrix(sample(0:1, 15, repl = TRUE), 3, 5)
  inc <- Matrix::Matrix(inc, sparse = TRUE)
  colnames(inc) <- letters[1:5]
  rownames(inc) <- LETTERS[1:3]

  out_g <- graph_from_biadjacency_matrix(inc, directed = TRUE, mode = "out")
  expect_true(is_directed(out_g))
  expect_length(E(out_g), 7)
  expect_equal(as_adj_list(out_g, mode = "out")$A %>% as.numeric(), c(6, 7))

  in_g <- graph_from_biadjacency_matrix(inc, directed = TRUE, mode = "in")
  expect_true(is_directed(in_g))
  expect_length(E(in_g), 7)
  expect_equal(as_adj_list(in_g, mode = "in")$A %>% as.numeric(), c(6, 7))

  mutual_g <- graph_from_biadjacency_matrix(inc, directed = TRUE, mode = "all")
  expect_true(is_directed(mutual_g))
  expect_length(E(mutual_g), 14)
  expect_equal(
    as_adj_list(mutual_g, mode = "all")$A %>% as.numeric(),
    c(6, 6, 7, 7)
  )
})

test_that("graph_from_biadjacency_matrix() works - sparse, modes, weighted", {
  igraph_local_seed(42)

  inc <- matrix(sample(0:2, 15, repl = TRUE), 3, 5)
  inc <- Matrix::Matrix(inc, sparse = TRUE)
  colnames(inc) <- letters[1:5]
  rownames(inc) <- LETTERS[1:3]

  out_g <- graph_from_biadjacency_matrix(
    inc,
    directed = TRUE,
    mode = "out",
    weighted = TRUE
  )
  expect_true(is_directed(out_g))
  expect_length(E(out_g), 8)
  expect_equal(as_adj_list(out_g, mode = "out")$A %>% as.numeric(), c(6, 7, 8))

  in_g <- graph_from_biadjacency_matrix(
    inc,
    directed = TRUE,
    mode = "in",
    weighted = TRUE
  )
  expect_true(is_directed(in_g))
  expect_length(E(in_g), 8)
  expect_equal(as_adj_list(in_g, mode = "in")$A %>% as.numeric(), c(6, 7, 8))

  mutual_g <- graph_from_biadjacency_matrix(
    inc,
    directed = TRUE,
    mode = "all",
    weighted = TRUE
  )
  expect_true(is_directed(mutual_g))
  expect_length(E(mutual_g), 16)
  expect_equal(
    as_adj_list(mutual_g, mode = "all")$A %>% as.numeric(),
    c(6, 6, 7, 7, 8, 8)
  )
})

test_that("graph_from_biadjacency_matrix() errors well", {
  igraph_local_seed(42)
  inc <- matrix(sample(0:1, 15, repl = TRUE), 3, 5)
  colnames(inc) <- letters[1:5]
  rownames(inc) <- LETTERS[1:3]

  expect_snapshot_igraph_error({
    (graph_from_biadjacency_matrix(inc, weighted = FALSE))
  })
  expect_snapshot_igraph_error({
    (graph_from_biadjacency_matrix(inc, weighted = 42))
  })
  expect_snapshot_igraph_error({
    (graph_from_biadjacency_matrix(inc, multiple = TRUE, weighted = TRUE))
  })
})

test_that("graph_from_biadjacency_matrix errors for NAs", {
  A <- matrix(c(1, 1, NA, 1), 2, 2)
  expect_snapshot_igraph_error(graph_from_biadjacency_matrix(A))
})

# ---- ellipsis migration: argument coverage ----------------------------

test_that("graph_from_biadjacency_matrix() covers add.names by name and recovers positional calls", {
  # The other tail arguments are already exercised by name elsewhere
  # in this file, so only add.names and the legacy positional path
  # are covered here.
  inc <- matrix(c(1, 0, 0, 1, 1, 1), nrow = 2)
  rownames(inc) <- c("r1", "r2")
  colnames(inc) <- c("c1", "c2", "c3")

  g_label <- graph_from_biadjacency_matrix(inc, add_names = "label")
  expect_identical(V(g_label)$label, c("r1", "r2", "c1", "c2", "c3"))
  expect_false("name" %in% vertex_attr_names(g_label))

  g_anon <- graph_from_biadjacency_matrix(inc, add_names = NA)
  expect_identical(vertex_attr_names(g_anon), "type")

  lifecycle::expect_deprecated(
    res <- graph_from_biadjacency_matrix(inc, TRUE)
  )
  expect_identical_graphs(
    res,
    graph_from_biadjacency_matrix(inc, directed = TRUE)
  )
  expect_true(is_directed(res))
})

test_that("graph_from_biadjacency_matrix(add.names = ) is renamed to `add_names`", {
  m <- matrix(c(1, 0, 1, 1), 2, dimnames = list(c("a", "b"), c("x", "y")))
  expect_legacy_arg(
    graph_from_biadjacency_matrix,
    list(m),
    "add.names",
    "add_names",
    NA
  )
})

# upstream igraph@28547aac0: walks a dense biadjacency matrix column by column,
# so the edges no longer come row by row; that pin is replaced by the next.

test_that("graph_from_biadjacency_matrix() creates edges column by column", {
  # Pins the edge order of the C core for dense unweighted input.
  m <- matrix(c(1, 1, 1, 0), 2)
  g <- graph_from_biadjacency_matrix(m)
  expect_equal(as_edgelist(g), rbind(c(1, 3), c(2, 3), c(1, 4)))
})

test_that("graph_from_biadjacency_matrix() treats dense and sparse input alike", {
  m <- matrix(c(2, 0, 1, 3), 2)
  sm <- Matrix::Matrix(m, sparse = TRUE)

  g_dense <- graph_from_biadjacency_matrix(m, multiple = FALSE)
  g_sparse <- graph_from_biadjacency_matrix(sm, multiple = FALSE)
  expect_equal(ecount(g_dense), 3)
  expect_equal(ecount(g_sparse), 3)
  expect_true(is_simple(g_sparse))

  expect_equal(ecount(graph_from_biadjacency_matrix(m, multiple = TRUE)), 6)
  expect_equal(ecount(graph_from_biadjacency_matrix(sm, multiple = TRUE)), 6)

  g_dir <- graph_from_biadjacency_matrix(
    sm,
    directed = TRUE,
    mode = "all",
    multiple = FALSE
  )
  expect_equal(ecount(g_dir), 6)
})

test_that("graph_from_biadjacency_matrix(multiple = TRUE) drops the fractional part", {
  m <- matrix(c(0.5, 2.5, 1.9), 1)
  expect_equal(ecount(graph_from_biadjacency_matrix(m, multiple = TRUE)), 3)
  expect_equal(
    ecount(
      graph_from_biadjacency_matrix(
        Matrix::Matrix(m, sparse = TRUE),
        multiple = TRUE
      )
    ),
    3
  )
})

test_that("graph_from_biadjacency_matrix(multiple = TRUE) rejects negative sparse entries", {
  m <- matrix(c(-1, 2), 1)
  expect_error(
    graph_from_biadjacency_matrix(m, multiple = TRUE),
    "non-negative"
  )
  expect_error(
    graph_from_biadjacency_matrix(
      Matrix::Matrix(m, sparse = TRUE),
      multiple = TRUE
    ),
    "non-negative"
  )
  expect_snapshot(
    graph_from_biadjacency_matrix(
      Matrix::Matrix(m, sparse = TRUE),
      multiple = TRUE
    ),
    error = TRUE
  )
  # Without `multiple`, any non-zero entry is an edge.
  expect_equal(
    ecount(
      graph_from_biadjacency_matrix(
        Matrix::Matrix(m, sparse = TRUE),
        multiple = FALSE
      )
    ),
    2
  )
})

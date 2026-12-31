test_that("is_symmetric() works", {
  sym <- diag(3)
  expect_true(is_symmetric(sym))

  asym <- matrix(1:4, nrow = 2)
  expect_false(is_symmetric(asym))
})

test_that("is_symmetric() works for Matrix", {
  skip_if_not_installed("Matrix")

  sym <- diag(3)
  expect_true(is_symmetric(as(sym, "TsparseMatrix")))

  asym <- matrix(1:4, nrow = 2)
  expect_false(is_symmetric(as(asym, "TsparseMatrix")))
})

test_that("is_symmetric() works for amat", {
  skip_if_not_installed("pcalg")

  sym <- structure(
    diag(3),
    dimnames = list(LETTERS[1:3], LETTERS[1:3]),
    class = "amat",
    type = "cpdag"
  )

  expect_true(is_symmetric(sym))

  asym <- structure(
    matrix(1:4, nrow = 2),
    dimnames = list(LETTERS[1:2], LETTERS[1:2]),
    class = "amat",
    type = "cpdag"
  )
  expect_false(is_symmetric(asym))
})

test_that("is_symmetric() ignores dimnames metadata when values are symmetric", {
  # names(dimnames()) differ but values are symmetric.
  m <- matrix(c(0, 1, 1, 0), 2, 2, dimnames = list(r = 1:2, c = 1:2))
  expect_true(is_symmetric(m))

  # rownames vs colnames differ but values are symmetric.
  m2 <- matrix(c(0, 1, 1, 0), 2, 2,
               dimnames = list(c("a", "b"), c("x", "y")))
  expect_true(is_symmetric(m2))

  # Sparse equivalents of the above.
  skip_if_not_installed("Matrix")
  expect_true(is_symmetric(as(m, "TsparseMatrix")))
  expect_true(is_symmetric(as(m2, "TsparseMatrix")))
})

test_that("is_symmetric() still detects value asymmetry regardless of dimnames", {
  asym <- matrix(c(0, 1, 0, 0), 2, 2, dimnames = list(r = 1:2, c = 1:2))
  expect_false(is_symmetric(asym))

  skip_if_not_installed("Matrix")
  expect_false(is_symmetric(as(asym, "TsparseMatrix")))
})

test_that("graph_from_adjacency_matrix(undirected) does not warn for value-symmetric matrix with mismatched dimnames metadata", {
  rlang::local_options(lifecycle_verbosity = "warning")

  m <- matrix(c(0, 1, 1, 0), 2, 2, dimnames = list(r = 1:2, c = 1:2))
  expect_no_warning(
    g <- graph_from_adjacency_matrix(m, mode = "undirected")
  )
  expect_false(is_directed(g))
  expect_equal(vcount(g), 2)
  expect_equal(ecount(g), 1)
})

test_that("graph_from_adjacency_matrix() works", {
  M1 <- rbind(
    c(0, 0, 1, 1),
    c(1, 0, 0, 0),
    c(0, 1, 0, 1),
    c(1, 0, 0, 1)
  )
  g1 <- graph_from_adjacency_matrix(M1)
  el1 <- as_edgelist(g1)
  expect_equal(
    el1[order(el1[, 1], el1[, 2]), ],
    cbind(
      c(1, 1, 2, 3, 3, 4, 4),
      c(3, 4, 1, 2, 4, 1, 4)
    )
  )

  M2 <- rbind(
    c(0, 1, 1, 1),
    c(1, 0, 0, 0),
    c(1, 0, 0, 1),
    c(1, 0, 1, 0)
  )
  g2 <- graph_from_adjacency_matrix(M2, mode = "undirected")
  el2 <- as_edgelist(g2)
  expect_equal(
    el2[order(el2[, 1], el2[, 2]), ],
    cbind(
      c(1, 1, 1, 3),
      c(2, 3, 4, 4)
    )
  )

  M3 <- rbind(
    c(0, 1, 1, 2),
    c(1, 0, 0, 0),
    c(1, 0, 0, 0),
    c(1, 0, 1, 0)
  )
  g3 <- graph_from_adjacency_matrix(M3, mode = "min")
  el3 <- as_edgelist(g3)
  expect_equal(
    el3[order(el3[, 1], el3[, 2]), ],
    cbind(
      c(1, 1, 1),
      c(2, 3, 4)
    )
  )

  M4 <- rbind(
    c(0, 1, 1, 2),
    c(1, 0, 0, 0),
    c(1, 0, 0, 0),
    c(1, 0, 1, 0)
  )
  g4 <- graph_from_adjacency_matrix(M4, mode = "max")
  el4 <- as_edgelist(g4)
  expect_equal(
    el4[order(el4[, 1], el4[, 2]), ],
    cbind(
      c(1, 1, 1, 1, 3),
      c(2, 3, 4, 4, 4)
    )
  )

  M5 <- rbind(
    c(0, 1, 1, 2),
    c(1, 0, 0, 0),
    c(1, 0, 0, 0),
    c(1, 0, 1, 0)
  )
  g5 <- graph_from_adjacency_matrix(M5, mode = "upper")
  el5 <- as_edgelist(g5)
  expect_equal(
    el5[order(el5[, 1], el5[, 2]), ],
    cbind(
      c(1, 1, 1, 1),
      c(2, 3, 4, 4)
    )
  )

  M6 <- rbind(
    c(0, 1, 1, 2),
    c(1, 0, 0, 0),
    c(1, 0, 0, 0),
    c(1, 0, 1, 0)
  )
  g6 <- graph_from_adjacency_matrix(M6, mode = "lower")
  el6 <- as_edgelist(g6)
  expect_equal(
    el6[order(el6[, 1], el6[, 2]), ],
    cbind(
      c(1, 1, 1, 3),
      c(2, 3, 4, 4)
    )
  )

  M7 <- rbind(
    c(0, 1, 1, 2),
    c(1, 0, 0, 0),
    c(1, 0, 0, 0),
    c(1, 0, 1, 0)
  )
  g7 <- graph_from_adjacency_matrix(M7, mode = "plus")
  el7 <- as_edgelist(g7)
  expect_equal(
    el7[order(el7[, 1], el7[, 2]), ],
    cbind(
      c(1, 1, 1, 1, 1, 1, 1, 3),
      c(2, 2, 3, 3, 4, 4, 4, 4)
    )
  )

  M8 <- rbind(
    c(0, 1, 1, 0.5),
    c(1, 0, 0, 0),
    c(1, 0, 0, 0),
    c(1, 0, 2, 0)
  )
  g8 <- graph_from_adjacency_matrix(M8, mode = "directed", weighted = TRUE)
  el8 <- cbind(as_edgelist(g8), E(g8)$weight)
  expect_equal(
    el8[order(el8[, 1], el8[, 2]), ],
    cbind(
      c(1, 1, 1, 2, 3, 4, 4),
      c(2, 3, 4, 1, 1, 1, 3),
      c(1, 1, 0.5, 1, 1, 1, 2)
    )
  )

  M9 <- rbind(
    c(0, 1, 1, 3),
    c(1, 0, 0, 0),
    c(1, 0, 0, 2),
    c(3, 0, 2, 0)
  )
  g9 <- graph_from_adjacency_matrix(M9, mode = "undirected", weighted = TRUE)
  el9 <- cbind(as_edgelist(g9), E(g9)$weight)
  expect_equal(
    el9[order(el9[, 1], el9[, 2]), ],
    cbind(
      c(1, 1, 1, 3),
      c(2, 3, 4, 4),
      c(1, 1, 3, 2)
    )
  )

  M10 <- rbind(
    c(0, 1, 1, 0.5),
    c(1, 0, 0, 0),
    c(1, 0, 0, 0),
    c(1, 0, 2, 0)
  )
  g10 <- graph_from_adjacency_matrix(M10, mode = "max", weighted = TRUE)
  el10 <- cbind(as_edgelist(g10), E(g10)$weight)
  expect_equal(
    el10[order(el10[, 1], el10[, 2]), ],
    cbind(
      c(1, 1, 1, 3),
      c(2, 3, 4, 4),
      c(1, 1, 1, 2)
    )
  )

  M11 <- rbind(
    c(0, 1, 1, 0.5),
    c(1, 0, 0, 0),
    c(1, 0, 0, 0),
    c(1, 0, 2, 0)
  )
  g11 <- graph_from_adjacency_matrix(M11, mode = "min", weighted = TRUE)
  el11 <- cbind(as_edgelist(g11), E(g11)$weight)
  expect_equal(
    el11[order(el11[, 1], el11[, 2]), ],
    cbind(
      c(1, 1, 1),
      c(2, 3, 4),
      c(1, 1, 0.5)
    )
  )

  M12 <- rbind(
    c(0, 1, 1, 0.5),
    c(1, 0, 0, 0),
    c(1, 0, 0, 0),
    c(1, 0, 2, 0)
  )
  g12 <- graph_from_adjacency_matrix(M12, mode = "lower", weighted = TRUE)
  el12 <- cbind(as_edgelist(g12), E(g12)$weight)
  expect_equal(
    el12[order(el12[, 1], el12[, 2]), ],
    cbind(
      c(1, 1, 1, 3),
      c(2, 3, 4, 4),
      c(1, 1, 1, 2)
    )
  )

  M13 <- rbind(
    c(0, 1, 1, 0.5),
    c(1, 0, 0, 0),
    c(1, 0, 0, 0),
    c(1, 0, 2, 0)
  )
  g13 <- graph_from_adjacency_matrix(M13, mode = "upper", weighted = TRUE)
  el13 <- cbind(as_edgelist(g13), E(g13)$weight)
  expect_equal(
    el13[order(el13[, 1], el13[, 2]), ],
    cbind(
      c(1, 1, 1),
      c(2, 3, 4),
      c(1, 1, 0.5)
    )
  )

  M14 <- rbind(
    c(0, 1, 1, 0.5),
    c(1, 0, 0, 0),
    c(1, 0, 0, 0),
    c(1, 0, 2, 0)
  )
  g14 <- graph_from_adjacency_matrix(M14, mode = "plus", weighted = TRUE)
  el14 <- cbind(as_edgelist(g14), E(g14)$weight)
  expect_equal(
    el14[order(el14[, 1], el14[, 2]), ],
    cbind(
      c(1, 1, 1, 3),
      c(2, 3, 4, 4),
      c(2, 2, 1.5, 2)
    )
  )

  # shazam package
  M15 <- rbind(
    c(1)
  )
  g15 <- graph_from_adjacency_matrix(M15, mode = "undirected", loops = "none")
  el15 <- cbind(as_edgelist(g15), E(g15)$weight)
  expect_equal(
    el15[order(el15[, 1], el15[, 2]), ],
    matrix(numeric(), nrow = 0, ncol = 3, dimnames = list(NULL, NULL))
  )

  M16 <- rbind(
    c(1)
  )
  g16 <- graph_from_adjacency_matrix(M16, mode = "lower", loops = "none")
  el16 <- cbind(as_edgelist(g16), E(g16)$weight)
  expect_equal(
    el16[order(el16[, 1], el16[, 2]), ],
    matrix(numeric(), nrow = 0, ncol = 3, dimnames = list(NULL, NULL))
  )

  M17 <- rbind(
    c(1)
  )
  g17 <- graph_from_adjacency_matrix(M17, mode = "plus", loops = "none")
  el17 <- cbind(as_edgelist(g17), E(g17)$weight)
  expect_equal(
    el17[order(el17[, 1], el17[, 2]), ],
    matrix(numeric(), nrow = 0, ncol = 3, dimnames = list(NULL, NULL))
  )
})

test_that("graph_from_adjacency_matrix() works -- dgCMatrix", {
  skip_if_not_installed("Matrix", minimum_version = "1.6.0")

  M1 <- rbind(
    c(0, 0, 1, 1),
    c(1, 0, 0, 0),
    c(0, 1, 0, 1),
    c(1, 0, 0, 1)
  )
  g1 <- graph_from_adjacency_matrix(as(M1, "dgCMatrix"))
  el1 <- as_edgelist(g1)
  expect_equal(
    el1[order(el1[, 1], el1[, 2]), ],
    cbind(
      c(1, 1, 2, 3, 3, 4, 4),
      c(3, 4, 1, 2, 4, 1, 4)
    )
  )

  M2 <- rbind(
    c(0, 1, 1, 1),
    c(1, 0, 0, 0),
    c(1, 0, 0, 1),
    c(1, 0, 1, 0)
  )
  g2 <- graph_from_adjacency_matrix(as(M2, "dgCMatrix"), mode = "undirected")
  el2 <- as_edgelist(g2)
  expect_equal(
    el2[order(el2[, 1], el2[, 2]), ],
    cbind(
      c(1, 1, 1, 3),
      c(2, 3, 4, 4)
    )
  )

  M3 <- rbind(
    c(0, 1, 1, 2),
    c(1, 0, 0, 0),
    c(1, 0, 0, 0),
    c(1, 0, 1, 0)
  )
  g3 <- graph_from_adjacency_matrix(as(M3, "dgCMatrix"), mode = "min")
  el3 <- as_edgelist(g3)
  expect_equal(
    el3[order(el3[, 1], el3[, 2]), ],
    cbind(
      c(1, 1, 1),
      c(2, 3, 4)
    )
  )

  M4 <- rbind(
    c(0, 1, 1, 2),
    c(1, 0, 0, 0),
    c(1, 0, 0, 0),
    c(1, 0, 1, 0)
  )
  g4 <- graph_from_adjacency_matrix(as(M4, "dgCMatrix"), mode = "max")
  el4 <- as_edgelist(g4)
  expect_equal(
    el4[order(el4[, 1], el4[, 2]), ],
    cbind(
      c(1, 1, 1, 1, 3),
      c(2, 3, 4, 4, 4)
    )
  )

  M5 <- rbind(
    c(0, 1, 1, 2),
    c(1, 0, 0, 0),
    c(1, 0, 0, 0),
    c(1, 0, 1, 0)
  )
  g5 <- graph_from_adjacency_matrix(as(M5, "dgCMatrix"), mode = "upper")
  el5 <- as_edgelist(g5)
  expect_equal(
    el5[order(el5[, 1], el5[, 2]), ],
    cbind(
      c(1, 1, 1, 1),
      c(2, 3, 4, 4)
    )
  )

  M6 <- rbind(
    c(0, 1, 1, 2),
    c(1, 0, 0, 0),
    c(1, 0, 0, 0),
    c(1, 0, 1, 0)
  )
  g6 <- graph_from_adjacency_matrix(as(M6, "dgCMatrix"), mode = "lower")
  el6 <- as_edgelist(g6)
  expect_equal(
    el6[order(el6[, 1], el6[, 2]), ],
    cbind(
      c(1, 1, 1, 3),
      c(2, 3, 4, 4)
    )
  )

  M7 <- rbind(
    c(0, 1, 1, 2),
    c(1, 0, 0, 0),
    c(1, 0, 0, 0),
    c(1, 0, 1, 0)
  )
  g7 <- graph_from_adjacency_matrix(as(M7, "dgCMatrix"), mode = "plus")
  el7 <- as_edgelist(g7)
  expect_equal(
    el7[order(el7[, 1], el7[, 2]), ],
    cbind(
      c(1, 1, 1, 1, 1, 1, 1, 3),
      c(2, 2, 3, 3, 4, 4, 4, 4)
    )
  )

  M8 <- rbind(
    c(0, 1, 1, 0.5),
    c(1, 0, 0, 0),
    c(1, 0, 0, 0),
    c(1, 0, 2, 0)
  )
  g8 <- graph_from_adjacency_matrix(
    as(M8, "dgCMatrix"),
    mode = "directed",
    weighted = TRUE
  )
  el8 <- cbind(as_edgelist(g8), E(g8)$weight)
  expect_equal(
    el8[order(el8[, 1], el8[, 2]), ],
    cbind(
      c(1, 1, 1, 2, 3, 4, 4),
      c(2, 3, 4, 1, 1, 1, 3),
      c(1, 1, 0.5, 1, 1, 1, 2)
    )
  )

  M9 <- rbind(
    c(0, 1, 1, 3),
    c(1, 0, 0, 0),
    c(1, 0, 0, 2),
    c(3, 0, 2, 0)
  )
  g9 <- graph_from_adjacency_matrix(
    as(M9, "dgCMatrix"),
    mode = "undirected",
    weighted = TRUE
  )
  el9 <- cbind(as_edgelist(g9), E(g9)$weight)
  expect_equal(
    el9[order(el9[, 1], el9[, 2]), ],
    cbind(
      c(1, 1, 1, 3),
      c(2, 3, 4, 4),
      c(1, 1, 3, 2)
    )
  )

  M10 <- rbind(
    c(0, 1, 1, 0.5),
    c(1, 0, 0, 0),
    c(1, 0, 0, 0),
    c(1, 0, 2, 0)
  )
  g10 <- graph_from_adjacency_matrix(
    as(M10, "dgCMatrix"),
    mode = "max",
    weighted = TRUE
  )
  el10 <- cbind(as_edgelist(g10), E(g10)$weight)
  expect_equal(
    el10[order(el10[, 1], el10[, 2]), ],
    cbind(
      c(1, 1, 1, 3),
      c(2, 3, 4, 4),
      c(1, 1, 1, 2)
    )
  )

  M11 <- rbind(
    c(0, 1, 1, 0.5),
    c(1, 0, 0, 0),
    c(1, 0, 0, 0),
    c(1, 0, 2, 0)
  )
  g11 <- graph_from_adjacency_matrix(
    as(M11, "dgCMatrix"),
    mode = "min",
    weighted = TRUE
  )
  el11 <- cbind(as_edgelist(g11), E(g11)$weight)
  expect_equal(
    el11[order(el11[, 1], el11[, 2]), ],
    cbind(
      c(1, 1, 1),
      c(2, 3, 4),
      c(1, 1, 0.5)
    )
  )

  M12 <- rbind(
    c(0, 1, 1, 0.5),
    c(1, 0, 0, 0),
    c(1, 0, 0, 0),
    c(1, 0, 2, 0)
  )
  g12 <- graph_from_adjacency_matrix(
    as(M12, "dgCMatrix"),
    mode = "lower",
    weighted = TRUE
  )
  el12 <- cbind(as_edgelist(g12), E(g12)$weight)
  expect_equal(
    el12[order(el12[, 1], el12[, 2]), ],
    cbind(
      c(1, 1, 1, 3),
      c(2, 3, 4, 4),
      c(1, 1, 1, 2)
    )
  )

  M13 <- rbind(
    c(0, 1, 1, 0.5),
    c(1, 0, 0, 0),
    c(1, 0, 0, 0),
    c(1, 0, 2, 0)
  )
  g13 <- graph_from_adjacency_matrix(
    as(M13, "dgCMatrix"),
    mode = "upper",
    weighted = TRUE
  )
  el13 <- cbind(as_edgelist(g13), E(g13)$weight)
  expect_equal(
    el13[order(el13[, 1], el13[, 2]), ],
    cbind(
      c(1, 1, 1),
      c(2, 3, 4),
      c(1, 1, 0.5)
    )
  )

  M14 <- rbind(
    c(0, 1, 1, 0.5),
    c(1, 0, 0, 0),
    c(1, 0, 0, 0),
    c(1, 0, 2, 0)
  )
  g14 <- graph_from_adjacency_matrix(
    as(M14, "dgCMatrix"),
    mode = "plus",
    weighted = TRUE
  )
  el14 <- cbind(as_edgelist(g14), E(g14)$weight)
  expect_equal(
    el14[order(el14[, 1], el14[, 2]), ],
    cbind(
      c(1, 1, 1, 3),
      c(2, 3, 4, 4),
      c(2, 2, 1.5, 2)
    )
  )

  # shazam package
  M15 <- rbind(
    c(1)
  )
  g15 <- graph_from_adjacency_matrix(
    as(M15, "dgCMatrix"),
    mode = "undirected",
    loops = "none"
  )
  el15 <- cbind(as_edgelist(g15), E(g15)$weight)
  expect_equal(
    el15[order(el15[, 1], el15[, 2]), ],
    matrix(numeric(), nrow = 0, ncol = 3, dimnames = list(NULL, NULL))
  )

  M16 <- rbind(
    c(1)
  )
  g16 <- graph_from_adjacency_matrix(
    as(M16, "dgCMatrix"),
    mode = "lower",
    loops = "none"
  )
  el16 <- cbind(as_edgelist(g16), E(g16)$weight)
  expect_equal(
    el16[order(el16[, 1], el16[, 2]), ],
    matrix(numeric(), nrow = 0, ncol = 3, dimnames = list(NULL, NULL))
  )

  M17 <- rbind(
    c(1)
  )
  g17 <- graph_from_adjacency_matrix(
    as(M17, "dgCMatrix"),
    mode = "plus",
    loops = "none"
  )
  el17 <- cbind(as_edgelist(g17), E(g17)$weight)
  expect_equal(
    el17[order(el17[, 1], el17[, 2]), ],
    matrix(numeric(), nrow = 0, ncol = 3, dimnames = list(NULL, NULL))
  )
})

test_that("graph_from_adjacency_matrix() snapshot", {
  rlang::local_options(lifecycle_verbosity = "warning")

  expect_false(igraph_opt("print.id"))

  expect_snapshot_igraph({
    igraph_opt("print.id")

    m <- matrix(c(0, 2.5, 0, 0), ncol = 2)
    m

    graph_from_adjacency_matrix(m)
    graph_from_adjacency_matrix(m, mode = "undirected")
    graph_from_adjacency_matrix(m, mode = "max")
    graph_from_adjacency_matrix(m, weighted = TRUE)
    graph_from_adjacency_matrix(m, weighted = "w")

    m2 <- structure(
      c(0, 0.00211360121966095, 0.00211360121966098, 0),
      dim = c(2L, 2L)
    )
    graph_from_adjacency_matrix(m2, mode = "undirected")
  })
})

test_that("graph_from_adjacency_matrix() rejects a non-matrix", {
  expect_snapshot_igraph_error(graph_from_adjacency_matrix(1))
})

test_that("graph_from_adjacency_matrix() snapshot for sparse matrices", {
  skip_if_not_installed("Matrix", minimum_version = "1.6.0")

  rlang::local_options(lifecycle_verbosity = "warning")

  expect_false(igraph_opt("print.id"))

  expect_snapshot_igraph({
    igraph_opt("print.id")

    m <- Matrix::sparseMatrix(2, 1, x = 2.5, dims = c(2, 2))
    m

    graph_from_adjacency_matrix(m)
    graph_from_adjacency_matrix(m, mode = "undirected")
    graph_from_adjacency_matrix(m, mode = "max")
    graph_from_adjacency_matrix(m, weighted = TRUE)
    graph_from_adjacency_matrix(m, weighted = "w")

    m2 <- Matrix::sparseMatrix(
      2:1,
      1:2,
      x = c(0.00211360121966095, 0.00211360121966098)
    )
    graph_from_adjacency_matrix(m2, mode = "undirected")
  })
})

test_that("graph_from_adjacency_matrix() 2 edge bug is fixed", {
  A <- Matrix::Matrix(0, 10, 10, sparse = TRUE, doDiag = FALSE)
  A[3, 5] <- A[5, 3] <- 1
  g <- graph_from_adjacency_matrix(A, mode = "undirected")
  expect_equal(g[], A)
})

test_that("graph_from_adjacency_matrix() empty graph bug is fixed", {
  A <- Matrix::Matrix(0, 10, 10, sparse = TRUE, doDiag = FALSE)
  g <- graph_from_adjacency_matrix(A, mode = "undirected")
  expect_equal(ignore_attr = TRUE, as.matrix(g[]), as.matrix(A))
})

test_that("undirected, weighted, sparse constructor", {
  # https://github.com/igraph/igraph/issues/554
  M <- Matrix::Matrix(0, 5, 5, doDiag = FALSE)
  M[1, 2] <- M[2, 1] <- M[3, 4] <- M[4, 3] <- 1
  g <- graph_from_adjacency_matrix(M, mode = "undirected", weighted = TRUE)
  expect_equal(g[], M)
})

test_that("graph_from_adjacency_matrix works for sparse matrices without values", {
  # https://github.com/igraph/rigraph/issues/269
  M <- Matrix::sparseMatrix(i = c(1, 3), j = c(3, 4), dims = c(5, 5))
  g <- graph_from_adjacency_matrix(M)
  M <- Matrix::sparseMatrix(i = c(1, 3), j = c(3, 4), dims = c(5, 5), x = 1)
  expect_equal(g[], M)
})


test_that("weighted graph_from_adjacency_matrix() works on integer matrices", {
  skip_if(getRversion() <= "4.1.3")
  data <- matrix(c(0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 2, 0, 1, 0, 0), 4)
  g <- graph_from_adjacency_matrix(data, weighted = TRUE)
  expect_equal(as.matrix(g[]), data)
})

test_that("sparse/dense matrices no loops works", {
  skip_if_not_installed("Matrix", minimum_version = "1.6.0")
  A <- diag(1, 5)
  A[1, 2] <- 1
  g <- graph_from_adjacency_matrix(A, loops = "none")
  expect_ecount(g, 1)
  expect_equal(get_edge_ids(g, c(1, 2)), 1)

  A <- as(A, "dgCMatrix")
  g <- graph_from_adjacency_matrix(A, loops = "none")
  expect_ecount(g, 1)
  expect_equal(get_edge_ids(g, c(1, 2)), 1)
})

test_that("sparse/dense matrices multiple works", {
  skip_if_not_installed("Matrix", minimum_version = "1.6.0")
  A <- matrix(0, 5, 5)
  A[1, 2] <- 3
  g <- graph_from_adjacency_matrix(A, loops = "none", weighted = FALSE)
  expect_ecount(g, 3)
  expect_equal(as_edgelist(g), matrix(c(1, 2), 3, 2, byrow = TRUE))

  A <- as(A, "dgCMatrix")
  g <- graph_from_adjacency_matrix(A, loops = "none")
  expect_ecount(g, 3)
  expect_equal(as_edgelist(g), matrix(c(1, 2), 3, 2, byrow = TRUE))
})

test_that("sparse/dense matrices min/max/plus", {
  skip_if_not_installed("Matrix", minimum_version = "1.6.0")
  A <- matrix(0, 5, 5)
  A[1, 2] <- 3
  A[2, 1] <- 2
  g <- graph_from_adjacency_matrix(
    A,
    loops = "none",
    mode = "max",
    weighted = TRUE
  )
  expect_equal(E(g)$weight[1], 3)

  g <- graph_from_adjacency_matrix(
    A,
    loops = "none",
    mode = "min",
    weighted = TRUE
  )
  expect_equal(E(g)$weight[1], 2)

  g <- graph_from_adjacency_matrix(
    A,
    loops = "none",
    mode = "plus",
    weighted = TRUE
  )
  expect_equal(E(g)$weight[1], 5)

  A <- as(A, "dgCMatrix")
  g <- graph_from_adjacency_matrix(
    A,
    loops = "none",
    mode = "max",
    weighted = TRUE
  )
  expect_equal(E(g)$weight[1], 3)

  g <- graph_from_adjacency_matrix(
    A,
    loops = "none",
    mode = "min",
    weighted = TRUE
  )
  expect_equal(E(g)$weight[1], 2)

  g <- graph_from_adjacency_matrix(
    A,
    loops = "none",
    mode = "plus",
    weighted = TRUE
  )
  expect_equal(E(g)$weight[1], 5)
})

test_that("graph_from_adjacency_matrix errors for NAs", {
  A <- matrix(c(1, 1, NA, 1), 2, 2)
  expect_snapshot_igraph_error(graph_from_adjacency_matrix(A))
})

test_that("graph_from_adjacency_matrix handles add.colnames and add.rownames = FALSE correctly", {
  # Create test matrix with row and column names
  M <- matrix(c(0, 1, 1, 0), nrow = 2, ncol = 2)
  rownames(M) <- c("A", "B")
  colnames(M) <- c("X", "Y")

  # Test default behavior (should add names)
  g_default <- graph_from_adjacency_matrix(M)
  expect_equal(V(g_default)$name, c("X", "Y"))

  # Test add.colnames = FALSE (should not add column names)
  g_no_colnames <- graph_from_adjacency_matrix(M, add_colnames = FALSE)
  expect_null(V(g_no_colnames)$name)

  # Test add.rownames = FALSE (should not add row names)
  g_no_rownames <- graph_from_adjacency_matrix(
    M,
    add_colnames = NA,
    add_rownames = FALSE
  )
  expect_null(V(g_no_rownames)$name)

  # Test both FALSE
  g_no_names <- graph_from_adjacency_matrix(
    M,
    add_colnames = FALSE,
    add_rownames = FALSE
  )
  expect_null(V(g_no_names)$name)

  # Test with custom attribute names and FALSE values
  g_col_false <- graph_from_adjacency_matrix(
    M,
    add_colnames = FALSE,
    add_rownames = "vertex_id"
  )
  expect_equal(V(g_col_false)$vertex_id, c("A", "B"))
  expect_null(V(g_col_false)$name)

  g_row_false <- graph_from_adjacency_matrix(
    M,
    add_colnames = "vertex_name",
    add_rownames = FALSE
  )
  expect_equal(V(g_row_false)$vertex_name, c("X", "Y"))
  expect_null(V(g_row_false)$name)

  # Test matrix without names and FALSE parameters
  M_no_names <- matrix(c(0, 1, 1, 0), nrow = 2, ncol = 2)
  g_no_names_matrix <- graph_from_adjacency_matrix(
    M_no_names,
    add_colnames = FALSE,
    add_rownames = FALSE
  )
  expect_null(V(g_no_names_matrix)$name)

  # Test that FALSE is equivalent to NA behavior
  g_na_col <- graph_from_adjacency_matrix(M, add_colnames = NA)
  g_false_col <- graph_from_adjacency_matrix(M, add_colnames = FALSE)
  expect_equal(vertex_attr_names(g_na_col), vertex_attr_names(g_false_col))

  g_na_row <- graph_from_adjacency_matrix(M, add_rownames = NA)
  g_false_row <- graph_from_adjacency_matrix(M, add_rownames = FALSE)
  expect_equal(vertex_attr_names(g_na_row), vertex_attr_names(g_false_row))
})

test_that("graph_from_adjacency Na check for upper/lower", {
  igraph_local_seed(42)
  x <- matrix(runif(100), ncol=10, nrow=10)
  x[lower.tri(x)] <- NA
  expect_no_error(
    graph_from_adjacency_matrix(
      x,
      mode = "upper",
      weighted = TRUE,
      loops = "none"
    )
  )

  x <- matrix(runif(100), ncol=10, nrow=10)
  x[upper.tri(x)] <- NA
  expect_no_error(
    graph_from_adjacency_matrix(
      x,
      mode = "lower",
      weighted = TRUE,
      loops = "none"
    )
  )
})

test_that("graph_from_adjacency NA check for upper/lower with sparse matrices", {
  # Sparse matrix with NA only in upper triangle: mode="upper" should error,
  # mode="lower" should succeed
  sp <- Matrix::sparseMatrix(
    i = c(1, 2, 1),
    j = c(2, 1, 1),
    x = c(NA_real_, 1, 1),
    dims = c(3, 3)
  )
  expect_error(
    graph_from_adjacency_matrix(sp, mode = "upper", weighted = TRUE),
    "contains NAs"
  )
  expect_no_error(
    graph_from_adjacency_matrix(sp, mode = "lower", weighted = TRUE)
  )

  # Sparse matrix with NA only in lower triangle: mode="lower" should error,
  # mode="upper" should succeed
  sp2 <- Matrix::sparseMatrix(
    i = c(2, 1, 1),
    j = c(1, 2, 1),
    x = c(NA_real_, 1, 1),
    dims = c(3, 3)
  )
  expect_error(
    graph_from_adjacency_matrix(sp2, mode = "lower", weighted = TRUE),
    "contains NAs"
  )
  expect_no_error(
    graph_from_adjacency_matrix(sp2, mode = "upper", weighted = TRUE)
  )
})

# ---- ellipsis migration: argument coverage ----------------------------

test_that("graph_from_adjacency_matrix() recovers positional mode with a deprecation", {
  # All tail arguments are already exercised by name elsewhere in this file,
  # so only the legacy positional path is covered here.
  M <- rbind(c(0, 1, 2), c(1, 2, 0), c(2, 0, 0))

  lifecycle::expect_deprecated(
    res <- graph_from_adjacency_matrix(M, "undirected", loops = "twice")
  )
  expect_identical_graphs(
    res,
    graph_from_adjacency_matrix(M, mode = "undirected", loops = "twice")
  )
  expect_false(is_directed(res))
})

test_that("from_adjacency() covers tail args by name and recovers positional calls", {
  M <- rbind(c(0, 1, 2), c(1, 2, 0), c(2, 0, 0))
  rownames(M) <- c("r1", "r2", "r3")
  colnames(M) <- c("c1", "c2", "c3")

  g_spec <- make_(from_adjacency(
    M,
    mode = "undirected",
    weighted = TRUE,
    loops = "none",
    add_colnames = "col_code",
    add_rownames = "row_code"
  ))
  g_direct <- graph_from_adjacency_matrix(
    M,
    mode = "undirected",
    weighted = TRUE,
    loops = "none",
    add_colnames = "col_code",
    add_rownames = "row_code"
  )
  expect_identical_graphs(g_spec, g_direct)
  # loops = "none" drops the loop on vertex 2.
  expect_ecount(g_spec, 2)
  expect_identical(sort(E(g_spec)$weight), c(1, 2))
  expect_identical(V(g_spec)$col_code, c("c1", "c2", "c3"))
  expect_identical(V(g_spec)$row_code, c("r1", "r2", "r3"))

  lifecycle::expect_deprecated(
    spec_legacy <- from_adjacency(M, "undirected", loops = "twice")
  )
  expect_identical_graphs(
    make_(spec_legacy),
    make_(from_adjacency(M, mode = "undirected", loops = "twice"))
  )
})

test_that("graph_from_adjacency_matrix() recovers the legacy dotted names", {
  m <- matrix(c(0, 1, 1, 0), 2, dimnames = list(c("a", "b"), c("x", "y")))
  expect_legacy_arg(
    graph_from_adjacency_matrix,
    list(m),
    "add.colnames",
    "add_colnames",
    "cn"
  )
  expect_legacy_arg(
    graph_from_adjacency_matrix,
    list(m),
    "add.rownames",
    "add_rownames",
    "rn"
  )
  expect_legacy_arg(
    function(...) sample_(from_adjacency(...)),
    list(m),
    "add.rownames",
    "add_rownames",
    "rn"
  )
})

# upstream igraph@1881ab431: builds the edges of a directed adjacency matrix
# column by column, so they no longer come row by row; that pin is replaced by
# the next.

test_that("graph_from_adjacency_matrix() creates edges column by column", {
  # Pins the edge order of the C core for directed input.
  m <- matrix(c(0, 1, 1, 1, 0, 1, 0, 0, 0), 3)
  g <- graph_from_adjacency_matrix(m)
  expect_equal(as_edgelist(g), rbind(c(2, 1), c(3, 1), c(1, 2), c(3, 2)))
})

test_that("unweighted sparse adjacency ignores explicitly stored zeros", {
  A <- Matrix::sparseMatrix(
    i = c(1, 2, 1, 3),
    j = c(2, 1, 3, 1),
    x = c(1, 1, 0, 0),
    dims = c(3, 3)
  )

  g <- graph_from_adjacency_matrix(A, mode = "undirected", loops = "none")

  expect_equal(vcount(g), 3)
  expect_equal(ecount(g), 1)
  expect_true(are_adjacent(g, 1, 2))
})

test_that("graph_from_adjacency_matrix() gives the same graph for sparse and dense input", {
  skip_if_not_installed("Matrix")
  # Loops, parallel edges and an asymmetric part; symmetric input as well,
  # which `Matrix::Matrix()` stores as one triangle in a `dsCMatrix`
  mats <- list(
    matrix(c(2, 1, 0, 1, 0, 1, 0, 1, 0), 3),
    matrix(c(1, 2, 0, 0, 0, 3, 1, 0, 1), 3),
    matrix(3, 1, 1)
  )
  modes <- c("directed", "undirected", "max", "min", "upper", "lower", "plus")
  canonical <- function(g) {
    el <- as_edgelist(g)
    if (!is_directed(g)) {
      el <- cbind(pmin(el[, 1], el[, 2]), pmax(el[, 1], el[, 2]))
    }
    w <- if (is_weighted(g)) E(g)$weight else rep(1, ecount(g))
    o <- order(el[, 1], el[, 2], w)
    list(directed = is_directed(g), el = el[o, , drop = FALSE], w = w[o])
  }
  for (A in mats) {
    for (mode in modes) {
      if (mode == "undirected" && !isSymmetric(A)) {
        next
      }
      for (weighted in list(NULL, TRUE)) {
        for (loops in c("once", "none")) {
          dense <- graph_from_adjacency_matrix(
            A,
            mode = mode,
            weighted = weighted,
            loops = loops
          )
          sparse <- graph_from_adjacency_matrix(
            Matrix::Matrix(A, sparse = TRUE),
            mode = mode,
            weighted = weighted,
            loops = loops
          )
          expect_equal(canonical(sparse), canonical(dense))
        }
      }
    }
  }
})

test_that("graph_from_adjacency_matrix() reads the diagonal as twice the loops by default", {
  A <- matrix(c(2, 1, 0, 1, 0, 1, 0, 1, 4), 3)
  for (adjmatrix in list(A, Matrix::Matrix(A, sparse = TRUE))) {
    for (mode in c("undirected", "max", "min")) {
      g <- graph_from_adjacency_matrix(adjmatrix, mode = mode, loops = "twice")
      expect_equal(count_loops(g), 3)
      expect_equal(degree(g), rowSums(A))
      expect_equal(
        count_loops(graph_from_adjacency_matrix(
          adjmatrix,
          mode = mode,
          loops = "once"
        )),
        6
      )
      expect_equal(
        count_loops(graph_from_adjacency_matrix(
          adjmatrix,
          mode = mode,
          loops = "none"
        )),
        0
      )
    }
    # The triangle modes and "directed" read the diagonal as the loops
    for (mode in c("upper", "lower", "directed")) {
      g <- graph_from_adjacency_matrix(adjmatrix, mode = mode, loops = "twice")
      expect_equal(count_loops(g), 6)
    }
    # "plus" reads the diagonal of A + t(A), which counts each loop twice
    g <- graph_from_adjacency_matrix(adjmatrix, mode = "plus", loops = "twice")
    expect_equal(count_loops(g), 6)

    w <- graph_from_adjacency_matrix(
      adjmatrix,
      mode = "undirected",
      weighted = TRUE,
      loops = "twice"
    )
    expect_equal(E(w)$weight[which_loop(w)], c(1, 2))
    expect_equal(strength(w), rowSums(A))
  }

  expect_snapshot_error(
    graph_from_adjacency_matrix(
      matrix(c(1, 1, 1, 0), 2),
      mode = "undirected",
      loops = "twice"
    )
  )
  # A weighted loop gets half the diagonal entry
  expect_no_error(
    graph_from_adjacency_matrix(
      matrix(c(1, 1, 1, 0), 2),
      mode = "undirected",
      weighted = TRUE,
      loops = "twice"
    )
  )
})

test_that("graph_from_adjacency_matrix() warns about the new default only when it matters", {
  rlang::local_options(rlib_warning_verbosity = "verbose")
  A <- matrix(c(2, 1, 1, 0), 2)
  expect_snapshot(g <- graph_from_adjacency_matrix(A, mode = "undirected"))
  expect_equal(count_loops(g), 1)

  expect_no_warning(graph_from_adjacency_matrix(A, mode = "upper"))
  expect_no_warning(graph_from_adjacency_matrix(A, mode = "directed"))
  expect_no_warning(graph_from_adjacency_matrix(
    A,
    mode = "undirected",
    loops = "twice"
  ))
  expect_no_warning(graph_from_adjacency_matrix(
    matrix(c(0, 1, 1, 0), 2),
    mode = "undirected"
  ))

  # from_adjacency() passes `loops` on only when it is given
  expect_warning(
    g <- make_(from_adjacency(A, mode = "undirected")),
    "counts a loop of an undirected graph twice"
  )
  expect_equal(count_loops(g), 1)
  expect_no_warning(make_(from_adjacency(
    A,
    mode = "undirected",
    loops = "once"
  )))
})

test_that("graph_from_adjacency_matrix(diag = ) is a silent alias of `loops`", {
  # `diag` lets code written for igraph 2.x and 3.0.0 alike keep the old
  # reading of the diagonal, so it does not warn in 3.0.0.
  rlang::local_options(lifecycle_verbosity = "warning")
  A <- matrix(c(2, 1, 1, 0), 2)
  expect_no_warning(
    g <- graph_from_adjacency_matrix(A, mode = "undirected", diag = TRUE)
  )
  expect_equal(count_loops(g), 2)
  expect_no_warning(
    g <- graph_from_adjacency_matrix(A, mode = "undirected", diag = FALSE)
  )
  expect_equal(count_loops(g), 0)
  expect_no_warning(
    g <- make_(from_adjacency(A, mode = "undirected", diag = TRUE))
  )
  expect_equal(count_loops(g), 2)

  expect_snapshot_error(
    graph_from_adjacency_matrix(A, diag = TRUE, loops = "once")
  )
})

test_that("graph_from_adjacency_matrix() reports a non-square matrix before its diagonal", {
  m <- matrix(c(1, 0, 0, 1, 0, 0), 2)
  expect_error(
    graph_from_adjacency_matrix(m, mode = "undirected"),
    "must be square"
  )
  expect_error(
    graph_from_adjacency_matrix(
      Matrix::Matrix(m, sparse = TRUE),
      mode = "undirected"
    ),
    "must be square"
  )
})

test_that("graph_from_adjacency_matrix(add_rownames = NULL) works without row names", {
  m <- matrix(c(0, 1, 1, 0), 2)
  colnames(m) <- c("a", "b")
  g <- graph_from_adjacency_matrix(m, mode = "directed", add_rownames = NULL)
  expect_equal(V(g)$name, c("a", "b"))

  m2 <- matrix(c(0, 1, 1, 0), 2)
  g2 <- graph_from_adjacency_matrix(m2, mode = "directed", add_rownames = NULL)
  expect_null(V(g2)$name)
})

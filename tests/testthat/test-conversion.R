test_that("as_directed works", {
  igraph_local_seed(42)
  gnp_undirected <- sample_gnp(100, 2 / 100)
  gnp_mutual <- as_directed(gnp_undirected, mode = "mutual")
  expect_equal(
    degree(gnp_undirected, mode = "all"),
    degree(gnp_mutual, mode = "all") / 2
  )
  expect_isomorphic(gnp_undirected, as_undirected(gnp_mutual))

  gnp_arbitrary <- as_directed(gnp_undirected, mode = "arbitrary")
  expect_equal(
    degree(gnp_undirected, mode = "all"),
    degree(gnp_arbitrary, mode = "all")
  )
  expect_isomorphic(gnp_undirected, as_undirected(gnp_arbitrary))

  gnp_random <- as_directed(gnp_undirected, mode = "random")
  expect_equal(
    degree(gnp_undirected, mode = "all"),
    degree(gnp_random, mode = "all")
  )
  expect_isomorphic(gnp_undirected, as_undirected(gnp_random))

  gnp_acyclic <- as_directed(gnp_undirected, mode = "acyclic")
  expect_equal(
    degree(gnp_undirected, mode = "all"),
    degree(gnp_acyclic, mode = "all")
  )
  expect_isomorphic(gnp_undirected, as_undirected(gnp_acyclic))
})

test_that("as_directed keeps attributes", {
  g <- graph_from_literal(A - B - C, D - A, E)
  g$name <- "Small graph"
  g_mutual <- as_directed(g, mode = "mutual")
  expect_equal(g_mutual$name, g$name)
  expect_equal(V(g_mutual)$name, V(g)$name)

  g_arbitrary <- as_directed(g, mode = "arbitrary")
  expect_equal(g_arbitrary$name, g$name)
  expect_equal(V(g_arbitrary)$name, V(g)$name)

  E(g)$weight <- seq_len(ecount(g))
  g_mutual <- as_directed(g, mode = "mutual")
  df_mutual <- as_data_frame(g_mutual)
  expect_equal(
    df_mutual[order(df_mutual[, 1], df_mutual[, 2]), ]$weight,
    c(1, 3, 1, 2, 2, 3)
  )

  g_arbitrary <- as_directed(g, mode = "arbitrary")
  df_arbitrary <- as_data_frame(g_arbitrary)
  expect_equal(
    df_arbitrary[order(df_arbitrary[, 1], df_arbitrary[, 2]), ]$weight,
    c(1, 3, 2)
  )
})

test_that("as.directed() deprecation", {
  rlang::local_options(lifecycle_verbosity = "warning")
  igraph_local_seed(42)
  g <- sample_gnp(100, 2 / 100)
  expect_snapshot_igraph(is_directed(as.directed(g, mode = "mutual")))
})

test_that("as.undirected() deprecation", {
  rlang::local_options(lifecycle_verbosity = "warning")
  igraph_local_seed(42)
  g <- sample_gnp(100, 2 / 100)
  expect_snapshot_igraph(is_directed(as.undirected(g, mode = "collapse")))
})

test_that("as_undirected() keeps attributes", {
  g <- graph_from_literal(A +-+ B, A --+ C, C +-+ D)
  g$name <- "Tiny graph"
  E(g)$weight <- seq_len(ecount(g))

  g_tiny <- as_undirected(g, mode = "collapse")
  df_tiny <- as_data_frame(g_tiny)
  expect_equal(g_tiny$name, g$name)
  expect_equal(df_tiny[order(df_tiny[, 1], df_tiny[, 2]), ]$weight, c(3, 3, 9))

  g_each <- as_undirected(g, mode = "each")
  df_each <- as_data_frame(g_each)
  expect_equal(g_each$name, g$name)
  expect_equal(
    df_each[order(df_each[, 1], df_each[, 2]), ]$weight,
    c(1, 2, 3, 4, 5)
  )

  g_mutual <- as_undirected(g, mode = "mutual")
  df_mutual <- as_data_frame(g_mutual)
  expect_equal(g_mutual$name, g$name)
  expect_equal(
    df_mutual[order(df_mutual[, 1], df_mutual[, 2]), ]$weight,
    c(3, 9)
  )
})

test_that("as_adjacency_matrix() works -- sparse", {
  g <- make_graph(c(1, 2, 2, 1, 2, 2, 3, 3, 3, 3, 3, 4, 4, 2, 4, 2, 4, 2), directed = TRUE)
  basic_adj_matrix <- as_adjacency_matrix(g)
  expect_s4_class(basic_adj_matrix, "dgCMatrix")
  expected_matrix <- matrix(
    c(0, 1, 0, 0, 1, 1, 0, 3, 0, 0, 2, 0, 0, 0, 1, 0),
    nrow = 4L, ncol = 4L
  )
  basic_adj_matrix_dense <- as_unnamed_dense_matrix(basic_adj_matrix)
  expect_equal(basic_adj_matrix_dense, expected_matrix)

  V(g)$name <- letters[1:vcount(g)]
  letter_adj_matrix <- as_adjacency_matrix(g)
  expect_s4_class(letter_adj_matrix, "dgCMatrix")
  expect_setequal(rownames(letter_adj_matrix), letters[1:vcount(g)])
  letter_adj_matrix_dense <- as_unnamed_dense_matrix(letter_adj_matrix)
  expect_equal(basic_adj_matrix_dense, letter_adj_matrix_dense)

  E(g)$weight <- c(1.2, 3.4, 2.7, 5.6, 6.0, 0.1, 6.1, 3.3, 4.3)
  weight_adj_matrix <- as_adjacency_matrix(g, weights = "weight")
  expect_s4_class(weight_adj_matrix, "dgCMatrix")
  expect_equal(
    as.matrix(weight_adj_matrix),
    matrix(
      c(0, 3.4, 0, 0, 1.2, 2.7, 0, 13.7, 0, 0, 11.6, 0, 0, 0, 0.1, 0),
      nrow = 4L,
      ncol = 4L,
      dimnames = list(c("a", "b", "c", "d"), c("a", "b", "c", "d"))
    )
  )
})

test_that("as_adjacency_matrix() works -- sparse + not both", {
  dg <- make_graph(c(1, 2, 2, 1, 2, 2, 3, 3, 3, 3, 3, 4, 4, 2, 4, 2, 4, 2), directed = TRUE)
  g <- as_undirected(dg, mode = "each")

  lower_adj_matrix <- as_adjacency_matrix(g, type = "lower")
  expect_s4_class(lower_adj_matrix, "dgCMatrix")
  lower_expected_matrix <- matrix(
    c(0, 2, 0, 0, 0, 1, 0, 3, 0, 0, 2, 1, 0, 0, 0, 0),
    nrow = 4L, ncol = 4L
  )
  lower_expected_matrix_dense <- as_unnamed_dense_matrix(lower_expected_matrix)
  expect_equal(lower_expected_matrix, lower_expected_matrix_dense)

  upper_adj_matrix <- as_adjacency_matrix(g, type = "upper")
  expect_s4_class(upper_adj_matrix, "dgCMatrix")
  upper_expected_matrix <- matrix(
    c(0, 0, 0, 0, 2, 1, 0, 0, 0, 0, 2, 0, 0, 3, 1, 0),
    nrow = 4L, ncol = 4L
  )
  upper_adj_matrix_dense <- as_unnamed_dense_matrix(upper_adj_matrix)
  expect_equal(upper_adj_matrix_dense, upper_expected_matrix)
})

test_that("as_adjacency_matrix() errors well -- sparse", {
  g <- make_graph(c(1, 2, 2, 1, 2, 2, 3, 3, 3, 3, 3, 4, 4, 2, 4, 2, 4, 2), directed = TRUE)
  expect_snapshot_igraph_error(as_adjacency_matrix(g, weights = "bla"))

  E(g)$bla <- letters[1:ecount(g)]
  expect_snapshot_igraph_error(as_adjacency_matrix(g, weights = "bla"))
})

test_that("as_adjacency_matrix() works -- sparse undirected", {
  dg <- make_graph(c(1, 2, 2, 1, 2, 2, 3, 3, 3, 3, 3, 4, 4, 2, 4, 2, 4, 2), directed = TRUE)
  ug <- as_undirected(dg, mode = "each")
  adj_matrix <- as_adjacency_matrix(ug, loops = "twice")
  expect_s4_class(adj_matrix, "dgCMatrix")

  adj_matrix_dense <- as_unnamed_dense_matrix(adj_matrix)

  expect_equal(
    adj_matrix_dense,
    matrix(
      c(0, 2, 0, 0, 2, 2, 0, 3, 0, 0, 4, 1, 0, 3, 1, 0),
      nrow = 4L,
      ncol = 4L
    )
  )
})

test_that("as_adjacency_matrix() works -- dense", {
  g <- make_graph(c(1, 2, 2, 1, 2, 2, 3, 3, 3, 3, 3, 4, 4, 2, 4, 2, 4, 2), directed = TRUE)

  basic_adj_matrix <- as_adjacency_matrix(g, sparse = FALSE)
  expected_matrix <- matrix(
    c(0, 1, 0, 0, 1, 1, 0, 3, 0, 0, 2, 0, 0, 0, 1, 0),
    nrow = 4L, ncol = 4L
  )
  expect_equal(basic_adj_matrix, expected_matrix)

  V(g)$name <- letters[1:vcount(g)]
  letter_adj_matrix <- as_adjacency_matrix(g, sparse = FALSE)
  expect_true(inherits(letter_adj_matrix, "matrix"))
  expect_setequal(rownames(letter_adj_matrix), letters[1:vcount(g)])
  expect_equal(basic_adj_matrix, unname(letter_adj_matrix))

  E(g)$weight <- c(1.2, 3.4, 2.7, 5.6, 6.0, 0.1, 6.1, 3.3, 4.3)
  weight_adj_matrix <- as_adjacency_matrix(
    g,
    weights = "weight",
    sparse = FALSE
  )
  expect_equal(
    weight_adj_matrix,
    matrix(
      c(0, 3.4, 0, 0, 1.2, 2.7, 0, 13.7, 0, 0, 11.6, 0, 0, 0, 0.1, 0),
      nrow = 4L,
      ncol = 4L,
      dimnames = list(c("a", "b", "c", "d"), c("a", "b", "c", "d"))
    )
  )
})

test_that("as_adjacency_matrix() counts an undirected loop twice by default", {
  # A loop at vertex 1, an edge 1-2, two loops at vertex 3
  g <- make_graph(c(1, 1, 1, 2, 3, 3, 3, 3), directed = FALSE)
  E(g)$weight <- c(5, 3, 1, 2)

  for (sparse in c(TRUE, FALSE)) {
    twice <- as.matrix(as_adjacency_matrix(
      g,
      weights = NA,
      sparse = sparse,
      loops = "twice"
    ))
    expect_equal(diag(twice), c(2, 0, 4))
    expect_equal(rowSums(twice), degree(g))
    expect_equal(
      diag(as.matrix(as_adjacency_matrix(
        g,
        weights = NA,
        sparse = sparse,
        loops = "once"
      ))),
      c(1, 0, 2)
    )
    expect_equal(
      diag(as.matrix(as_adjacency_matrix(
        g,
        weights = NA,
        sparse = sparse,
        loops = "none"
      ))),
      c(0, 0, 0)
    )

    weighted <- as.matrix(as_adjacency_matrix(
      g,
      sparse = sparse,
      loops = "twice"
    ))
    expect_equal(diag(weighted), c(10, 0, 6))
    expect_equal(rowSums(weighted), strength(g))

    # A triangle holds each loop once, so that it plus its transpose is the
    # full matrix
    upper <- as.matrix(as_adjacency_matrix(
      g,
      type = "upper",
      weights = NA,
      sparse = sparse,
      loops = "twice"
    ))
    expect_equal(diag(upper), c(1, 0, 2))
    expect_equal(upper + t(upper), twice)
  }

  # A directed loop is counted once
  dg <- make_graph(c(1, 1, 1, 2), directed = TRUE)
  expect_equal(
    diag(as.matrix(as_adjacency_matrix(dg, sparse = FALSE, loops = "twice"))),
    c(1, 0)
  )
})

test_that("as_adjacency_matrix() warns about the new default only when it matters", {
  rlang::local_options(rlib_warning_verbosity = "verbose")
  g <- make_graph(c(1, 1, 1, 2), directed = FALSE)
  expect_snapshot(res <- as_adjacency_matrix(g, sparse = FALSE))
  expect_equal(diag(res), c(2, 0))

  expect_no_warning(as_adjacency_matrix(g, loops = "twice"))
  expect_no_warning(as_adjacency_matrix(g, type = "upper"))
  expect_no_warning(as_adjacency_matrix(make_ring(3)))
  expect_no_warning(as_adjacency_matrix(make_graph(c(1, 1, 1, 2), directed = TRUE)))
})

test_that("as_adjacency_matrix() and graph_from_adjacency_matrix() round-trip loops", {
  sorted_edges <- function(g) {
    el <- as_edgelist(g)
    el <- cbind(pmin(el[, 1], el[, 2]), pmax(el[, 1], el[, 2]))
    el[order(el[, 1], el[, 2]), ]
  }
  igraph_local_seed(42)
  g <- sample_gnm(8, 30, loops = TRUE)
  g <- add_edges(g, c(1, 1, 1, 1, 2, 3, 2, 3))
  E(g)$weight <- seq_len(ecount(g))
  simple <- simplify(g, remove_loops = FALSE, edge_attr_combine = "sum")

  for (sparse in c(TRUE, FALSE)) {
    for (loops in c("twice", "once")) {
      A <- as_adjacency_matrix(g, weights = NA, sparse = sparse, loops = loops)
      h <- graph_from_adjacency_matrix(A, mode = "undirected", loops = loops)
      expect_equal(sorted_edges(h), sorted_edges(g))

      for (type in c("upper", "lower")) {
        A <- as_adjacency_matrix(
          g,
          type = type,
          weights = NA,
          sparse = sparse,
          loops = loops
        )
        h <- graph_from_adjacency_matrix(A, mode = type, loops = loops)
        expect_equal(sorted_edges(h), sorted_edges(g))
      }

      W <- as_adjacency_matrix(simple, sparse = sparse, loops = loops)
      h <- graph_from_adjacency_matrix(
        W,
        mode = "undirected",
        weighted = TRUE,
        loops = loops
      )
      expect_equal(strength(h), strength(simple))
      expect_equal(sort(E(h)$weight), sort(E(simple)$weight))
    }
  }
})

test_that("as_adjacency_matrix() errors well -- dense", {
  g <- make_graph(c(1, 2, 2, 1, 2, 2, 3, 3, 3, 3, 3, 4, 4, 2, 4, 2, 4, 2), directed = TRUE)
  expect_snapshot_igraph_error(
    as_adjacency_matrix(g, weights = "bla", sparse = FALSE)
  )

  E(g)$bla <- letters[1:ecount(g)]
  expect_snapshot_igraph_error(
    as_adjacency_matrix(g, weights = "bla", sparse = FALSE)
  )
})


test_that("as_adjacency_matrix() works -- dense undirected", {
  dg <- make_graph(c(1, 2, 2, 1, 2, 2, 3, 3, 3, 3, 3, 4, 4, 2, 4, 2, 4, 2), directed = TRUE)
  ug <- as_undirected(dg, mode = "each")
  adj_matrix <- as_adjacency_matrix(ug, sparse = FALSE, loops = "twice")
  dimnames(adj_matrix) <- NULL
  expect_equal(
    adj_matrix,
    matrix(
      c(0, 2, 0, 0, 2, 2, 0, 3, 0, 0, 4, 1, 0, 3, 1, 0),
      nrow = 4L, ncol = 4L
    )
  )

  E(ug)$weight <- c(1.2, 3.4, 2.7, 5.6, 6.0, 0.1, 6.1, 3.3, 4.3)
  weight_adj_matrix <- as_adjacency_matrix(
    ug,
    sparse = FALSE,
    weights = "weight",
    loops = "twice"
  )
  dimnames(weight_adj_matrix) <- NULL
  expect_equal(
    weight_adj_matrix,
    matrix(
      c(0, 4.6, 0, 0, 4.6, 5.4, 0, 13.7, 0, 0, 23.2, 0.1, 0, 13.7, 0.1, 0),
      nrow = 4L,
      ncol = 4L
    )
  )
})

test_that("as_adjacency_matrix() works -- dense + not both", {
  dg <- make_graph(c(1, 2, 2, 1, 2, 2, 3, 3, 3, 3, 3, 4, 4, 2, 4, 2, 4, 2), directed = TRUE)
  g <- as_undirected(dg, mode = "each")
  E(g)$attribute <- c(1.2, 3.4, 2.7, 5.6, 6.0, 0.1, 6.1, 3.3, 4.3)

  lower_adj_matrix <- as_adjacency_matrix(
    g,
    type = "lower",
    sparse = FALSE,
    weights = "attribute"
  )
  dimnames(lower_adj_matrix) <- NULL

  expect_equal(
    lower_adj_matrix,
    matrix(
      c(0, 4.6, 0, 0, 0, 2.7, 0, 13.7, 0, 0, 11.6, 0.1, 0, 0, 0, 0),
      nrow = 4L,
      ncol = 4L
    )
  )

  upper_adj_matrix <- as_adjacency_matrix(
    g,
    type = "upper",
    sparse = FALSE,
    weights = "attribute"
  )
  dimnames(upper_adj_matrix) <- NULL
  expect_equal(
    upper_adj_matrix,
    matrix(
      c(0, 0, 0, 0, 4.6, 2.7, 0, 0, 0, 0, 11.6, 0, 0, 13.7, 0.1, 0),
      nrow = 4L,
      ncol = 4L
    )
  )
})

test_that("as_adjacency_matrix() works -- dense + weights", {
  g <- make_full_graph(5, directed = FALSE)
  E(g)$weight <- 1:10
  mat <- matrix(0, 5, 5)
  mat[lower.tri(mat)] <- 1:10
  mat <- mat + t(mat)
  A <- as_adjacency_matrix(g, weights = "weight", sparse = FALSE)
  expect_equal(as_unnamed_dense_matrix(A), mat)
})

test_that("as_adjacency_matrix() dense + weights agrees with sparse", {
  und <- make_graph(c(1, 1, 1, 2, 1, 2, 2, 3, 3, 3), directed = FALSE)
  V(und)$name <- c("a", "b", "c")
  dir <- make_graph(c(1, 1, 1, 2, 1, 2, 2, 1, 2, 3), directed = TRUE)
  for (g in list(und, dir)) {
    E(g)$weight <- c(1.5, 2, 4, -3, 0.25)
    for (type in c("both", "upper", "lower")) {
      for (loops in c("twice", "once", "none")) {
        expect_identical(
          as_adjacency_matrix(g, type, sparse = FALSE, loops = loops),
          as.matrix(as_adjacency_matrix(g, type, sparse = TRUE, loops = loops))
        )
      }
    }
  }
})

test_that("as_biadjacency_matrix() works -- dense + weights", {
  g <- make_bipartite_graph(c(0, 1, 0, 1, 0, 0), c(1, 2, 2, 3, 3, 4))
  E(g)$weight <- c(2, 4, 6)
  A <- as_biadjacency_matrix(g, weights = "weight", sparse = FALSE)
  mat <- matrix(
    c(2, 4, 0, 0, 0, 6, 0, 0),
    nrow = 4L,
    ncol = 2L,
    dimnames = list(c("1", "3", "5", "6"), c("2", "4"))
  )
  expect_equal(as_unnamed_dense_matrix(A), as_unnamed_dense_matrix(mat))
})

test_that("as_biadjacency_matrix() sums the weights of parallel edges -- dense", {
  g <- make_graph(c(1, 3, 1, 3, 2, 3), directed = FALSE)
  V(g)$type <- c(FALSE, FALSE, TRUE)
  E(g)$weight <- c(1, 2, 5)

  A_dense <- as_biadjacency_matrix(g, sparse = FALSE)
  A_sparse <- as_biadjacency_matrix(g, sparse = TRUE)
  expect_equal(
    A_dense,
    matrix(c(3, 5), ncol = 1, dimnames = list(c("1", "2"), "3"))
  )
  expect_equal(A_dense, as.matrix(A_sparse))
})

test_that("as_biadjacency_matrix() treats all-NA weights alike on both paths", {
  g <- make_graph(c(1, 3, 2, 3), directed = FALSE)
  V(g)$type <- c(FALSE, FALSE, TRUE)
  E(g)$weight <- c(NA_real_, NA_real_)

  A_dense <- as_biadjacency_matrix(g, sparse = FALSE)
  A_sparse <- as_biadjacency_matrix(g, sparse = TRUE)
  expect_equal(A_dense, as.matrix(A_sparse))
  expect_equal(unname(A_dense[, 1]), c(1, 1))
})

test_that("as_biadjacency_matrix() handles a non-bipartite edge with weights -- dense", {
  g <- make_graph(c(1, 2, 2, 3), directed = FALSE)
  V(g)$type <- c(FALSE, FALSE, TRUE)
  E(g)$weight <- 7:8

  # Like the unweighted dense matrix, the edge within a partition is ignored.
  expect_warning(
    A <- as_biadjacency_matrix(g, sparse = FALSE),
    "ignored"
  )
  expect_equal(
    A,
    matrix(c(0, 8), ncol = 1, dimnames = list(c("1", "2"), "3"))
  )
  expect_warning(
    as_biadjacency_matrix(g, weights = NA, sparse = FALSE),
    "ignored"
  )
  expect_error(
    as_biadjacency_matrix(g, sparse = TRUE),
    "not a bipartite graph"
  )
})

# --- weights parameter: the four input modes -------------------------------

test_that("as_adjacency_matrix() picks up `weight` attribute by default", {
  g <- make_full_graph(4, directed = FALSE)
  E(g)$weight <- c(1, 2, 3, 4, 5, 6)
  expected <- as_adjacency_matrix(g, weights = "weight", sparse = FALSE)
  expect_equal(as_adjacency_matrix(g, sparse = FALSE), expected)
  expect_equal(
    as.matrix(as_adjacency_matrix(g, sparse = TRUE)),
    as.matrix(expected)
  )
})

test_that("as_adjacency_matrix() weights = NA returns unweighted matrix", {
  g <- make_full_graph(4, directed = FALSE)
  E(g)$weight <- c(1, 2, 3, 4, 5, 6)
  plain <- matrix(1, 4, 4)
  diag(plain) <- 0
  expect_equal(
    as_adjacency_matrix(g, weights = NA, sparse = FALSE),
    plain
  )
  expect_equal(
    as.matrix(as_adjacency_matrix(g, weights = NA, sparse = TRUE)),
    plain
  )
})

test_that("as_adjacency_matrix() accepts a numeric weights vector", {
  g <- make_full_graph(4, directed = FALSE)
  w <- c(10, 20, 30, 40, 50, 60)
  A_dense <- as_adjacency_matrix(g, weights = w, sparse = FALSE)
  A_sparse <- as_adjacency_matrix(g, weights = w, sparse = TRUE)
  expect_equal(A_dense, as.matrix(A_sparse))
  # the weights should appear somewhere in the matrix
  expect_setequal(setdiff(unique(as.vector(A_dense)), 0), w)
})

test_that("as_adjacency_matrix() weights = character names an edge attribute", {
  g <- make_full_graph(4, directed = FALSE)
  E(g)$myweight <- c(7, 8, 9, 10, 11, 12)
  expect_equal(
    as_adjacency_matrix(g, weights = "myweight", sparse = FALSE),
    as_adjacency_matrix(g, weights = c(7, 8, 9, 10, 11, 12), sparse = FALSE)
  )
})

test_that("as_adjacency_matrix() errors on wrong-length weights vector", {
  g <- make_full_graph(4, directed = FALSE)
  expect_snapshot_igraph_error(
    as_adjacency_matrix(g, weights = c(1, 2, 3), sparse = FALSE)
  )
  expect_snapshot_igraph_error(
    as_adjacency_matrix(g, weights = c(1, 2, 3), sparse = TRUE)
  )
})

test_that("as_adjacency_matrix() errors on non-numeric weights", {
  g <- make_full_graph(4, directed = FALSE)
  expect_snapshot_igraph_error(
    as_adjacency_matrix(g, weights = list(1, 2, 3, 4, 5, 6))
  )
})

test_that("as_adjacency_matrix(attr =) is deprecated but still works", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_full_graph(4, directed = FALSE)
  E(g)$weight <- 1:6
  expected <- as_adjacency_matrix(g, weights = "weight", sparse = FALSE)
  expect_snapshot_igraph(
    A <- as_adjacency_matrix(g, attr = "weight", sparse = FALSE)
  )
  expect_equal(A, expected)
})

test_that("as_adjacency_matrix(attr = NULL) still means unweighted", {
  # `attr = NULL` was the documented spelling of "give me a plain 0/1 matrix";
  # `weights = NULL` means the opposite, "use the weight attribute if there is
  # one". Translating one into the other inverted every call that spelled it
  # out -- silently, since the graph having a `weight` attribute is exactly the
  # case where the caller bothers to ask for an unweighted matrix.
  rlang::local_options(lifecycle_verbosity = "quiet")
  g <- make_graph(c(1, 2, 2, 3), directed = FALSE)
  E(g)$weight <- c(0.5, 0.7)

  expect_equal(
    as_adjacency_matrix(g, attr = NULL, sparse = FALSE),
    as_adjacency_matrix(g, weights = NA, sparse = FALSE)
  )
  expect_true(all(as_adjacency_matrix(g, attr = NULL, sparse = FALSE) %in% 0:1))

  # And the other spellings keep their meanings.
  expect_equal(
    as_adjacency_matrix(g, attr = "weight", sparse = FALSE),
    as_adjacency_matrix(g, weights = "weight", sparse = FALSE)
  )
})

test_that("as_biadjacency_matrix(attr = NULL) still means unweighted", {
  # Same translation, same shared helper -- the second caller of it.
  rlang::local_options(lifecycle_verbosity = "quiet")
  g <- make_bipartite_graph(c(0, 1, 0, 1), c(1, 2, 3, 4))
  E(g)$weight <- c(0.5, 0.7)

  expect_equal(
    as_biadjacency_matrix(g, attr = NULL, sparse = FALSE),
    as_biadjacency_matrix(g, weights = NA, sparse = FALSE)
  )
  expect_true(
    all(as_biadjacency_matrix(g, attr = NULL, sparse = FALSE) %in% 0:1)
  )
})

test_that("the `attr` deprecation warning spells out the NULL translation", {
  # Following the bare "use `weights` instead" advice literally would turn
  # `attr = NULL` into `weights = NULL`, which means the opposite thing. The
  # extra line is only there for the `NULL` case, so both are snapshotted.
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_graph(c(1, 2, 2, 3), directed = FALSE)
  E(g)$weight <- c(0.5, 0.7)

  expect_snapshot_igraph(
    A <- as_adjacency_matrix(g, attr = NULL, sparse = FALSE)
  )
  expect_snapshot_igraph(
    B <- as_adjacency_matrix(g, attr = "weight", sparse = FALSE)
  )
})

test_that("as_adjacency_matrix() wires up legacy `attr` recovery", {
  # The generic recovery machinery (messages, errors, abbreviations) is tested
  # exhaustively in test-migration-fixture.R; here we only confirm the block is
  # wired into this function: a legacy positional `attr` routes to `weights`
  # with a deprecation, and an unknown named arg still errors.
  g <- make_full_graph(4, directed = FALSE)
  E(g)$weight <- 1:6
  expected <- as_adjacency_matrix(g, weights = "weight", sparse = FALSE)
  lifecycle::expect_deprecated(
    A <- as_adjacency_matrix(g, "both", "weight", sparse = FALSE)
  )
  expect_equal(A, expected)
  expect_error(as_adjacency_matrix(g, "both", foo = "weight"))
})

test_that("as_adjacency_matrix() dense/sparse parity for arbitrary weights", {
  g <- make_ring(6, directed = TRUE)
  w <- c(0.5, 1.5, 2.5, 3.5, 4.5, 5.5)
  for (type in c("both", "upper", "lower")) {
    A_dense <- as_adjacency_matrix(g, weights = w, type = type, sparse = FALSE)
    A_sparse <- as_adjacency_matrix(g, weights = w, type = type, sparse = TRUE)
    expect_equal(A_dense, as.matrix(A_sparse), info = type)
  }
})

# --- as_biadjacency_matrix() weights modes ---------------------------------

test_that("as_biadjacency_matrix() picks up `weight` attribute by default", {
  g <- make_bipartite_graph(c(0, 1, 0, 1, 0, 0), c(1, 2, 2, 3, 3, 4))
  E(g)$weight <- c(2, 4, 6)
  expected <- as_biadjacency_matrix(g, weights = "weight", sparse = FALSE)
  expect_equal(as_biadjacency_matrix(g, sparse = FALSE), expected)
  expect_equal(
    as.matrix(as_biadjacency_matrix(g, sparse = TRUE)),
    as.matrix(expected)
  )
})

test_that("as_biadjacency_matrix() weights = NA returns unweighted matrix", {
  g <- make_bipartite_graph(c(0, 1, 0, 1, 0, 0), c(1, 2, 2, 3, 3, 4))
  E(g)$weight <- c(2, 4, 6)
  unwt <- as_biadjacency_matrix(g, weights = NA, sparse = FALSE)
  # plain biadjacency contains only 0 and 1
  expect_true(all(unwt %in% c(0, 1)))
})

test_that("as_biadjacency_matrix() accepts a numeric weights vector", {
  g <- make_bipartite_graph(c(0, 1, 0, 1, 0, 0), c(1, 2, 2, 3, 3, 4))
  w <- c(9, 99, 999)
  A_dense <- as_biadjacency_matrix(g, weights = w, sparse = FALSE)
  A_sparse <- as_biadjacency_matrix(g, weights = w, sparse = TRUE)
  expect_equal(A_dense, as.matrix(A_sparse))
  expect_setequal(setdiff(unique(as.vector(A_dense)), 0), w)
})

test_that("as_biadjacency_matrix(attr =) is deprecated but still works", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_bipartite_graph(c(0, 1, 0, 1, 0, 0), c(1, 2, 2, 3, 3, 4))
  E(g)$weight <- c(2, 4, 6)
  expected <- as_biadjacency_matrix(g, weights = "weight", sparse = FALSE)
  expect_snapshot_igraph(
    A <- as_biadjacency_matrix(g, attr = "weight", sparse = FALSE)
  )
  expect_equal(A, expected)
})

test_that("as_biadjacency_matrix() wires up legacy `attr` recovery", {
  # See test-migration-fixture.R for exhaustive recovery coverage; this just
  # confirms the block is wired into this function.
  g <- make_bipartite_graph(c(0, 1, 0, 1, 0, 0), c(1, 2, 2, 3, 3, 4))
  E(g)$weight <- c(2, 4, 6)
  expected <- as_biadjacency_matrix(g, weights = "weight", sparse = FALSE)
  lifecycle::expect_deprecated(
    A <- as_biadjacency_matrix(g, NULL, "weight", sparse = FALSE)
  )
  expect_equal(A, expected)
  expect_error(as_biadjacency_matrix(g, NULL, foo = "weight"))
})

test_that("as_adj works", {
  igraph_local_seed(42)
  g <- sample_gnp(50, 1 / 50)
  A <- as_adjacency_matrix(g, sparse = FALSE)
  g2 <- graph_from_adjacency_matrix(A, mode = "undirected")
  expect_isomorphic(g, g2)

  A <- as_adjacency_matrix(g, sparse = TRUE)
  g2 <- graph_from_adjacency_matrix(A, mode = "undirected")
  expect_isomorphic(g, g2)

  g <- sample_gnp(50, 2 / 50, directed = TRUE)
  A <- as_adjacency_matrix(g, sparse = FALSE)
  g2 <- graph_from_adjacency_matrix(A)
  expect_isomorphic(g, g2)

  A <- as_adjacency_matrix(g, sparse = TRUE)
  g2 <- graph_from_adjacency_matrix(A)
  expect_isomorphic(g, g2)
})

test_that("as_adj_list works", {
  igraph_local_seed(42)
  g <- sample_gnp(50, 2 / 50)
  adj_list <- as_adj_list(g)
  expect_s3_class(adj_list[[1]], "igraph.vs")
  g_same <- graph_from_adj_list(adj_list, mode = "all")
  expect_isomorphic(g, g_same)
  expect_isomorphic(
    g,
    g_same,
    algorithm = "vf2",
    vertex.color1 = seq_len(vcount(g)),
    vertex.color2 = seq_len(vcount(g_same))
  )

  adj_el_list <- as_adj_edge_list(g)
  expect_s3_class(adj_el_list[[1]], "igraph.es")
  for (i in seq_len(vcount(g))) {
    incident_to_i <- E(g)[.inc(i)]
    expect_equal(
      length(incident_to_i),
      length(adj_el_list[[i]]),
      ignore_attr = TRUE
    )
    expect_equal(
      sort(adj_el_list[[i]]),
      sort(incident_to_i),
      ignore_attr = TRUE
    )
  }

  g <- sample_gnp(50, 4 / 50, directed = TRUE)
  adj_el_list_out <- as_adj_edge_list(g, mode = "out")
  for (i in seq_len(vcount(g))) {
    incident_to_i <- E(g)[.from(i)]
    expect_equal(
      length(incident_to_i),
      length(adj_el_list_out[[i]]),
      ignore_attr = TRUE
    )
    expect_equal(
      sort(adj_el_list_out[[i]]),
      sort(incident_to_i),
      ignore_attr = TRUE
    )
  }

  adj_el_list_in <- as_adj_edge_list(g, mode = "in")
  for (i in seq_len(vcount(g))) {
    incident_to_i <- E(g)[.to(i)]
    expect_equal(
      length(incident_to_i),
      length(adj_el_list_in[[i]]),
      ignore_attr = TRUE
    )
    expect_equal(
      sort(adj_el_list_in[[i]]),
      sort(incident_to_i),
      ignore_attr = TRUE
    )
  }
})

test_that("as_adj_list works when return.vs.es is FALSE", {
  igraph_local_seed(42)
  on.exit(try(igraph_options(old)), add = TRUE)
  old <- igraph_options(return.vs.es = FALSE)

  g <- sample_gnp(50, 2 / 50)
  adj_list <- as_adj_list(g)
  expect_s3_class(adj_list[[1]], NA)
  g2 <- graph_from_adj_list(adj_list, mode = "all")
  expect_isomorphic(g, g2)
  expect_isomorphic(
    g,
    g2,
    algorithm = "vf2",
    vertex.color1 = 1:vcount(g),
    vertex.color2 = 1:vcount(g2)
  )

  adj_el_list <- as_adj_edge_list(g)
  expect_s3_class(adj_el_list[[1]], NA)
  for (i in seq_len(vcount(g))) {
    incident_to_i <- E(g)[.inc(i)]
    expect_equal(
      length(incident_to_i),
      length(adj_el_list[[i]]),
      ignore_attr = TRUE
    )
    expect_equal(
      sort(adj_el_list[[i]]),
      sort(incident_to_i),
      ignore_attr = TRUE
    )
  }

  g <- sample_gnp(50, 4 / 50, directed = TRUE)
  adj_el_list_out <- as_adj_edge_list(g, mode = "out")
  for (i in seq_len(vcount(g))) {
    incident_to_i <- E(g)[.from(i)]
    expect_equal(
      length(incident_to_i),
      length(adj_el_list_out[[i]]),
      ignore_attr = TRUE
    )
    expect_equal(
      sort(adj_el_list_out[[i]]),
      sort(incident_to_i),
      ignore_attr = TRUE
    )
  }

  adj_el_list_in <- as_adj_edge_list(g, mode = "in")
  for (i in seq_len(vcount(g))) {
    incident_to_i <- E(g)[.to(i)]
    expect_equal(
      length(incident_to_i),
      length(adj_el_list_in[[i]]),
      ignore_attr = TRUE
    )
    expect_equal(
      sort(adj_el_list_in[[i]]),
      sort(incident_to_i),
      ignore_attr = TRUE
    )
  }
})

test_that("as_edgelist works", {
  igraph_local_seed(42)
  g <- sample_gnp(100, 3 / 100)
  el <- as_edgelist(g)
  g2 <- make_graph(el, n = vcount(g), dir = FALSE)
  expect_isomorphic(g, g2)
})

test_that("as_edgelist(flat = TRUE) matches the transposed matrix", {
  g <- make_graph(c(1, 2, 2, 3, 3, 4, 4, 5, 5, 1, 2, 4), directed = TRUE)
  flat <- as_edgelist(g, flat = TRUE)
  expect_identical(flat, c(1, 2, 2, 3, 3, 4, 4, 5, 5, 1, 2, 4))
  expect_identical(flat, as.vector(t(as_edgelist(g))))

  V(g)$name <- letters[1:5]
  flat_named <- as_edgelist(g, flat = TRUE)
  expect_identical(flat_named, as.vector(t(as_edgelist(g))))
  expect_identical(
    as_edgelist(g, names = FALSE, flat = TRUE),
    as.vector(t(as_edgelist(g, names = FALSE)))
  )
})

test_that("as_edgelist(flat = TRUE) round-trips through make_graph()", {
  edges <- c(1, 2, 2, 3, 3, 4, 4, 5, 5, 1, 2, 4)

  g_dir <- make_graph(edges, directed = TRUE)
  expect_identical_graphs(
    make_graph(as_edgelist(g_dir, flat = TRUE), directed = TRUE),
    g_dir
  )

  g_undir <- make_graph(edges, directed = FALSE)
  expect_identical_graphs(
    make_graph(as_edgelist(g_undir, flat = TRUE), directed = FALSE),
    g_undir
  )

  g_multi <- make_graph(c(1, 2, 2, 1, 1, 1, 3, 2, 2, 3), directed = FALSE)
  expect_identical_graphs(
    make_graph(as_edgelist(g_multi, flat = TRUE), directed = FALSE),
    g_multi
  )

  g_named <- make_graph(c("a", "b", "b", "c", "c", "a"), directed = TRUE)
  flat_named <- as_edgelist(g_named, flat = TRUE)
  expect_identical(flat_named, c("a", "b", "b", "c", "c", "a"))
  expect_identical_graphs(make_graph(flat_named, directed = TRUE), g_named)

  g_named_undir <- make_graph(c("a", "b", "b", "c", "c", "a"), directed = FALSE)
  expect_identical_graphs(
    make_graph(as_edgelist(g_named_undir, flat = TRUE), directed = FALSE),
    g_named_undir
  )
})

test_that("as_edgelist(flat = TRUE) works on graphs without edges", {
  g <- make_empty_graph(3, directed = TRUE)
  expect_identical(as_edgelist(g, flat = TRUE), numeric(0))
  expect_identical_graphs(
    make_graph(as_edgelist(g, flat = TRUE), n = 3, directed = TRUE),
    g
  )

  V(g)$name <- c("a", "b", "c")
  expect_identical(as_edgelist(g, flat = TRUE), character(0))
  expect_identical(dim(as_edgelist(g)), c(0L, 2L))
})

test_that("as_edgelist() keeps returning a matrix by default", {
  g <- make_graph(c(1, 2, 2, 3), directed = TRUE)
  expect_identical(as_edgelist(g), matrix(c(1, 2, 2, 3), ncol = 2))
})

test_that("as_edgelist() checks `flat`", {
  g <- make_graph(c(1, 2), directed = TRUE)
  expect_snapshot(error = TRUE, {
    as_edgelist(g, flat = NA)
    as_edgelist(g, flat = "yes")
  })
})

test_that("as_biadjacency_matrix() works -- dense", {
  igraph_local_seed(42)
  biadj_mat <- matrix(sample(0:1, 35, replace = TRUE, prob = c(3, 1)), ncol = 5)
  g <- graph_from_biadjacency_matrix(biadj_mat)
  biadj_mat2 <- as_biadjacency_matrix(g)
  expect_equal(biadj_mat, biadj_mat2, ignore_attr = TRUE)
  expect_identical(rownames(biadj_mat2), as.character(1:7))
  expect_identical(colnames(biadj_mat2), as.character(8:12))
})

test_that("as_biadjacency_matrix() works -- dense named", {
  igraph_local_seed(42)
  biadj_mat <- matrix(sample(0:1, 35, replace = TRUE, prob = c(3, 1)), ncol = 5)
  g <- graph_from_biadjacency_matrix(biadj_mat)
  V(g)$name <- letters[seq_along(V(g))]

  expect_true(is_named(g))

  biadj_mat2 <- as_biadjacency_matrix(g)
  expect_equal(biadj_mat, biadj_mat2, ignore_attr = TRUE)
  expect_identical(rownames(biadj_mat2), c("a", "b", "c", "d", "e", "f", "g"))
  expect_identical(colnames(biadj_mat2), c("h", "i", "j", "k", "l"))
})

test_that("as_biadjacency_matrix() works -- sparse", {
  igraph_local_seed(42)
  biadj_mat <- matrix(sample(0:1, 35, replace = TRUE, prob = c(3, 1)), ncol = 5)
  g <- graph_from_biadjacency_matrix(biadj_mat)
  biadj_mat2 <- as_biadjacency_matrix(g, sparse = TRUE)
  expect_equal(as.matrix(biadj_mat2), biadj_mat, ignore_attr = TRUE)
  expect_identical(rownames(biadj_mat2), as.character(1:7))
  expect_identical(colnames(biadj_mat2), as.character(8:12))
})

test_that("graph_from_adj_list works", {
  igraph_local_seed(42)
  g <- sample_gnp(100, 3 / 100)
  adj_list <- as_adj_list(g)
  g2 <- graph_from_adj_list(adj_list, mode = "all")
  expect_isomorphic(g, g2)

  ##

  g <- sample_gnp(100, 3 / 100, directed = TRUE)
  adj_list_out <- as_adj_list(g, mode = "out")
  g2 <- graph_from_adj_list(adj_list_out, mode = "out")
  expect_isomorphic(g, g2)
})

test_that("graph_from_edgelist works", {
  igraph_local_seed(20230115)

  g <- sample_gnp(50, 5 / 50)
  el <- as_edgelist(g)
  g2 <- graph_from_edgelist(el, directed = FALSE)
  expect_isomorphic(g, g2)

  ####

  g <- sample_gnp(50, 5 / 50, directed = TRUE)
  el <- as_edgelist(g)
  g2 <- graph_from_edgelist(el, directed = TRUE)
  expect_isomorphic(g, g2)

  ####

  g <- sample_gnp(26, 5 / 26, directed = TRUE)
  el <- as_edgelist(g)
  n <- letters[1:26]
  names(n) <- 1:26
  mode(el) <- "character"
  el[] <- n[el]
  g2 <- graph_from_edgelist(el, directed = TRUE)
  expect_isomorphic(g, g2)
})

test_that("graphNEL conversion works", {
  skip_if_not_installed("graph")

  set.seed(20250122)

  g <- sample_gnp(100, 5 / 100)
  g_graphnel <- as_graphnel(g)
  g2 <- graph_from_graphnel(g_graphnel)
  gi <- isomorphic(g, g2, algorithm = "vf2")
  expect_true(gi)

  ## Attributes

  V(g)$name <- as.character(vcount(g):1)
  E(g)$weight <- sample(1:10, ecount(g), replace = TRUE)
  g$name <- "Foobar"

  g_graphnel1 <- as_graphnel(g)
  g2 <- graph_from_graphnel(g_graphnel1)
  expect_isomorphic(g, g2)
  expect_equal(V(g)$name, V(g2)$name)

  A <- as_adjacency_matrix(g, weights = "weight", sparse = FALSE)
  A2 <- as_adjacency_matrix(g2, weights = "weight", sparse = FALSE)
  expect_equal(A, A2)
  expect_equal(g$name, g2$name)
})

test_that("graphNEL does not duplicate loop edges", {
  skip_if_not_installed("graph")

  mat <- matrix(c(1, 0.5, 0.5, 0), nrow = 2)
  dimnames(mat) <- list(c("A", "B"), c("A", "B"))

  igr <- graph_from_adjacency_matrix(mat, mode = "undirected", weighted = T)

  grNEL <- as_graphnel(igr)
  expect_equal(graph::edgeL(grNEL)$A$edges, c(1, 2))
})

test_that("as_long_data_frame() works correctly with and without names", {
  expect_snapshot({
    ring <- make_ring(3)
    as_long_data_frame(ring)

    V(ring)$name <- letters[1:3]
    as_long_data_frame(ring)

    V(ring)$score <- LETTERS[1:3]
    as_long_data_frame(ring)

    E(ring)$info <- 3:1
    as_long_data_frame(ring)
  })
})

test_that("graph_from_data_frame works", {
  local_igraph_options(print.full = TRUE)

  actors <- data.frame(
    name = c(
      "Alice", "Bob", "Cecil", "David",
      "Esmeralda"
    ),
    age = c(48, 33, 45, 34, 21),
    gender = c("F", "M", "F", "M", "F"),
    stringsAsFactors = FALSE
  )
  relations <- data.frame(
    from = c(
      "Bob", "Cecil", "Cecil", "David",
      "David", "Esmeralda"
    ),
    to = c(
      "Alice", "Bob", "Alice", "Alice",
      "Bob", "Alice"
    ),
    same.dept = c(FALSE, FALSE, TRUE, FALSE, FALSE, TRUE),
    friendship = c(4, 5, 5, 2, 1, 1),
    advice = c(4, 5, 5, 4, 2, 3),
    stringsAsFactors = FALSE
  )
  g <- graph_from_data_frame(relations, directed = TRUE, vertices = actors)

  df <- as_data_frame(g, what = "both")
  expect_equal(df$vertices, actors, ignore_attr = TRUE)
  expect_equal(df$edges, relations)
})

test_that("graph_from_data_frame() creates attributes for zero-row data frames (#466)", {
  x <- data.frame(
    from = integer(),
    to = integer(),
    foo = integer(),
    bar = numeric()
  )
  g <- graph_from_data_frame(x)
  expect_identical(E(g)$foo, integer())
  expect_identical(E(g)$bar, numeric())
})

test_that("graph_from_data_frame works on matrices", {
  el <- cbind(1:5, 5:1, weight = 1:5)
  g <- graph_from_data_frame(el)
  g <- delete_vertex_attr(g, "name")
  el2 <- as_data_frame(g)
  expect_equal(as.data.frame(el), el2, ignore_attr = TRUE)
})

test_that("graph_from_data_frame(vertex_ids = TRUE) round-trips unnamed graphs (#223)", {
  g <- make_graph(~ A, B - -C, C - -D)
  V(g)$a <- letters[1:4]
  E(g)$w <- c(1.5, 2.5)
  g <- delete_vertex_attr(g, "name")

  df <- as_data_frame(g, what = "both")
  r <- graph_from_data_frame(
    df$edges,
    directed = FALSE,
    vertices = df$vertices,
    vertex_ids = TRUE
  )

  expect_identical_graphs(g, r)
  expect_false(is_named(r))
  expect_identical(V(r)$a, letters[1:4])
  expect_identical(E(r)$w, c(1.5, 2.5))
  expect_identical(as_data_frame(r, what = "both"), df)
})

test_that("graph_from_data_frame(vertex_ids = TRUE) round-trips directed rings (#223)", {
  for (directed in c(FALSE, TRUE)) {
    g <- make_ring(4, directed = directed)
    g <- delete_graph_attr(g, "name")
    g <- delete_graph_attr(g, "mutual")
    g <- delete_graph_attr(g, "circular")
    V(g)$a <- letters[1:4]
    E(g)$w <- 4:1

    df <- as_data_frame(g, what = "both")
    r <- graph_from_data_frame(
      df$edges,
      directed = directed,
      vertices = df$vertices,
      vertex_ids = TRUE
    )

    expect_identical_graphs(g, r)
    expect_identical(is_directed(r), directed)
    expect_identical(as_edgelist(r), as_edgelist(g))
    expect_identical(V(r)$a, letters[1:4])
    expect_identical(E(r)$w, 4:1)
  }
})

test_that("graph_from_data_frame(vertex_ids = TRUE) works without attributes", {
  # Graph without any attributes and with an isolated vertex
  g <- make_empty_graph(6, directed = TRUE)
  g <- add_edges(g, c(1, 2, 2, 3, 3, 1, 4, 5))

  df <- as_data_frame(g, what = "both")
  r <- graph_from_data_frame(
    df$edges,
    vertices = df$vertices,
    vertex_ids = TRUE
  )
  expect_identical_graphs(g, r)
  expect_equal(vcount(r), 6)
})

test_that("graph_from_data_frame(vertex_ids = TRUE) infers the vertex count", {
  d <- data.frame(from = c(2, 3), to = c(3, 5))
  g <- graph_from_data_frame(d, vertex_ids = TRUE)
  expect_equal(vcount(g), 5)
  expect_false(is_named(g))
  expect_equal(as_edgelist(g), cbind(c(2, 3), c(3, 5)))
})

test_that("graph_from_data_frame(vertex_ids = TRUE) accepts zero-row edge lists of any type", {
  d <- data.frame(from = character(), to = character(), w = numeric())
  g <- graph_from_data_frame(
    d,
    directed = FALSE,
    vertices = data.frame(a = 1:3),
    vertex_ids = TRUE
  )
  expect_equal(vcount(g), 3)
  expect_equal(ecount(g), 0)
  expect_identical(V(g)$a, 1:3)
  expect_identical(edge_attr_names(g), "w")

  g <- graph_from_data_frame(
    data.frame(from = logical(), to = logical()),
    vertex_ids = TRUE
  )
  expect_equal(vcount(g), 0)
})

test_that("graph_from_data_frame(vertex_ids = TRUE) keeps a `name` column", {
  d <- data.frame(from = 1, to = 2)
  v <- data.frame(name = c("x", "y"), size = 1:2)
  g <- graph_from_data_frame(d, vertices = v, vertex_ids = TRUE)
  expect_identical(V(g)$name, c("x", "y"))
  expect_identical(V(g)$size, 1:2)
})

test_that("graph_from_data_frame(vertex_ids = TRUE) errors", {
  expect_snapshot(error = TRUE, {
    graph_from_data_frame(
      data.frame(from = "a", to = "b"),
      vertex_ids = TRUE
    )
    graph_from_data_frame(
      data.frame(from = 1.5, to = 2),
      vertex_ids = TRUE
    )
    graph_from_data_frame(
      data.frame(from = 0, to = 2),
      vertex_ids = TRUE
    )
    graph_from_data_frame(
      data.frame(from = Inf, to = 2),
      vertex_ids = TRUE
    )
    graph_from_data_frame(
      data.frame(from = 1, to = 4),
      vertices = data.frame(a = 1:3),
      vertex_ids = TRUE
    )
    graph_from_data_frame(
      data.frame(from = 1, to = 2),
      vertex_ids = NA
    )
  })
})

test_that("graph_from_data_frame() hints at `vertex_ids` for numeric edges", {
  expect_snapshot(error = TRUE, {
    graph_from_data_frame(
      data.frame(from = 2, to = 3),
      vertices = data.frame(a = letters[1:4])
    )
    graph_from_data_frame(
      data.frame(from = 1, to = 2),
      vertices = data.frame(row.names = 1:2)
    )
    graph_from_data_frame(
      data.frame(from = "x", to = "y"),
      vertices = data.frame(name = c("a", "b"))
    )
  })
})

test_that("edge names work", {
  ## named edges
  local_igraph_options(print.edge.attributes = TRUE)
  g <- make_ring(10)
  E(g)$name <- letters[1:ecount(g)]
  g2 <- delete_edges(g, c("b", "d", "e"))
  expect_equal(
    as_edgelist(g2),
    structure(c(1, 3, 6, 7, 8, 9, 1, 2, 4, 7, 8, 9, 10, 10), dim = c(7L, 2L))
  )

  ## named vertices
  g <- make_ring(10)
  V(g)$name <- letters[1:vcount(g)]
  g3 <- delete_edges(g, c("a|b", "f|g", "c|b"))
  expect_equal(
    as_edgelist(g3),
    structure(
      c("c", "d", "e", "g", "h", "i", "a", "d", "e", "f", "h", "i", "j", "j"),
      dim = c(7L, 2L)
    )
  )

  ## no names at all, but select edges based on vertices
  g <- make_ring(10)
  g4 <- delete_edges(g, c("1|2", "8|7", "1|10"))
  expect_equal(
    as_edgelist(g4),
    structure(c(2, 3, 4, 5, 6, 8, 9, 3, 4, 5, 6, 7, 9, 10), dim = c(7L, 2L))
  )

  ## mix edge names and vertex names
  g <- make_ring(10)
  V(g)$name <- letters[1:vcount(g)]
  E(g)$name <- LETTERS[1:ecount(g)]
  g5 <- delete_edges(g, c("a|b", "F", "j|i"))
  expect_equal(
    as_edgelist(g5),
    structure(
      c("b", "c", "d", "e", "g", "h", "a", "c", "d", "e", "f", "h", "i", "j"),
      dim = c(7L, 2L)
    )
  )
})

test_that("graph_from_edgelist errors for NAs", {
  A <- matrix(c(1, 2, NA, 1), 2, 2)
  expect_snapshot_igraph_error(graph_from_edgelist(A))
})

test_that("graph_from_data_frame works with factors", {
  actors <- data.frame(
    name = c("Alice", "Bob", "Cecil", "David", "Esmeralda"),
    age = c(48, 33, 45, 34, 21),
    gender = factor(c("F", "M", "F", "M", "F"))
  )
  relations <- data.frame(
    from = c(
      "Bob", "Cecil", "Cecil", "David",
      "David", "Esmeralda"
    ),
    to = c("Alice", "Bob", "Alice", "Alice", "Bob", "Alice"),
    same.dept = c(FALSE, FALSE, TRUE, FALSE, FALSE, TRUE),
    friendship = c(4, 5, 5, 2, 1, 1),
    advice = c(4, 5, 5, 4, 2, 3)
  )
  g <- graph_from_data_frame(relations, directed = TRUE, vertices = actors)

  g_actors <- as_data_frame(g, what = "vertices")

  expect_true(is.factor(V(g)$gender))
  expect_true(is.factor(g_actors$gender))
})

test_that("as_adjacency_matrix() comprehensive snapshot tests", {
  # Directed, unweighted, sparse
  g_dir_unwt <- make_graph(c(1, 2, 2, 3, 3, 1, 2, 2), directed = TRUE)
  expect_snapshot(as_adjacency_matrix(g_dir_unwt, sparse = TRUE))
  expect_snapshot(as_adjacency_matrix(
    g_dir_unwt,
    type = "upper",
    sparse = TRUE
  ))
  expect_snapshot(as_adjacency_matrix(
    g_dir_unwt,
    type = "lower",
    sparse = TRUE
  ))

  # Directed, unweighted, dense
  expect_snapshot(as_adjacency_matrix(g_dir_unwt, sparse = FALSE))
  expect_snapshot(as_adjacency_matrix(
    g_dir_unwt,
    type = "upper",
    sparse = FALSE
  ))
  expect_snapshot(as_adjacency_matrix(
    g_dir_unwt,
    type = "lower",
    sparse = FALSE
  ))

  # Directed, weighted, sparse
  g_dir_wt <- g_dir_unwt
  E(g_dir_wt)$weight <- c(1.5, 2.3, 3.7, 0.5)
  expect_snapshot(as_adjacency_matrix(
    g_dir_wt,
    weights = "weight",
    sparse = TRUE
  ))
  expect_snapshot(as_adjacency_matrix(
    g_dir_wt,
    weights = "weight",
    type = "upper",
    sparse = TRUE
  ))
  expect_snapshot(as_adjacency_matrix(
    g_dir_wt,
    weights = "weight",
    type = "lower",
    sparse = TRUE
  ))

  # Directed, weighted, dense
  expect_snapshot(as_adjacency_matrix(
    g_dir_wt,
    weights = "weight",
    sparse = FALSE
  ))
  expect_snapshot(as_adjacency_matrix(
    g_dir_wt,
    weights = "weight",
    type = "upper",
    sparse = FALSE
  ))
  expect_snapshot(as_adjacency_matrix(
    g_dir_wt,
    weights = "weight",
    type = "lower",
    sparse = FALSE
  ))

  # Undirected, unweighted, sparse
  g_undir_unwt <- as_undirected(
    make_graph(c(1, 2, 2, 3, 3, 1), directed = TRUE),
    mode = "collapse"
  )
  expect_snapshot(as_adjacency_matrix(g_undir_unwt, sparse = TRUE))
  expect_snapshot(as_adjacency_matrix(
    g_undir_unwt,
    type = "upper",
    sparse = TRUE
  ))
  expect_snapshot(as_adjacency_matrix(
    g_undir_unwt,
    type = "lower",
    sparse = TRUE
  ))
  expect_snapshot(as_adjacency_matrix(
    g_undir_unwt,
    type = "both",
    sparse = TRUE
  ))

  # Undirected, unweighted, dense
  expect_snapshot(as_adjacency_matrix(g_undir_unwt, sparse = FALSE))
  expect_snapshot(as_adjacency_matrix(
    g_undir_unwt,
    type = "upper",
    sparse = FALSE
  ))
  expect_snapshot(as_adjacency_matrix(
    g_undir_unwt,
    type = "lower",
    sparse = FALSE
  ))
  expect_snapshot(as_adjacency_matrix(
    g_undir_unwt,
    type = "both",
    sparse = FALSE
  ))

  # Undirected, weighted, sparse
  g_undir_wt <- g_undir_unwt
  E(g_undir_wt)$weight <- c(2.1, 3.2, 4.3)
  expect_snapshot(as_adjacency_matrix(
    g_undir_wt,
    weights = "weight",
    sparse = TRUE
  ))
  expect_snapshot(as_adjacency_matrix(
    g_undir_wt,
    weights = "weight",
    type = "upper",
    sparse = TRUE
  ))
  expect_snapshot(as_adjacency_matrix(
    g_undir_wt,
    weights = "weight",
    type = "lower",
    sparse = TRUE
  ))
  expect_snapshot(as_adjacency_matrix(
    g_undir_wt,
    weights = "weight",
    type = "both",
    sparse = TRUE
  ))

  # Undirected, weighted, dense
  expect_snapshot(as_adjacency_matrix(
    g_undir_wt,
    weights = "weight",
    sparse = FALSE
  ))
  expect_snapshot(as_adjacency_matrix(
    g_undir_wt,
    weights = "weight",
    type = "upper",
    sparse = FALSE
  ))
  expect_snapshot(as_adjacency_matrix(
    g_undir_wt,
    weights = "weight",
    type = "lower",
    sparse = FALSE
  ))
  expect_snapshot(as_adjacency_matrix(
    g_undir_wt,
    weights = "weight",
    type = "both",
    sparse = FALSE
  ))

  # With vertex names
  g_named <- g_dir_unwt
  V(g_named)$name <- c("A", "B", "C")
  expect_snapshot(as_adjacency_matrix(g_named, sparse = TRUE))
  expect_snapshot(as_adjacency_matrix(g_named, sparse = FALSE))
})

# ---- ellipsis migration: argument coverage ----------------------------

test_that("as_adj_list() covers tail args by name and recovers positional calls", {
  # Parallel 1-2 edges plus a loop on vertex 3 make loops and multiple visible.
  g <- make_graph(c(1, 2, 1, 2, 2, 3, 3, 3), directed = FALSE)

  al_full <- as_adj_list(g, mode = "all", loops = "twice", multiple = TRUE)
  expect_identical(
    lapply(al_full, as.numeric),
    list(c(2, 2), c(1, 1, 3), c(2, 3, 3))
  )

  al_slim <- as_adj_list(g, mode = "all", loops = "ignore", multiple = FALSE)
  expect_identical(
    lapply(al_slim, as.numeric),
    list(2, c(1, 3), 2)
  )

  # The positional mode is visible on a directed path.
  g_dir <- make_graph(c(1, 2, 2, 3), directed = TRUE)
  lifecycle::expect_deprecated(
    res <- as_adj_list(g_dir, "out")
  )
  expect_identical(
    lapply(res, as.numeric),
    lapply(as_adj_list(g_dir, mode = "out"), as.numeric)
  )
})

test_that("as_adj_edge_list() covers tail args by name and recovers positional calls", {
  # A triangle with a loop on vertex 1 makes the loops argument visible.
  g <- make_graph(c(1, 2, 2, 3, 3, 1, 1, 1), directed = FALSE)

  # The loop edge is listed twice by default and dropped with "ignore".
  ael_twice <- as_adj_edge_list(g, mode = "all", loops = "twice")
  ael_ignore <- as_adj_edge_list(g, mode = "all", loops = "ignore")
  expect_identical(as.numeric(ael_twice[[1]]), c(4, 4, 1, 3))
  expect_identical(as.numeric(ael_ignore[[1]]), c(1, 3))

  g_dir <- make_graph(c(1, 2, 2, 3), directed = TRUE)
  lifecycle::expect_deprecated(
    res <- as_adj_edge_list(g_dir, "out")
  )
  expect_identical(
    lapply(res, as.numeric),
    lapply(as_adj_edge_list(g_dir, mode = "out"), as.numeric)
  )
})

test_that("as_adj_list() and as_adj_edge_list() count a directed loop like degree()", {
  # A loop at vertex 1 and an edge 1 -> 2
  g <- make_graph(c(1, 1, 1, 2), directed = TRUE)

  for (mode in c("all", "out", "in")) {
    for (loops in c("twice", "once", "none")) {
      deg <- degree(g, mode = mode, loops = loops)
      al <- as_adj_list(g, mode = mode, loops = loops)
      ael <- as_adj_edge_list(g, mode = mode, loops = loops)
      expect_equal(lengths(al), deg, ignore_attr = TRUE)
      expect_equal(lengths(ael), deg, ignore_attr = TRUE)
    }
  }

  # With mode = "all" the loop is listed twice by default, once per end,
  # as neighbors() lists it
  expect_equal(as.numeric(as_adj_list(g, mode = "all")[[1]]), c(1, 1, 2))
  expect_equal(
    as.numeric(as_adj_list(g, mode = "all")[[1]]),
    as.numeric(neighbors(g, 1, mode = "all"))
  )
  expect_equal(as.numeric(as_adj_edge_list(g, mode = "all")[[1]]), c(1, 1, 2))
  expect_equal(as.numeric(as_adj_list(g, mode = "out")[[1]]), c(1, 2))
})

test_that("as_adj_list() and as_adj_edge_list() accept `ignore` as a synonym of `none`", {
  g <- make_graph(c(1, 1, 1, 2), directed = FALSE)
  expect_identical(
    as_adj_list(g, loops = "ignore"),
    as_adj_list(g, loops = "none")
  )
  expect_identical(
    as_adj_edge_list(g, loops = "ignore"),
    as_adj_edge_list(g, loops = "none")
  )
})

test_that("as_directed() recovers positional mode with a deprecation", {
  g <- make_ring(4)

  lifecycle::expect_deprecated(
    res <- as_directed(g, "arbitrary")
  )
  expect_identical_graphs(res, as_directed(g, mode = "arbitrary"))
  # "arbitrary" keeps one directed edge per undirected edge.
  expect_true(is_directed(res))
  expect_ecount(res, 4)
})

test_that("as_edgelist() covers names by name and recovers positional calls", {
  g <- make_ring(3)
  V(g)$name <- c("a", "b", "c")

  el_names <- as_edgelist(g, names = TRUE)
  el_ids <- as_edgelist(g, names = FALSE)
  expect_identical(el_names, rbind(c("a", "b"), c("b", "c"), c("a", "c")))
  expect_identical(el_ids, rbind(c(1, 2), c(2, 3), c(1, 3)))

  lifecycle::expect_deprecated(
    res <- as_edgelist(g, FALSE)
  )
  expect_identical(res, as_edgelist(g, names = FALSE))
})

test_that("graph_from_adj_list() covers duplicate by name and recovers positional calls", {
  g <- make_ring(6)
  al <- as_adj_list(g, mode = "all")

  # Every ring edge appears twice in the adjacency list,
  # so duplicate = FALSE keeps both copies as parallel edges.
  g_dup <- graph_from_adj_list(al, mode = "all", duplicate = TRUE)
  g_nodup <- graph_from_adj_list(al, mode = "all", duplicate = FALSE)
  expect_ecount(g_dup, 6)
  expect_ecount(g_nodup, 12)
  expect_true(any(which_multiple(g_nodup)))
  expect_isomorphic(g, g_dup)

  lifecycle::expect_deprecated(
    res <- graph_from_adj_list(al, "all")
  )
  expect_identical_graphs(res, graph_from_adj_list(al, mode = "all"))
})

test_that("graph_from_data_frame() recovers positional vertices with a deprecation", {
  edges <- data.frame(from = c("a", "b"), to = c("b", "c"))
  verts <- data.frame(name = c("a", "b", "c"), size = 1:3)

  lifecycle::expect_deprecated(
    res <- graph_from_data_frame(edges, TRUE, verts)
  )
  expect_identical_graphs(
    res,
    graph_from_data_frame(edges, directed = TRUE, vertices = verts)
  )
  # The vertex metadata from the recovered argument is present.
  expect_identical(V(res)$size, 1:3)
})

test_that("graph_from_edgelist() recovers positional directed with a deprecation", {
  el <- cbind(1:4, c(2:4, 1))

  lifecycle::expect_deprecated(
    res <- graph_from_edgelist(el, FALSE)
  )
  expect_identical_graphs(res, graph_from_edgelist(el, directed = FALSE))
  expect_false(is_directed(res))
  expect_ecount(res, 4)
})

test_that("graph_from_graphnel() covers tail args by name and recovers positional calls", {
  skip_if_not_installed("graph")

  # Round-trip fixture with vertex names, an extra vertex attribute,
  # and edge weights.
  g <- make_ring(4)
  V(g)$name <- letters[1:4]
  V(g)$score <- 1:4
  E(g)$weight <- c(1, 2, 3, 4)
  gnel <- as_graphnel(g)

  g_full <- graph_from_graphnel(
    gnel,
    name = TRUE,
    weight = TRUE,
    unlist_attrs = TRUE
  )
  expect_isomorphic(g_full, g)
  expect_identical(V(g_full)$name, letters[1:4])
  expect_true(is_weighted(g_full))
  expect_equal(sort(E(g_full)$weight), c(1, 2, 3, 4))
  expect_equal(V(g_full)$score, 1:4, ignore_attr = TRUE)

  g_min <- graph_from_graphnel(
    gnel,
    name = FALSE,
    weight = FALSE,
    unlist_attrs = FALSE
  )
  expect_false("name" %in% vertex_attr_names(g_min))
  expect_false(is_weighted(g_min))
  # With unlist.attrs = FALSE the attribute values stay wrapped in a list.
  expect_true(is.list(V(g_min)$score))

  lifecycle::expect_deprecated(
    res <- graph_from_graphnel(gnel, FALSE)
  )
  expect_identical_graphs(res, graph_from_graphnel(gnel, name = FALSE))
})

test_that("graph_from_graphnel(unlist.attrs = ) is renamed to `unlist_attrs`", {
  skip_if_not_installed("graph")
  gnel <- as_graphnel(make_ring(5))
  expect_legacy_arg(
    graph_from_graphnel,
    list(gnel),
    "unlist.attrs",
    "unlist_attrs",
    FALSE
  )
})

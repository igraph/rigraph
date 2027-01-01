test_that("add_edges keeps edge id order", {
  g <- make_empty_graph(10, directed = TRUE)
  edges <- c(1, 2, 2, 3, 3, 4, 1, 6, 1, 7, 9, 10)
  g2 <- add_edges(g, edges)

  expect_ecount(g2, length(edges) / 2)
  expect_equal(get_edge_ids(g2, edges), seq_len(length(edges) / 2))
})

test_that("add_edges adds attributes", {
  g <- make_empty_graph(10, directed = TRUE)
  edges <- c(1, 5, 2, 6, 3, 10, 4, 5)
  weights <- c(1, 2, 1, -1)
  g3 <- add_edges(g, edges, attr = list(weight = weights))

  expect_ecount(g3, (length(edges) / 2))
  expect_equal(get_edge_ids(g3, edges), seq_len(length(edges) / 2))
  expect_equal(E(g3)$weight, weights)
})

test_that("add_edges unknown attributes to NA", {
  g <- make_empty_graph(10, directed = TRUE)
  edges <- c(1, 2, 2, 3, 3, 4, 1, 6, 1, 7, 9, 10)
  g2 <- add_edges(g, edges)
  g4 <- add_edges(g2, c(1, 4, 4, 6, 7, 1), attr = list(weight = c(-1, 1, -2.5)))

  expect_true(all(is.na(E(g4)$weight[seq_len(length(edges) / 2)])))
})

test_that("add_edges appends attributes properly", {
  g <- make_empty_graph(10, directed = TRUE)
  edges1 <- c(1, 5, 2, 6, 3, 10, 4, 5)
  weights1 <- c(1, 2, 1, -1)
  g2 <- add_edges(g, edges1, attr = list(weight = weights1))

  edges2 <- c(10, 9, 10, 10, 1, 1)
  weights2 <- c(100, 100, 100)
  g3 <- add_edges(g2, edges2, attr = list(weight = weights2))
  expect_equal(E(g3)$weight, c(weights1, weights2))
})

test_that("add_edges signals error for zero vertex ids", {
  g <- make_full_graph(5) %du% make_full_graph(5) %du% make_full_graph(5)
  expect_error(add_edges(g, c(0, 5, 0, 10, 5, 10)), "Invalid vertex")
})

test_that("add_edges accepts a two-column matrix or data frame (#1827)", {
  g <- make_empty_graph(5, directed = TRUE)
  mat <- matrix(c(1, 2, 2, 3, 3, 4), ncol = 2, byrow = TRUE)
  g_mat <- add_edges(g, mat)
  expect_equal(as_edgelist(g_mat), mat)

  df <- data.frame(from = c(1, 2, 3), to = c(2, 3, 4))
  g_df <- add_edges(g, df)
  expect_equal(as_edgelist(g_df), mat)
})

test_that("edge list data frames match factor columns by label (#1827)", {
  df <- data.frame(from = factor(c("a", "b")), to = factor(c("b", "c")))
  g <- make_graph(df, directed = FALSE)
  expect_equal(as_edgelist(g), rbind(c("a", "b"), c("b", "c")))

  g <- make_graph(~ a - b - c)
  g2 <- add_edges(g, data.frame(from = factor("a"), to = factor("c")))
  expect_equal(as_edgelist(g2)[3, ], c("a", "c"))
  expect_equal(get_edge_ids(g, df), 1:2)
})

test_that("edge list data frames accept integer and double columns (#1827)", {
  g <- add_edges(
    make_empty_graph(4, directed = TRUE),
    data.frame(from = 1:3, to = c(2, 3, 4))
  )
  expect_equal(as_edgelist(g), cbind(1:3, 2:4))
})

test_that("edge list data frames need two columns (#1827)", {
  expect_snapshot(error = TRUE, {
    add_edges(make_empty_graph(4, directed = TRUE), data.frame(from = 1:3))
  })
})

test_that("add_edges still accepts vectors and vertex sequences", {
  g <- make_empty_graph(5, directed = TRUE)
  expect_ecount(add_edges(g, c(1, 2, 2, 3)), 2)
  expect_ecount(add_edges(g, V(g)[c(1, 2, 3, 4)]), 2)
})

test_that("add_edges warns for 2xn and 2x2 matrices and reads them by column (#1827)", {
  g <- make_empty_graph(5, directed = TRUE)
  lifecycle::expect_deprecated(
    g2 <- add_edges(g, matrix(c(1, 2, 1, 3, 1, 4), nrow = 2))
  )
  expect_equal(as_edgelist(g2), cbind(1, 2:4))

  # e.g. rbind(from, to) with two edges, as in tidygraph::bind_edges()
  lifecycle::expect_deprecated(
    g2 <- add_edges(g, rbind(c(1, 1), c(4, 5)))
  )
  expect_equal(as_edgelist(g2), cbind(1, 4:5))
})

test_that("legacy matrix warnings name the calling package (#1827)", {
  # lifecycle warns indirect callers only once per session,
  # so record the `user_env` each entry point passes instead.
  seen <- character()
  local_mocked_bindings(
    warn_legacy_edge_matrix = function(
      x,
      arg,
      fn,
      user_env = rlang::caller_env(2)
    ) {
      seen <<- c(seen, environmentName(topenv(user_env)))
    }
  )

  # Closures whose environment sits in another package's namespace,
  # standing in for a reverse dependency that calls igraph.
  pkg_env <- new.env(parent = asNamespace("stats"))
  pkg_env$m <- matrix(c(1, 2, 1, 3, 1, 4), nrow = 2)
  pkg_env$g <- make_empty_graph(5, directed = TRUE)
  pkg_env$ring <- make_ring(5)
  in_other_pkg <- function(f) {
    environment(f) <- pkg_env
    f
  }
  calls <- list(
    in_other_pkg(function() add_edges(g, m)),
    in_other_pkg(function() g + edges(m)),
    in_other_pkg(function() make_graph(m, directed = TRUE)),
    in_other_pkg(function() make_directed_graph(m)),
    in_other_pkg(function() make_undirected_graph(m)),
    in_other_pkg(function() delete_edges(ring, matrix(1:4, nrow = 2))),
    in_other_pkg(function() ring - edges(matrix(1:4, nrow = 2))),
    in_other_pkg(function() E(ring, P = matrix(c(1, 2, 2, 3), nrow = 2)))
  )
  for (f in calls) {
    f()
  }
  expect_equal(seen, rep("stats", length(calls)))
})

test_that("add_edges warning for legacy matrices", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_empty_graph(5, directed = TRUE)
  expect_snapshot_igraph({
    . <- add_edges(g, matrix(c(1, 2, 3, 4), nrow = 2))
    . <- add_edges(g, matrix(c(1, 2, 1, 3, 1, 4), nrow = 2))
    . <- add_edges(g, matrix(1:4, nrow = 1))
  })
})

test_that("add_vertices works", {
  g <- graph_from_literal(A - B - C - D - E)
  nv <- 4
  g2 <- add_vertices(g, nv = nv)

  expect_vcount(g2, vcount(g) + nv)
  expect_ecount(g2, ecount(g))
  expect_equal(as_edgelist(g2), as_edgelist(g))
})

test_that("add_vertices handles attributes properly", {
  g <- graph_from_literal(A - B - C - D - E)
  nv <- 3
  names <- c("F", "G", "H")
  weights <- 1:3
  g3 <- add_vertices(g, nv = nv, attr = list(name = names, weight = weights))

  expect_equal(V(g3)$name, c(V(g)$name, names))
  expect_equal(V(g3)$weight, c(rep(NA, vcount(g)), weights))
})

test_that("delete_vertices works", {
  g <- graph_from_literal(A:B:C - D:E:F, D - E - F)

  g2 <- delete_vertices(g, "A")
  expect_equal(V(g2)$name, c("B", "C", "D", "E", "F"))

  g3 <- delete_vertices(g, match("A", V(g)$name))
  expect_isomorphic(g2, g3)
})

test_that("neighbors works", {
  igraph_local_seed(42)
  g <- sample_gnp(100, 20 / 100)
  al <- as_adj_list(g, mode = "all")
  expect_s3_class(neighbors(g, vertex = 1, mode = "out"), "igraph.vs")
  for (i in seq_along(al)) {
    n <- neighbors(g, vertex = i, mode = "out")
    expect_setequal(sort(n), al[[i]])
  }

  # test with return.vs.es = FALSE
  on.exit(try(igraph_options(old)), add = TRUE)
  old <- igraph_options(return.vs.es = FALSE)

  al <- as_adj_list(g, mode = "all")
  expect_s3_class(neighbors(g, vertex = 1, mode = "out"), NA)
  for (i in seq_along(al)) {
    n <- neighbors(g, vertex = i, mode = "out")
    expect_setequal(sort(n), al[[i]])
  }
})


test_that("neighbors prints an error for an empty input vector", {
  g <- make_tree(10, mode = "out")
  expect_error(neighbors(g, numeric()), "exactly one vertex, not 0")
})

test_that("neighbors() and incident() name `vertex` when given several vertices", {
  g <- make_tree(10, mode = "out")
  expect_error(
    neighbors(g, c(1, 2), mode = "out"),
    "`vertex` must specify exactly one vertex"
  )
  expect_error(
    incident(g, c(1, 2), mode = "out"),
    "`vertex` must specify exactly one vertex"
  )
  expect_error(
    neighbors(make_ring(2), -1, mode = "out"),
    "must be a positive vertex ID"
  )
})


test_that("adjacent_vertices works", {
  igraph_local_seed(42)
  g <- sample_gnp(100, 20 / 100)
  al <- as_adj_list(g, mode = "all")
  test_vertices <- c(1, 7, 38, 75, 99)
  adj_vertices <- adjacent_vertices(g, vertices = test_vertices)
  expect_s3_class(adj_vertices[[1]], "igraph.vs")
  for (i in seq_along(test_vertices)) {
    expect_setequal(adj_vertices[[i]], al[[test_vertices[i]]])
  }

  # test with return.vs.es = FALSE
  on.exit(try(igraph_options(old)), add = TRUE)
  old <- igraph_options(return.vs.es = FALSE)

  al <- as_adj_list(g, mode = "all")
  test_vertices <- c(1, 7, 38, 75, 99)
  adj_vertices <- adjacent_vertices(g, vertices = test_vertices)
  expect_s3_class(adj_vertices[[1]], NA)
  for (i in seq_along(test_vertices)) {
    expect_setequal(adj_vertices[[i]], al[[test_vertices[i]]])
  }
})


test_that("incident_edges works", {
  igraph_local_seed(42)
  g <- sample_gnp(100, 20 / 100)
  el <- as_adj_edge_list(g, mode = "all")
  test_vertices <- c(1, 7, 38, 75, 99)
  inc_edges <- incident_edges(g, vertices = test_vertices)
  expect_s3_class(inc_edges[[1]], "igraph.es")
  for (i in seq_along(test_vertices)) {
    expect_setequal(inc_edges[[i]], el[[test_vertices[i]]])
  }

  # test with return.vs.es = FALSE
  on.exit(try(igraph_options(old)), add = TRUE)
  old <- igraph_options(return.vs.es = FALSE)

  el <- as_adj_edge_list(g, mode = "all")
  test_vertices <- c(1, 7, 38, 75, 99)
  inc_edges <- incident_edges(g, vertices = test_vertices)
  expect_s3_class(inc_edges[[1]], NA)
  for (i in seq_along(test_vertices)) {
    expect_setequal(inc_edges[[i]], el[[test_vertices[i]]])
  }
})

test_that("delete_edges works", {
  g <- graph_from_literal(A:B:C - D:E:F, D - E - F)
  g2 <- delete_edges(g, E(g, P = c("D", "E")))

  expected_matrix <- matrix(
    c(
      0, 0, 0, 1, 1, 1,
      0, 0, 0, 1, 1, 1,
      0, 0, 0, 1, 1, 1,
      1, 1, 1, 0, 0, 0,
      1, 1, 1, 0, 0, 1,
      1, 1, 1, 0, 1, 0
    ),
    nrow = 6L,
    ncol = 6L,
    dimnames = list(c("A", "B", "C", "D", "E", "F"), c("A", "B", "C", "D", "E", "F"))
  )

  expect_equal(as.matrix(g2[]), expected_matrix)
})

test_that("delete_edges accepts a two-column matrix or data frame (#1827)", {
  g <- make_ring(5)
  mat <- matrix(c(1, 2, 2, 3, 3, 4), ncol = 2, byrow = TRUE)
  expect_ecount(delete_edges(g, mat), 2)

  df <- data.frame(from = c(1, 2, 3), to = c(2, 3, 4))
  expect_ecount(delete_edges(g, df), 2)
})

test_that("delete_edges preserves vector semantics (edge ids and a|b)", {
  g <- make_ring(5)
  expect_ecount(delete_edges(g, c(1, 2)), 3)
  expect_ecount(delete_edges(g, "1|2"), 4)
})

test_that("delete_edges round-trips with as_edgelist (#550)", {
  g <- make_ring(5)
  expect_ecount(delete_edges(g, as_edgelist(g)), 0)
})

test_that("delete_edges warns for 2xn matrices and reads them as edge IDs (#1827)", {
  g <- make_ring(5)
  lifecycle::expect_deprecated(g2 <- delete_edges(g, matrix(1:4, nrow = 2)))
  expect_ecount(g2, 1)
})

test_that("delete_edges errors on a vertex pair with no edge (#1827)", {
  g <- make_ring(5)
  expect_error(delete_edges(g, matrix(c(1, 3), ncol = 2)))
})

test_that("ends works", {
  igraph_local_seed(42)
  g <- sample_gnp(100, 3 / 100)
  edges <- unlist(lapply(seq_len(ecount(g)), ends, graph = g))
  g2 <- make_graph(edges, dir = FALSE, n = vcount(g))
  expect_isomorphic(g, g2)
})

test_that("get.edge.ids() deprecation", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_empty_graph(10, directed = TRUE)
  expect_snapshot_igraph(get.edge.ids(g, 1:2))
  expect_snapshot_igraph_error(get.edge.ids(g, 1:2, multi = TRUE))
})

test_that("get_edge_id() works with data frame", {
  g <- make_full_graph(3, directed = FALSE)
  el_df <- data.frame(from = c(1, 1), to = c(2, 3))
  expect_equal(get_edge_ids(g, el_df), c(1, 2))
})

test_that("get_edge_id() works with matrices", {
  g <- make_full_graph(10)
  mat <- matrix(c(1, 2, 1, 3, 1, 4), 3, 2, byrow = TRUE)
  expect_equal(get_edge_ids(g, mat), c(1, 2, 3))

  mat <- matrix(c(1, 2), 1, 2)
  expect_equal(get_edge_ids(g, mat), 1)
})

test_that("get_edge_id() errors correctly for wrong vp", {
  g <- make_full_graph(3, directed = FALSE)
  el_g <- make_empty_graph(directed = TRUE)
  expect_snapshot_igraph_error({
    get_edge_ids(g, el_g)
  })
  expect_error(get_edge_ids(g, NULL))
  expect_error(get_edge_ids(g, NA))

  V(g)$name <- letters[1:3]
  df <- data.frame(from = c("a", "b"), to = c(1, 2))
  expect_snapshot_igraph_error({
    get_edge_ids(g, df)
  })
})

test_that("get_edge_id() errors correctly for wrong matrices", {
  g <- make_full_graph(10)
  mat <- matrix(c(1, 2, 3, 4), nrow = 2, ncol = 2)
  lifecycle::expect_defunct(get_edge_ids(g, mat))
  mat <- matrix(c(1, 2, 1, 3, 1, 4), nrow = 2, ncol = 3)
  lifecycle::expect_defunct(get_edge_ids(g, mat))
})

test_that("invalidate_cache works", {
  g <- make_ring(10)

  # Cache is populated when calling is_simple()
  expect_true(is_simple(g))

  # Invalidate cache
  result <- invalidate_cache(g)

  # Result should be the same after cache invalidation
  expect_true(is_simple(result))

  # Function should return a graph object
  expect_true(is_igraph(result))

  # Graph properties should be preserved
  expect_equal(vcount(result), 10)
  expect_equal(ecount(result), 10)
})

test_that("invalidate_cache errors on invalid input", {
  expect_error(invalidate_cache(NULL))
  expect_error(invalidate_cache("not a graph"))
  expect_error(invalidate_cache(123))
})

test_that("get_edge_ids() returns numeric vector, not igraph.es", {
  g <- make_full_graph(10)
  mat <- matrix(c(1, 2, 1, 3, 1, 4), 3, 2, byrow = TRUE)
  result <- get_edge_ids(g, mat)
  expect_true(is.numeric(result))
  expect_false(inherits(result, "igraph.es"))
  expect_equal(result, c(1, 2, 3))
})

test_that("get_edge_ids() returns 0 for missing edges when error=FALSE", {
  g <- make_empty_graph(10, directed = TRUE)
  result <- get_edge_ids(g, c(1, 2), error = FALSE)
  expect_equal(result, 0)
  expect_true(is.numeric(result))
})

test_that("get_edge_ids() keeps the position of a missing edge among found ones", {
  g <- make_graph(c(1, 2, 3, 4), n = 4, directed = TRUE)
  expect_equal(get_edge_ids(g, c(1, 2, 2, 3, 3, 4), error = FALSE), c(1, 0, 2))
})

# ---- ellipsis migration: argument coverage ----------------------------

test_that("neighbors() tail arguments and legacy positional recovery", {
  g <- make_ring(10, directed = TRUE)

  # In a directed ring the in- and out-neighborhoods of a vertex differ.
  expect_equal(as.numeric(neighbors(g, 1, mode = "in")), 10)
  expect_equal(as.numeric(neighbors(g, 1, mode = "out")), 2)

  lifecycle::expect_deprecated(
    res <- neighbors(g, 1, "in")
  )
  expect_equal(res, neighbors(g, 1, mode = "in"))
})

test_that("incident() tail arguments and legacy positional recovery", {
  g <- make_ring(10, directed = TRUE)

  # Vertex 1 of a directed ring has one incoming and one outgoing edge.
  res_in <- incident(g, 1, mode = "in")
  expect_s3_class(res_in, "igraph.es")
  expect_equal(as.numeric(res_in), 10)
  expect_equal(as.numeric(incident(g, 1, mode = "out")), 1)

  lifecycle::expect_deprecated(
    res <- incident(g, 1, "in")
  )
  expect_equal(res, incident(g, 1, mode = "in"))
})

test_that("adjacent_vertices() tail arguments and legacy positional recovery", {
  g <- make_ring(10, directed = TRUE)

  # The in-neighbor of each ring vertex is its predecessor.
  res_in <- adjacent_vertices(g, c(1, 2), mode = "in")
  expect_length(res_in, 2)
  expect_equal(lapply(res_in, as.numeric), list(10, 1))

  lifecycle::expect_deprecated(
    res <- adjacent_vertices(g, c(1, 2), "in")
  )
  expect_equal(res, adjacent_vertices(g, c(1, 2), mode = "in"))
})

test_that("incident_edges() tail arguments and legacy positional recovery", {
  g <- make_ring(10, directed = TRUE)

  # Edge i points from vertex i to vertex i + 1,
  # so the incoming edge of vertex 1 is edge 10.
  res_in <- incident_edges(g, c(1, 2), mode = "in")
  expect_length(res_in, 2)
  expect_equal(lapply(res_in, as.numeric), list(10, 1))

  lifecycle::expect_deprecated(
    res <- incident_edges(g, c(1, 2), "in")
  )
  expect_equal(res, incident_edges(g, c(1, 2), mode = "in"))
})

test_that("ends() tail arguments and legacy positional recovery", {
  g <- make_ring(10, directed = TRUE)
  V(g)$name <- letters[1:10]

  # The endpoint matrix contains vertex names with names = TRUE
  # and vertex IDs with names = FALSE.
  expect_equal(
    ends(g, edges = 1:2),
    matrix(c("a", "b", "b", "c"), nrow = 2)
  )
  expect_equal(
    ends(g, edges = 1:2, names = FALSE),
    matrix(c(1, 2, 2, 3), nrow = 2)
  )

  lifecycle::expect_deprecated(
    res <- ends(g, 1:2, FALSE)
  )
  expect_identical(res, ends(g, 1:2, names = FALSE))
})

test_that("get_edge_ids() tail arguments and legacy positional recovery", {
  g <- make_ring(10, directed = TRUE)

  # The reversed pair is only found when direction is ignored.
  expect_equal(get_edge_ids(g, c(2, 1)), 0)
  expect_equal(get_edge_ids(g, c(2, 1), directed = FALSE, error = TRUE), 1)
  # With error = TRUE a missing edge is an error instead of a zero ID.
  expect_error(get_edge_ids(g, c(1, 3), error = TRUE), "no such edge")

  lifecycle::expect_deprecated(
    res <- get_edge_ids(g, c(2, 1), FALSE)
  )
  expect_identical(res, get_edge_ids(g, c(2, 1), directed = FALSE))
})

# ---- vertex selector rename: v -> vertices ----------------------------

test_that("adjacent_vertices(v = ) and delete_vertices(v = ) are deprecated but still work", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_ring(10)

  lifecycle::expect_deprecated(
    res_legacy <- adjacent_vertices(g, v = 1:2)
  )
  expect_equal(res_legacy, adjacent_vertices(g, vertices = 1:2))

  lifecycle::expect_deprecated(
    g_legacy <- delete_vertices(g, v = 1:2)
  )
  expect_identical_graphs(g_legacy, delete_vertices(g, vertices = 1:2))
})

test_that("neighbors(v = ) and incident(v = ) are deprecated but still work", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_ring(10)

  expect_snapshot_igraph(res_legacy <- neighbors(g, v = 1))
  expect_equal(res_legacy, neighbors(g, vertex = 1))

  lifecycle::expect_deprecated(res_legacy <- incident(g, v = 1))
  expect_equal(res_legacy, incident(g, vertex = 1))

  expect_snapshot_igraph_error(neighbors(g, vertex = 1, v = 2))
})

test_that("ends(es = ) is deprecated but still works", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_ring(5)
  lifecycle::expect_deprecated(res <- ends(g, es = 1:2))
  expect_equal(res, ends(g, edges = 1:2))
})

test_that("incident_edges(v = ) is deprecated but still works", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_ring(10)
  lifecycle::expect_deprecated(res_legacy <- incident_edges(g, v = 1:3))
  expect_identical(res_legacy, incident_edges(g, vertices = 1:3))
})

test_that("to_vertex_pairs() and edgelist_to_vertex_pairs() interleave endpoints", {
  expect_equal(to_vertex_pairs(1:3, 4:6), c(1, 4, 2, 5, 3, 6))
  el <- cbind(1:3, 4:6)
  expect_equal(edgelist_to_vertex_pairs(el), c(1, 4, 2, 5, 3, 6))
  expect_equal(
    edgelist_to_vertex_pairs(el),
    to_vertex_pairs(el[, 1], el[, 2])
  )
})

test_that("graph_from_data_frame() and graph_from_edgelist() work with two edges", {
  el <- matrix(c("a", "b", "b", "c"), ncol = 2, byrow = TRUE)
  g1 <- graph_from_edgelist(el)
  g2 <- graph_from_data_frame(as.data.frame(el))
  expect_equal(as_edgelist(g1), el)
  expect_equal(as_edgelist(g2), el)
})

test_that("scalar logical arguments reject NA", {
  g <- make_star(5, mode = "in")
  expect_error(
    betweenness_cutoff_impl(g, normalized = NA, cutoff = -1),
    "received NA"
  )
  expect_error(
    betweenness_cutoff_impl(g, normalized = "yes", cutoff = -1),
    "received NA"
  )
})

test_that("scalar integer arguments reject NA and out-of-range values", {
  expect_error(tree_game_impl(n = NA), "received NA")
  expect_error(tree_game_impl(n = NaN), "received NA")
  expect_error(tree_game_impl(n = 1e300), "not representable as an integer")
  expect_error(tree_game_impl(n = Inf), "not representable as an integer")
  expect_error(tree_game_impl(n = 1.5), "not representable as an integer")
})

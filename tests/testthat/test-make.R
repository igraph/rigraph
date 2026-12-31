test_that("make_ works, order of arguments does not matter", {
  g0 <- make_undirected_graph(1:10)
  g1 <- make_(undirected_graph(1:10))
  expect_identical_graphs(g0, g1)

  g2 <- make_(undirected_graph(), 1:10)
  expect_identical_graphs(g0, g2)

  g3 <- make_(1:10, undirected_graph())
  expect_identical_graphs(g0, g3)
})

test_that("make_graph() accepts a two-column matrix or data frame (#1827)", {
  mat <- matrix(c(1, 2, 2, 3, 3, 4), ncol = 2, byrow = TRUE)
  g_mat <- make_graph(mat, directed = FALSE)
  expect_equal(as_edgelist(g_mat), mat)

  df <- data.frame(from = c(1, 2, 3), to = c(2, 3, 4))
  g_df <- make_graph(df, directed = FALSE)
  expect_equal(as_edgelist(g_df), mat)

  # round-trips an edge list without manual transposition (#550)
  g <- make_ring(6)
  expect_isomorphic(make_graph(as_edgelist(g), directed = FALSE), g)
})

test_that("make_graph() warns for 2xn and 2x2 matrices and reads them by column (#1827)", {
  el <- cbind(1, 2:4)
  lifecycle::expect_deprecated(g <- make_graph(t(el), directed = FALSE))
  expect_equal(as_edgelist(g), el)
  lifecycle::expect_deprecated(
    g <- make_graph(matrix(c(1, 2, 3, 4), nrow = 2), directed = FALSE)
  )
  expect_equal(as_edgelist(g), rbind(1:2, 3:4))
})

test_that("make_graph() warning for legacy matrices", {
  rlang::local_options(lifecycle_verbosity = "warning")
  expect_snapshot_igraph(. <- make_graph(t(cbind(1, 2:4)), directed = TRUE))
})

test_that("make_ works with n parameter", {
  g0 <- make_undirected_graph(1:10, n = 15)
  expect_vcount(g0, 15)

  g1 <- make_directed_graph(1:10, n = 15)
  expect_vcount(g1, 15)
})

test_that("sample_ also works", {
  g0 <- make_undirected_graph(1:10)
  g1 <- sample_(undirected_graph(1:10))
  expect_identical_graphs(g0, g1)

  g2 <- sample_(undirected_graph(), 1:10)
  expect_identical_graphs(g0, g2)

  g3 <- sample_(1:10, undirected_graph())
  expect_identical_graphs(g0, g3)
})

test_that("error messages are proper", {
  expect_snapshot_igraph_error(
    {
      make_()
      make_(1:10)

      sample_()
      sample_(1:10)
      sample_(directed_graph(), directed_graph())
    }
  )
})

test_that("we pass arguments unevaluated", {
  g0 <- graph_from_literal(A -+ B:C)
  g1 <- make_(from_literal(A - +B:C))
  expect_identical_graphs(g0, g1)
})

test_that("graph_from_literal() and simple undirected graphs", {
  expect_snapshot({
    graph_from_literal(A - B)
    graph_from_literal(A - B - C)
    graph_from_literal(A - B - C - A)
  })
})

test_that("graph_from_literal() and undirected explosion", {
  expect_snapshot({
    graph_from_literal(A:B:C - D:E, B:D - C:E)
    graph_from_literal(A:B:C - D:E - F:G:H - I - J:K:L:M)
  })
})

test_that("graph_from_literal() and simple directed graphs", {
  expect_snapshot({
    graph_from_literal(A -+ B)
    graph_from_literal(A -+ B -+ C)
    graph_from_literal(A -+ B -+ C -+ A)
    graph_from_literal(A -+ B +- C -+ A)
  })
})

test_that("graph_from_literal() and directed explosion", {
  expect_snapshot({
    graph_from_literal(A:B:C -+ D:E, B:D +- C:E)
    graph_from_literal(A:B:C -+ D:E +- F:G:H -+ I +- J:K:L:M)
  })
})

test_that("graph_from_literal(simplify = FALSE)", {
  expect_snapshot({
    graph_from_literal(1 - 1, 1 - 2, 1 - 2)
    graph_from_literal(1 - 1, 1 - 2, 1 - 2, simplify = FALSE)
  })
})

test_that("empty graph works", {
  empty <- make_empty_graph(directed = TRUE)
  expect_vcount(empty, 0)
  expect_ecount(empty, 0)
})

test_that("make_star works", {
  adj_mat <- matrix(0, 3, 3)
  adj_mat[2:3, 1] <- 1
  expect_isomorphic(
    make_star(3, mode = "in"),
    graph_from_adjacency_matrix(adj_mat)
  )
  expect_isomorphic(
    make_star(3, mode = "out"),
    graph_from_adjacency_matrix(t(adj_mat))
  )
  expect_isomorphic(
    make_star(3, mode = "undirected"),
    graph_from_adjacency_matrix(adj_mat, mode = "max")
  )
})

test_that("make_wheel works", {
  # Wheel with 5 vertices: 1 center + 4 rim vertices
  # The rim should form a cycle, and all rim vertices connect to center
  wheel5 <- make_wheel(5, mode = "undirected")
  expect_vcount(wheel5, 5)
  # 4 edges in the cycle + 4 spokes = 8 edges
  expect_ecount(wheel5, 8)

  # Check that center vertex (default is 1) has degree 4
  expect_equal(degree(wheel5)[1], 4)
  # Check that rim vertices have degree 3 (2 from cycle + 1 to center)
  expect_equal(degree(wheel5)[2:5], rep(3, 4))

  # Test directed versions
  wheel5_out <- make_wheel(5, mode = "out")
  expect_true(is_directed(wheel5_out))

  wheel5_in <- make_wheel(5, mode = "in")
  expect_true(is_directed(wheel5_in))

  # Test with different center
  wheel5_center3 <- make_wheel(5, mode = "undirected", center = 3)
  expect_equal(degree(wheel5_center3)[3], 4)
})

test_that("make_star() and make_wheel() with one vertex give the singleton graph", {
  # igraph/igraph@3d791725e: n = 1 used to give the null graph.
  for (mode in c("in", "out", "undirected")) {
    star1 <- make_star(1, mode = mode)
    expect_vcount(star1, 1)
    expect_ecount(star1, 0)

    wheel1 <- make_wheel(1, mode = mode)
    expect_vcount(wheel1, 1)
    expect_ecount(wheel1, 0)
  }
})

test_that("make_full_graph works", {
  adj_mat <- matrix(1, 3, 3)
  diag(adj_mat) <- 0
  expect_isomorphic(
    make_full_graph(3, directed = TRUE),
    graph_from_adjacency_matrix(adj_mat, mode = "directed")
  )
  expect_isomorphic(
    make_full_graph(3, directed = FALSE),
    graph_from_adjacency_matrix(adj_mat, mode = "undirected")
  )
})

test_that("make_lattice works", {
  lattice_make <- make_lattice(dim = 2, length = 3, periodic = FALSE)
  lattice_elist <- make_empty_graph(n = 9, directed = TRUE) +
    edges(c(
    1, 2,
    1, 4,
    2, 3,
    2, 5,
    3, 6,
    4, 5,
    4, 7,
    5, 6,
    5, 8,
    6, 9,
    7, 8,
    8, 9
  ))
  expect_equal(as_edgelist(lattice_make), as_edgelist(lattice_elist))

  lattice_make_periodic <- make_lattice(dim = 2, length = 3, periodic = TRUE)
  lattice_elist_periodic <- make_empty_graph(n = 9, directed = TRUE) +
    edges(c(
    1, 2,
    1, 4,
    2, 3,
    2, 5,
    1, 3,
    3, 6,
    4, 5,
    4, 7,
    5, 6,
    5, 8,
    4, 6,
    6, 9,
    7, 8,
    1, 7,
    8, 9,
    2, 8,
    7, 9,
    3, 9
  ))
  expect_equal(
    as_edgelist(lattice_make_periodic),
    as_edgelist(lattice_elist_periodic)
  )
})

test_that("make_lattice prints a warning for fractional length)", {
  expect_warning(
    make_lattice(dim = 2, length = sqrt(2000)),
    "`length` was rounded"
  )

  suppressWarnings(
    lattice_rounded <- make_lattice(dim = 2, length = sqrt(2000))
  )
  lattice_integer <- make_lattice(dim = 2, length = 45)
  expect_identical_graphs(lattice_rounded, lattice_integer)
})

test_that("make_graph works", {
  graph_make <- make_graph(1:10, directed = TRUE)
  graph_elist <- make_empty_graph(n = 10, directed = TRUE) + edges(1:10)
  expect_identical_graphs(graph_make, graph_elist)
})

test_that("make_graph accepts an empty vector or NULL", {
  graph_make <- make_graph(c(), directed = TRUE)
  graph_empty <- make_empty_graph(n = 0, directed = TRUE)
  expect_identical_graphs(graph_make, graph_empty)

  graph_make_null <- make_graph(NULL, n = 0, directed = TRUE)
  expect_identical_graphs(graph_make_null, graph_empty)

  graph_make_c <- make_graph(edges = c(), n = 0, directed = TRUE)
  expect_identical_graphs(graph_make_c, graph_empty)
})

test_that("make_graph works for numeric edges and isolates", {
  graph_make <- make_graph(1:10, n = 20, directed = TRUE)
  graph_elist <- make_empty_graph(n = 20, directed = TRUE) + edges(1:10)
  expect_identical_graphs(graph_make, graph_elist)
})

test_that("make_graph handles names", {
  graph_make_names <- make_graph(letters[1:10], directed = TRUE)
  graph_elist_names <- make_empty_graph(directed = TRUE) +
    vertices(letters[1:10]) +
    edges(letters[1:10])
  expect_identical_graphs(graph_make_names, graph_elist_names)
})

test_that("make_graph handles names and isolates", {
  graph_make_iso <- make_graph(letters[1:10], isolates = letters[11:20], directed = TRUE)
  graph_elist_iso <- make_empty_graph(directed = TRUE) +
    vertices(letters[1:20]) +
    edges(letters[1:10])
  expect_identical_graphs(graph_make_iso, graph_elist_iso)
})

test_that("make_graph gives warning for ignored arguments", {
  expect_warning(
    make_graph(letters[1:10], n = 10, directed = TRUE),
    "ignored for edge list with vertex names"
  )
  expect_warning(
    make_graph(1:10, isolates = 11:12, directed = TRUE),
    "ignored for numeric edge list"
  )
})

test_that("compatibility when arguments are not named", {
  # Commit: eb46e5bb252e80780cf3c7f02ca44a57e7469752
  elist <- cbind(1, 3)
  nodes <- 3
  lifecycle::expect_deprecated(
    graph_unnamed_args <- make_graph(as.vector(t(elist)), nodes, FALSE)
  )

  expect_vcount(graph_unnamed_args, 3)
  expect_ecount(graph_unnamed_args, 1)
  expect_false(is_directed(graph_unnamed_args))
})

test_that("make_graph() rejects unknown extra arguments for numeric edges (#2790)", {
  expect_snapshot(error = TRUE, {
    make_graph(c(1, 2), foo = 1)
    make_graph(c(1, 2), 3, TRUE, 4)
    make_graph(c(1, 2), 3, n = 3)
  })
})

test_that("make_empty_graph gives an error for invalid arguments", {
  expect_snapshot_igraph_error(make_empty_graph(NULL))
  expect_snapshot_igraph_error(make_empty_graph("spam"))
  expect_snapshot_igraph_error(make_empty_graph(10, directed = "spam"))
})

test_that("make_graph_atlas works", {
  atlas_124 <- graph_from_atlas(124)
  expect_isomorphic(
    atlas_124,
    make_graph(c(1, 2, 2, 3, 3, 4, 4, 5, 1, 5, 1, 3, 2, 6),
    directed = FALSE
  )
  )
  atlas_234 <- graph_from_atlas(234)
  expect_isomorphic(
    atlas_234,
    make_graph(c(1, 6, 2, 6, 3, 6, 4, 6, 5, 6),
    n = 7,
    directed = FALSE
  )
  )
})

test_that("make_chordal_ring works", {
  chord <- make_chordal_ring(
    15,
    matrix(c(3, 12, 4, 7, 8, 11), nr = 2)
  )
  expect_equal(degree(chord), rep(6, 15))
})

test_that("make_circulant works", {
  # Test basic circulant graph with shift 1 (should be a ring)
  circ <- make_circulant(10, c(1))
  ring <- make_ring(10)
  expect_isomorphic(circ, ring)

  # Test circulant graph with multiple shifts
  circ2 <- make_circulant(6, c(1, 2))
  expect_vcount(circ2, 6)
  # Each vertex should be connected to vertices at distance 1 and 2
  # In undirected graph, degree should be 4 (2 neighbors on each side)
  expect_equal(degree(circ2), rep(4, 6))

  # Test directed circulant graph
  circ_dir <- make_circulant(5, c(1, 2), directed = TRUE)
  expect_true(is_directed(circ_dir))
  expect_vcount(circ_dir, 5)
  # In directed graph, each vertex has out-degree 2
  expect_equal(degree(circ_dir, mode = "out"), rep(2, 5))
  expect_equal(degree(circ_dir, mode = "in"), rep(2, 5))

  # Test empty shifts
  circ_empty <- make_circulant(5, c())
  expect_vcount(circ_empty, 5)
  expect_ecount(circ_empty, 0)
})

test_that("make_line_graph works", {
  graph_ring_n5 <- make_ring(n = 5)
  graph_line_n5 <- make_line_graph(graph_ring_n5)
  expect_isomorphic(graph_line_n5, graph_ring_n5)
})

test_that("make_de_bruijn_graph works", {
  de_bruijn21 <- make_de_bruijn_graph(2, 1)
  de_bruijn22 <- make_de_bruijn_graph(2, 2)
  de_bruijn21_line <- make_line_graph(de_bruijn21)

  expect_isomorphic(
    de_bruijn21_line,
    make_graph(c(
    1, 1, 3, 1, 1, 2, 3, 2, 2, 3,
    4, 3, 2, 4, 4, 4
  ), directed = TRUE)
  )
  expect_isomorphic(de_bruijn22, de_bruijn21_line)
})

test_that("make_bipartite_graph works", {
  igraph_local_seed(42)
  inc_mat_rand <- matrix(sample(0:1, 35, replace = TRUE, prob = c(3, 1)), ncol = 5)

  edges <- unlist(sapply(seq_len(nrow(inc_mat_rand)), function(x) {
    w <- which(inc_mat_rand[x, ] != 0) + nrow(inc_mat_rand)
    if (length(w) != 0) {
      as.vector(rbind(x, w))
    } else {
      numeric()
    }
  }))
  bip_from_make <- make_bipartite_graph(
    seq_len(nrow(inc_mat_rand) + ncol(inc_mat_rand)) > nrow(inc_mat_rand),
    edges
  )
  inc_mat_bip <- as_biadjacency_matrix(bip_from_make)

  expect_equal(inc_mat_bip, inc_mat_rand, ignore_attr = TRUE)
})

test_that("make_bipartite_graph works with vertex names", {
  types <- c(0, 1, 0, 1, 0, 1)
  names(types) <- LETTERS[seq_along(types)]
  edges <- c("A", "B", "C", "D", "E", "F", "A", "D", "D", "E", "B", "C", "C", "F")
  bip_grap <- make_bipartite_graph(types, edges)

  expect_equal(
    V(bip_grap)$name,
    c("A", "B", "C", "D", "E", "F"),
    ignore_attr = TRUE
  )
  expect_equal(
    V(bip_grap)$type,
    c(FALSE, TRUE, FALSE, TRUE, FALSE, TRUE),
    ignore_attr = TRUE
  )

  expect_error(
    make_bipartite_graph(types, c(edges, "Q")),
    "edge vector contains a vertex name that is not found"
  )
})

test_that("make_full_bipartite_graph works", {
  full_bip_star <- make_full_bipartite_graph(5, 1)
  expect_isomorphic(full_bip_star, make_star(6, mode = "undirected"))

  full_bip <- make_full_bipartite_graph(5, 5)
  expect_vcount(full_bip, 10)
  expect_ecount(full_bip, 25)
})

test_that("make_kautz_graph works", {
  kautz <- make_kautz_graph(2, 3)
  expect_equal(kautz$name, "Kautz graph 2-3")
  expect_equal(kautz$m, 2)
  expect_equal(kautz$n, 3)

  el <- as_edgelist(kautz)
  el <- el[order(el[, 1], el[, 2]), ]
  expect_equal(
    el,
    structure(
      c(
      1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6,
      7, 7, 8, 8, 9, 9, 10, 10, 11, 11, 12,
      12, 13, 13, 14, 14, 15, 15, 16, 16, 17,
      17, 18, 18, 19, 19, 20, 20, 21, 21, 22,
      22, 23, 23, 24, 24, 9, 10, 11, 12, 13,
      14, 15, 16, 17, 18, 19, 20, 21, 22, 23,
      24, 1, 2, 3, 4, 5, 6, 7, 8, 17, 18, 19,
      20, 21, 22, 23, 24, 1, 2, 3, 4, 5, 6, 7,
      8, 9, 10, 11, 12, 13, 14, 15, 16
    ),
      dim = c(48L, 2L)
    )
  )
})

test_that("make_graph for notable graphs is case insensitive", {
  levi <- make_graph("Levi")
  Levi <- make_graph("levi")
  expect_identical_graphs(levi, Levi)
})

test_that("spaces are replaced in make_graph for notable graphs", {
  Kite <- make_graph("Krackhardt_Kite")
  kite <- make_graph("Krackhardt kite")
  expect_identical_graphs(Kite, kite)
})

test_that("warnings are given for extra arguments in make_graph for notables", {
  Levi <- make_graph("Levi")
  expect_warning(Levi1 <- make_graph("Levi", n = 10))
  expect_warning(Levi2 <- make_graph("Levi", isolates = "foo"))
  expect_warning(Levi3 <- make_graph("Levi", directed = FALSE))
  expect_identical_graphs(Levi, Levi1)
  expect_identical_graphs(Levi, Levi2)
  expect_identical_graphs(Levi, Levi3)
})

test_that("graph is not updated if not in LHS", {
  g <- make_(
    ring(10),
    with_vertex_(name = LETTERS[1:10]),
    with_edge_(weight = 1:10)
  )

  vs <- V(g)[1:5]
  vs$name <- letters[1:5]
  expect_equal(V(g)$name, LETTERS[1:10])

  es <- E(g)
  es$weight <- 0
  expect_equal(E(g)$weight, 1:10)
})

test_that("graph is updated if in LHS", {
  g <- make_(
    ring(10),
    with_vertex_(name = LETTERS[1:10]),
    with_edge_(weight = 1:10)
  )

  V(g)[1:5]$name <- letters[1:5]
  expect_equal(V(g)$name, c(letters[1:5], LETTERS[6:10]))

  E(g)[1:5]$weight <- 0
  expect_equal(E(g)$weight, c(rep(0, 5), 6:10))
})

test_that("graph_from_lcf() works", {
  g1 <- graph_from_lcf(shifts = c(5L, -5L), n = 12L, repeats = 6L)
  g2 <- make_graph("Franklin")
  expect_isomorphic(g1, g2)
})

test_that("make_full_multipartite() works", {
  # Test basic multipartite graph
  g <- make_full_multipartite(c(2, 3, 4))
  expect_vcount(g, 9)
  expect_ecount(g, 2 * 3 + 2 * 4 + 3 * 4)
  expect_true("type" %in% vertex_attr_names(g))
  expect_equal(V(g)$type, c(rep(1, 2), rep(2, 3), rep(3, 4)))
  expect_false(is_directed(g))

  # Test directed multipartite graph
  g2 <- make_full_multipartite(c(2, 2), directed = TRUE, mode = "out")
  expect_true(is_directed(g2))
  expect_ecount(g2, 4)

  # Test single partition (should have no edges)
  g3 <- make_full_multipartite(5)
  expect_vcount(g3, 5)
  expect_ecount(g3, 0)

  # Test constructor spec form
  g4 <- make_(full_multipartite(c(2, 3)))
  expect_vcount(g4, 5)
  expect_ecount(g4, 6)
})

test_that("make_turan() works", {
  # Test basic Turán graph
  g <- make_turan(10, 3)
  expect_vcount(g, 10)
  expect_true("type" %in% vertex_attr_names(g))
  expect_false(is_directed(g))

  # Check partition sizes are balanced
  types <- V(g)$type
  sizes <- table(types)
  expect_equal(max(sizes) - min(sizes), 1) # Should differ by at most 1

  # Test with n divisible by r
  g2 <- make_turan(9, 3)
  types2 <- V(g2)$type
  sizes2 <- table(types2)
  expect_true(all(sizes2 == 3)) # All partitions should have size 3

  # Test edge cases
  g3 <- make_turan(5, 5) # r equals n
  expect_vcount(g3, 5)
  # When r equals n, each vertex is in its own partition, creating a complete graph
  expect_ecount(g3, 10) # Complete graph K5 has 5*4/2 = 10 edges

  g4 <- make_turan(5, 1) # r = 1, single partition, no edges
  expect_ecount(g4, 0)

  # Test constructor spec form
  g5 <- make_(turan(10, 2))
  expect_vcount(g5, 10)
})

# ---- ellipsis migration: argument coverage ----------------------------

test_that("make_empty_graph() tail arguments and positional recovery", {
  g <- make_empty_graph(3, directed = FALSE)
  expect_false(is_directed(g))
  expect_vcount(g, 3)
  expect_ecount(g, 0)

  lifecycle::expect_deprecated(res <- make_empty_graph(3, FALSE))
  expect_identical_graphs(res, g)
})

test_that("empty_graph() twin forwards tail arguments", {
  expect_identical_graphs(
    make_(empty_graph(4, directed = FALSE)),
    make_empty_graph(4, directed = FALSE)
  )
})

test_that("make_star() tail arguments and positional recovery", {
  g <- make_star(5, mode = "out", center = 3)
  expect_equal(degree(g, mode = "out"), c(0, 0, 4, 0, 0))

  lifecycle::expect_deprecated(res <- make_star(4, "undirected"))
  expect_identical_graphs(res, make_star(4, mode = "undirected"))
})

test_that("star() twin forwards tail arguments", {
  expect_identical_graphs(
    make_(star(5, mode = "out", center = 3)),
    make_star(5, mode = "out", center = 3)
  )
})

test_that("make_full_graph() tail arguments and positional recovery", {
  # directed is exercised above, loops is the remaining tail argument.
  g <- make_full_graph(3, directed = TRUE, loops = TRUE)
  expect_ecount(g, 9)
  expect_equal(sum(which_loop(g)), 3)

  lifecycle::expect_deprecated(res <- make_full_graph(3, TRUE))
  expect_identical_graphs(res, make_full_graph(3, directed = TRUE))
})

test_that("full_graph() twin forwards tail arguments", {
  expect_identical_graphs(
    make_(full_graph(4, directed = TRUE, loops = TRUE)),
    make_full_graph(4, directed = TRUE, loops = TRUE)
  )
})

test_that("make_ring() tail arguments and positional recovery", {
  g <- make_ring(5, directed = TRUE, mutual = TRUE, circular = FALSE)
  expect_true(is_directed(g))
  expect_ecount(g, 8)
  expect_true(all(which_mutual(g)))

  lifecycle::expect_deprecated(res <- make_ring(5, TRUE))
  expect_identical_graphs(res, make_ring(5, directed = TRUE))
})

test_that("ring() twin forwards tail arguments", {
  expect_identical_graphs(
    make_(ring(5, directed = TRUE, mutual = TRUE, circular = FALSE)),
    make_ring(5, directed = TRUE, mutual = TRUE, circular = FALSE)
  )
})

test_that("make_tree() recovers the positional mode argument", {
  # The mode values are exercised in test-trees.R, only recovery is needed here.
  lifecycle::expect_deprecated(res <- make_tree(7, 2, "in"))
  expect_identical_graphs(res, make_tree(7, 2, mode = "in"))
})

test_that("sample_tree() recovers positional tail arguments", {
  # directed and method are exercised in test-trees.R, only recovery is needed here.
  igraph_with_seed(42, {
    lifecycle::expect_deprecated(res <- sample_tree(20, TRUE))
  })
  igraph_with_seed(42, {
    expected <- sample_tree(20, directed = TRUE)
  })
  expect_identical_graphs(res, expected)
})

test_that("make_chordal_ring() tail arguments and positional recovery", {
  w <- matrix(c(3, 12, 4, 7, 8, 11), nrow = 2)
  g <- make_chordal_ring(15, w, directed = TRUE)
  expect_true(is_directed(g))
  expect_vcount(g, 15)

  lifecycle::expect_deprecated(res <- make_chordal_ring(15, w, TRUE))
  expect_identical_graphs(res, g)
})

test_that("chordal_ring() twin forwards tail arguments", {
  w <- matrix(c(3, 12, 4, 7, 8, 11), nrow = 2)
  expect_identical_graphs(
    make_(chordal_ring(15, w, directed = TRUE)),
    make_chordal_ring(15, w, directed = TRUE)
  )
})

test_that("make_circulant() recovers the positional directed argument", {
  # directed is exercised above, only recovery is needed here.
  lifecycle::expect_deprecated(res <- make_circulant(5, c(1, 2), TRUE))
  expect_identical_graphs(res, make_circulant(5, c(1, 2), directed = TRUE))
})

test_that("circulant() twin forwards tail arguments", {
  expect_identical_graphs(
    make_(circulant(6, c(1, 2), directed = TRUE)),
    make_circulant(6, c(1, 2), directed = TRUE)
  )
})

test_that("make_full_bipartite_graph() tail arguments and positional recovery", {
  g <- make_full_bipartite_graph(2, 3, directed = TRUE, mode = "in")
  expect_true(is_directed(g))
  expect_ecount(g, 6)
  # With mode = "in" all edges point from the second partition to the first.
  expect_equal(degree(g, mode = "in"), c(3, 3, 0, 0, 0))

  lifecycle::expect_deprecated(res <- make_full_bipartite_graph(2, 3, TRUE))
  expect_identical_graphs(res, make_full_bipartite_graph(2, 3, directed = TRUE))
})

test_that("full_bipartite_graph() twin forwards tail arguments", {
  expect_identical_graphs(
    make_(full_bipartite_graph(2, 3, directed = TRUE, mode = "in")),
    make_full_bipartite_graph(2, 3, directed = TRUE, mode = "in")
  )
})

test_that("make_bipartite_graph() tail arguments and positional recovery", {
  types <- c(FALSE, FALSE, TRUE)
  edges <- c(1, 3, 2, 3)
  g <- make_bipartite_graph(types, edges, directed = TRUE)
  expect_true(is_directed(g))
  expect_ecount(g, 2)

  lifecycle::expect_deprecated(res <- make_bipartite_graph(types, edges, TRUE))
  expect_identical_graphs(res, g)
})

test_that("bipartite_graph() twin forwards tail arguments", {
  types <- c(FALSE, FALSE, TRUE)
  edges <- c(1, 3, 2, 3)
  expect_identical_graphs(
    make_(bipartite_graph(types, edges, directed = TRUE)),
    make_bipartite_graph(types, edges, directed = TRUE)
  )
})

test_that("make_full_multipartite() recovers the positional directed argument", {
  # directed and mode are exercised above, only recovery is needed here.
  lifecycle::expect_deprecated(res <- make_full_multipartite(c(2, 2), TRUE))
  expect_identical_graphs(res, make_full_multipartite(c(2, 2), directed = TRUE))
})

test_that("full_multipartite() twin forwards tail arguments", {
  expect_identical_graphs(
    make_(full_multipartite(c(2, 3), directed = TRUE, mode = "out")),
    make_full_multipartite(c(2, 3), directed = TRUE, mode = "out")
  )
})

test_that("make_full_citation_graph() tail arguments and positional recovery", {
  g <- make_full_citation_graph(4, directed = FALSE)
  expect_false(is_directed(g))
  expect_ecount(g, 6)

  lifecycle::expect_deprecated(res <- make_full_citation_graph(4, FALSE))
  expect_identical_graphs(res, g)
})

test_that("full_citation_graph() twin forwards tail arguments", {
  expect_identical_graphs(
    make_(full_citation_graph(4, directed = FALSE)),
    make_full_citation_graph(4, directed = FALSE)
  )
})

test_that("realize_degseq() recovers positional tail arguments", {
  # allowed.edge.types and method are exercised in test-degseq.R,
  # only recovery is needed here.
  # The degree sequence c(4, 2) is only realizable with loops and multi-edges,
  # so the recovered value has a visible effect.
  lifecycle::expect_deprecated(res <- realize_degseq(c(4, 2), NULL, "all"))
  expect_identical_graphs(
    res,
    realize_degseq(c(4, 2), allowed_edge_types = "all")
  )
})

test_that("realize_bipartite_degseq() gives the first partition type FALSE", {
  g <- realize_bipartite_degseq(c(2, 2), c(1, 1, 1, 1))
  expect_equal(V(g)$type, c(FALSE, FALSE, TRUE, TRUE, TRUE, TRUE))
  # The first partition becomes the rows of the biadjacency matrix
  expect_equal(dim(as_biadjacency_matrix(g)), c(2, 4))
})

test_that("snake_case renames in realize_*degseq() recover the legacy dotted names", {
  expect_legacy_arg(realize_degseq, list(), "out.deg", "out_deg", c(2, 2, 2))
  expect_legacy_arg(realize_degseq, list(c(1, 1)), "in.deg", "in_deg", c(1, 1))
  expect_legacy_arg(
    realize_degseq,
    list(c(2, 2, 2)),
    "allowed.edge.types",
    "allowed_edge_types",
    "all"
  )
  expect_legacy_arg(
    realize_bipartite_degseq,
    list(c(1, 1), c(2)),
    "allowed.edge.types",
    "allowed_edge_types",
    "multiple"
  )
})

test_that("tree and degree-sequence constructors rename `method` to `algorithm`", {
  expect_legacy_arg(sample_tree, list(10), "method", "algorithm", "prufer")
  expect_legacy_arg(
    realize_degseq,
    list(c(2, 2, 2)),
    "method",
    "algorithm",
    "largest"
  )
  expect_legacy_arg(
    realize_bipartite_degseq,
    list(c(1, 1), 2),
    "method",
    "algorithm",
    "largest"
  )
})

test_that("a defaulted directedness in constructors warns about the coming change (#519)", {
  rlang::local_options(lifecycle_verbosity = "warning")

  expect_snapshot_igraph({
    . <- make_tree(7)
    . <- make_graph(c(1, 2))
  })
  lifecycle::expect_deprecated(make_empty_graph(3))
  lifecycle::expect_deprecated(make_star(4))
  lifecycle::expect_deprecated(sample_pa(5))

  expect_no_warning(make_tree(7, mode = "undirected"))
  expect_no_warning(make_graph(c(1, 2), directed = FALSE))
  expect_no_warning(make_graph("Zachary"))
  expect_no_warning(make_ring(4))
})

test_that("with_vertex_(), with_edge_() and with_graph_() see local variables", {
  f <- function() {
    lbl <- c("a", "b", "c")
    w <- 4:6
    k <- 5
    make_(
      ring(3),
      with_vertex_(name = lbl),
      with_edge_(weight = w),
      with_graph_(n = k)
    )
  }
  g <- f()
  expect_equal(V(g)$name, c("a", "b", "c"))
  expect_equal(E(g)$weight, 4:6)
  expect_equal(g$n, 5)

  h <- function() {
    sz <- 4
    sample_(gnp(sz, 0), with_vertex_(size = sz), with_graph_(n = sz))
  }
  g2 <- h()
  expect_equal(V(g2)$size, rep(4, 4))
  expect_equal(g2$n, 4)
})

test_that("constructor modifiers prefer local over global variables", {
  assign("modifier_lbl_3204", c("x", "y", "z"), envir = globalenv())
  withr::defer(rm("modifier_lbl_3204", envir = globalenv()))

  # Globals still resolve.
  g <- make_(ring(3), with_vertex_(name = modifier_lbl_3204))
  expect_equal(V(g)$name, c("x", "y", "z"))

  # A local variable wins over a global one of the same name.
  f <- function() {
    modifier_lbl_3204 <- c("a", "b", "c")
    make_(ring(3), with_vertex_(name = modifier_lbl_3204))
  }
  expect_equal(V(f())$name, c("a", "b", "c"))
})

test_that("constructor modifiers reject unnamed attributes", {
  expect_snapshot(make_(ring(3), with_vertex_("a")), error = TRUE)
  expect_snapshot(sample_(gnp(3, 0), with_edge_(1, weight = 2)), error = TRUE)
  expect_error(make_(ring(3), with_graph_("a")), "must be named")
})

test_that("constructor modifiers support injection and empty calls", {
  val <- "a"
  g <- make_(ring(3), with_graph_(foo = !!val))
  expect_equal(g$foo, "a")
  expect_identical_graphs(make_(ring(3), with_vertex_()), make_ring(3))
})

test_that("make_full_bipartite_graph() keeps its graph attributes", {
  local_igraph_options(add.params = TRUE)
  g <- make_full_bipartite_graph(2, 3)
  expect_equal(g$n1, 2)
  expect_equal(g$n2, 3)
  expect_equal(g$mode, "all")

  g_in <- make_full_bipartite_graph(2, 3, directed = TRUE, mode = "in")
  expect_equal(g_in$mode, "in")

  # "total" is accepted as a synonym of "all", as by full_bipartite_impl().
  g_total <- make_full_bipartite_graph(2, 2, directed = TRUE, mode = "total")
  expect_equal(g_total$mode, "all")
  expect_ecount(g_total, 8)
})

test_that("make_wheel() stores a single `mode` graph attribute", {
  expect_equal(make_wheel(5, mode = "out")$mode, "out")
  expect_equal(make_wheel(5, mode = "undirected")$mode, "undirected")
  lifecycle::expect_deprecated(g <- make_wheel(5))
  expect_equal(g$mode, "in")
})

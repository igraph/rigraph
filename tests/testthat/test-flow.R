test_that("min_cut() works -- value.only=FALSE", {
  g_twosquares <- make_graph(c(1, 2, 2, 3, 3, 4, 1, 6, 6, 5, 5, 4, 4, 1), directed = TRUE)
  E(g_twosquares)$capacity <- c(3, 1, 2, 10, 1, 3, 2)
  mc <- min_cut(g_twosquares, value_only = FALSE)

  expect_equal(mc$value, 1)
  expect_equal(as.vector(mc$cut), 2)
  expect_equal(as.vector(mc$partition1), 2)
  expect_equal(as.vector(mc$partition2), c(1, 3:6))
})

test_that("min_cut() works -- value.only=TRUE", {
  g_twosquares <- make_graph(c(1, 2, 2, 3, 3, 4, 1, 6, 6, 5, 5, 4, 4, 1), directed = TRUE)
  E(g_twosquares)$capacity <- c(3, 1, 2, 10, 1, 3, 2)
  mc <- min_cut(g_twosquares, value_only = TRUE)

  expect_equal(mc, 1)
})

test_that("min_cut() works -- value.only=FALSE source/target", {
  g_twosquares <- make_graph(c(1, 2, 2, 3, 3, 4, 1, 6, 6, 5, 5, 4, 4, 1), directed = TRUE)
  E(g_twosquares)$capacity <- c(3, 1, 2, 10, 1, 3, 2)
  mc <- min_cut(g_twosquares, source = 1, target = 4, value_only = FALSE)

  expect_equal(mc$value, 2)
  expect_equal(as.vector(mc$cut), c(2, 5))
  expect_equal(as.vector(mc$partition1), c(1, 2, 6))
  expect_equal(as.vector(mc$partition2), c(3, 4, 5))
})

test_that("min_cut() works -- value.only=TRUE", {
  g_twosquares <- make_graph(c(1, 2, 2, 3, 3, 4, 1, 6, 6, 5, 5, 4, 4, 1), directed = TRUE)
  E(g_twosquares)$capacity <- c(3, 1, 2, 10, 1, 3, 2)
  mc <- min_cut(g_twosquares, source = 1, target = 4, value_only = TRUE)

  expect_equal(mc, 2)
})


test_that("min_cut() errors work", {
  g_ring <- make_ring(5, directed = TRUE, circular = TRUE)
  E(g_ring)$capacity <- c(1, 2, 3, 4, 5)
  expect_error(min_cut(g_ring, source = 1))
  expect_error(min_cut(g_ring, target = 1))
})

test_that("min_cut() error says source and target go together (#3206)", {
  g_ring <- make_ring(5)
  expect_snapshot(error = TRUE, min_cut(g_ring, source = 1))
  expect_snapshot(error = TRUE, min_cut(g_ring, target = 1))
})

test_that("min_cut() returns a valid partition for a zero-capacity cut", {
  # igraph/igraph@866bcf898: an undirected zero-capacity minimum cut made the
  # partition read past the end of the merge history. The path with a
  # zero-capacity edge is the regression check; the disconnected graph also
  # passed before the fix.
  sorted_partitions <- function(mc) {
    parts <- list(
      sort(as.vector(mc$partition1)),
      sort(as.vector(mc$partition2))
    )
    parts[order(vapply(parts, min, numeric(1)))]
  }

  g_disconnected <- make_graph(c(1, 2, 3, 4), directed = FALSE)
  mc <- min_cut(g_disconnected, value_only = FALSE)
  expect_equal(mc$value, 0)
  expect_length(mc$cut, 0)
  expect_equal(sorted_partitions(mc), list(c(1, 2), c(3, 4)))

  g_path <- make_graph(c(1, 2, 2, 3, 3, 4), directed = FALSE)
  mc <- min_cut(g_path, capacity = c(1, 0, 1), value_only = FALSE)
  expect_equal(mc$value, 0)
  expect_equal(as.vector(mc$cut), 2)
  expect_equal(sorted_partitions(mc), list(c(1, 2), c(3, 4)))
})

test_that("st_cuts() works", {
  g_path <- graph_from_literal(a -+ b -+ c -+ d -+ e)
  all_cuts_path <- st_cuts(g_path, source = "a", target = "e")
  expect_equal(unvs(all_cuts_path$cuts), list(1, 2, 3, 4))
  expect_equal(unvs(all_cuts_path$partition1s), list(1, 1:2, 1:3, 1:4))

  g_star_v7 <- graph_from_literal(s -+ a:b -+ t, a -+ 1:2:3 -+ b)
  all_cuts_star_v7 <- st_cuts(g_star_v7, source = "s", target = "t")
  expect_equal(
    unvs(all_cuts_star_v7$cuts),
    list(
      1:2,
      c(1, 4),
      c(2, 3, 5, 6, 7),
      c(2, 3, 5, 6, 10),
      c(2, 3, 5, 7, 9),
      c(2, 3, 5, 9, 10),
      c(2, 3, 6, 7, 8),
      c(2, 3, 6, 8, 10),
      c(2, 3, 7, 8, 9),
      c(2, 3, 8, 9, 10),
      3:4
    )
  )
  expect_equal(
    unvs(all_cuts_star_v7$partition1s),
    list(
      1,
      c(1, 3),
      1:2,
      c(1, 2, 7),
      c(1, 2, 6),
      c(1, 2, 6, 7),
      c(1, 2, 5),
      c(1, 2, 5, 7),
      c(1, 2, 5, 6),
      c(1, 2, 5, 6, 7),
      c(1, 2, 5, 6, 7, 3)
    )
  )

  g_star_v9 <- graph_from_literal(s -+ a:b -+ t, a -+ 1:2:3:4:5 -+ b)
  all_cuts_star_v9 <- st_min_cuts(g_star_v9, source = "s", target = "t")
  expect_equal(all_cuts_star_v9$value, 2)
  expect_equal(unvs(all_cuts_star_v9$cuts), list(1:2, c(1, 4), 3:4))
  expect_equal(
    unvs(all_cuts_star_v9$partition1s),
    list(1, c(1, 3), c(1, 3, 2, 9, 8, 7, 6, 5))
  )
})

test_that("st_cuts() and st_min_cuts() work on graphs with more than 32 vertices", {
  # igraph/igraph@decaae3dc: with R's int-based igraph_bool_t, the upper half
  # of a 64-bit mask was lost, so these recursed infinitely beyond 32 vertices.
  g_path <- make_ring(40, directed = TRUE, circular = FALSE)

  all_cuts <- st_cuts(g_path, source = 1, target = 40)
  expect_length(all_cuts$cuts, 39)
  expect_setequal(unlist(unvs(all_cuts$cuts)), 1:39)
  expect_setequal(lengths(all_cuts$partition1s), 1:39)

  min_cuts <- st_min_cuts(g_path, source = 1, target = 40)
  expect_equal(min_cuts$value, 1)
  expect_length(min_cuts$cuts, 39)
  expect_setequal(unlist(unvs(min_cuts$cuts)), 1:39)
})

test_that("st_cuts errors work", {
  g_path <- graph_from_literal(a -+ b -+ c -+ d -+ e)

  expect_snapshot_igraph_error(st_cuts(g_path, source = "a", target = NULL))
  expect_snapshot_igraph_error(st_cuts(g_path, source = NULL, target = "a"))
  expect_snapshot_igraph_error(
    st_min_cuts(g_path, source = "a", target = NULL)
  )
  expect_snapshot_igraph_error(
    st_min_cuts(g_path, source = NULL, target = "a")
  )
})

test_that("max_flow works", {
  edge_mat <- rbind(
    c(1, 3, 3),
    c(3, 4, 1),
    c(4, 2, 2),
    c(1, 5, 1),
    c(5, 6, 2),
    c(6, 2, 10)
  )
  colnames(edge_mat) <- c("from", "to", "capacity")
  g_ring_acyc <- graph_from_data_frame(as.data.frame(edge_mat))
  flow <- max_flow(g_ring_acyc, source = "1", target = "2")
  expect_equal(flow$value, 2)
  expect_equal(as.vector(flow$flow), rep(1, 6))
  expect_setequal(as.vector(flow$cut), c(2, 4))
  expect_setequal(as.vector(flow$partition1), 1:2)
  expect_setequal(as.vector(flow$partition2), 3:6)
})

test_that("vertex_connectivity() of the null and the singleton graph is 0", {
  # igraph/igraph@b3a069a2c: the null graph gave -1 with checks = FALSE, a
  # directed singleton with a self-loop gave 1 with checks = TRUE.
  # Upstream notes that these values may be revised.
  graphs <- list(
    make_empty_graph(0, directed = FALSE),
    make_empty_graph(0, directed = TRUE),
    make_empty_graph(1, directed = FALSE),
    make_graph(c(1, 1), directed = TRUE)
  )
  for (g in graphs) {
    expect_equal(vertex_connectivity(g, checks = TRUE), 0)
    expect_equal(vertex_connectivity(g, checks = FALSE), 0)
  }
})

test_that("vertex_connectivity() works", {
  g_path <- make_ring(5, circular = FALSE)
  expect_equal(vertex_connectivity(g_path), 1)

  g_disconnect <- make_graph(edges = c(1, 2, 3, 4), directed = FALSE)
  expect_equal(vertex_connectivity(g_disconnect), 0)

  g_ring <- make_ring(5, circular = TRUE)
  expect_equal(vertex_connectivity(g_ring, source = 1, target = 4), 2)
})

test_that("vertex_connectivity error works", {
  g_path <- make_ring(5, circular = FALSE)
  expect_snapshot_igraph_error(vertex_connectivity(g_path, source = 1))
})

test_that("edge_connectivity works", {
  g_full <- make_full_graph(5)
  expect_equal(edge_connectivity(g_full), 4)
  expect_equal(edge_connectivity(g_full, source = 1, target = 2), 4)

  g_path <- make_ring(5, directed = TRUE, circular = FALSE)
  expect_equal(edge_connectivity(g_path), 0)
  expect_equal(edge_connectivity(g_path, source = 1, target = 3), 1)
})

test_that("edge_connectivity works -- names", {
  g_kite <- graph_from_literal(
    Andre - Beverly:Carol:Diane:Fernando,
    Beverly - Andre:Diane:Ed:Garth,
    Carol - Andre:Diane:Fernando,
    Diane - Andre:Beverly:Carol:Ed:Fernando:Garth,
    Ed - Beverly:Diane:Garth,
    Fernando - Andre:Carol:Diane:Garth:Heather,
    Garth - Beverly:Diane:Ed:Fernando:Heather,
    Heather - Fernando:Garth:Ike,
    Ike - Heather:Jane,
    Jane - Ike
  )

  ec1 <- edge_connectivity(g_kite, source = "Heather", target = "Andre")
  expect_equal(ec1, 2)
  ec2 <- edge_connectivity(g_kite, source = "Garth", target = "Andre")
  expect_equal(ec2, 4)
  ec3 <- edge_connectivity(g_kite, source = "Garth", target = "Ike")
  expect_equal(ec3, 1)
})

test_that("edge_connectivity error works", {
  g_path <- make_ring(5, circular = FALSE)
  expect_snapshot_igraph_error(edge_connectivity(g_path, source = 1))
})

test_that("edge_disjoint_paths works", {
  g_full <- make_full_graph(5)
  expect_equal(edge_disjoint_paths(g_full, source = 1, target = 2), 4)

  g_path <- make_ring(5, directed = TRUE, circular = FALSE)
  expect_equal(edge_disjoint_paths(g_path, source = 1, target = 3), 1)
})

test_that("edge_disjoint_paths error works", {
  g_path <- make_ring(5, circular = FALSE)
  expect_snapshot_igraph_error(
    edge_disjoint_paths(g_path, source = 1, target = NULL)
  )
  expect_snapshot_igraph_error(
    edge_disjoint_paths(g_path, source = NULL, target = 1)
  )
})

test_that("vertex_disjoint_paths works", {
  g_full <- make_full_graph(5)
  expect_equal(vertex_disjoint_paths(g_full, source = 1, target = 2), 4)

  g_path <- make_ring(5, directed = TRUE, circular = FALSE)
  expect_equal(vertex_disjoint_paths(g_path, source = 1, target = 3), 1)
})

test_that("vertex_disjoint_paths error works", {
  g_path <- make_ring(5, circular = FALSE)
  expect_snapshot_igraph_error(vertex_disjoint_paths(g_path, source = 1))
})

test_that("adhesion works", {
  g_full <- make_full_graph(5)
  expect_equal(adhesion(g_full), 4)

  g_path <- make_ring(5, directed = TRUE, circular = FALSE)
  expect_equal(adhesion(g_path), 0)
})

test_that("vertex_disjoint_paths error works", {
  g_path <- make_ring(5, circular = FALSE)
  expect_snapshot_igraph_error(vertex_disjoint_paths(g_path, source = 1))
})


test_that("dominator_tree works", {
  g_tree <- graph_from_edgelist(
    matrix(c(1, 2, 2, 3, 3, 4, 2, 5, 5, 6), byrow = TRUE, ncol = 2),
    directed = TRUE
  )
  dom_tree_tree <- dominator_tree(g_tree, 1)

  expect_equal(dom_tree_tree$dom[2], 1)
  expect_equal(dom_tree_tree$dom[3], 2)
  expect_equal(dom_tree_tree$dom[5], 2)
  expect_equal(dom_tree_tree$dom[6], 5)

  g_one_vertex <- make_empty_graph(n = 1, directed = TRUE)
  dom_tree_one <- dominator_tree(g_one_vertex, 1)

  expect_equal(dom_tree_one$dom[1], -1)
})

test_that("dominator_tree() gives NaN for unreachable vertices (#3205)", {
  g <- graph_from_literal(A -+ B, B -+ C, A -+ C, D -+ E)
  res <- dominator_tree(g, root = "A")
  expect_equal(res$dom, c(-1, 1, 1, NaN, NaN))
  expect_true(all(is.nan(res$dom[as.vector(res$leftout)])))
})

test_that("dominator_tree errors work", {
  g_tree <- graph_from_edgelist(
    matrix(c(1, 2, 2, 3, 3, 4, 2, 5, 5, 6), byrow = TRUE, ncol = 2),
    directed = TRUE
  )
  expect_snapshot_igraph_error(dominator_tree(g_tree))
  expect_snapshot_igraph_error(dominator_tree(g_tree, root = NULL))
})

test_that("dominator_tree works -- legacy", {
  g <- graph_from_literal(
    R -+ A:B:C, A -+ D, B -+ A:D:E, C -+ F:G, D -+ L,
    E -+ H, F -+ I, G -+ I:J, H -+ E:K, I -+ K, J -+ I,
    K -+ I:R, L -+ H
  )
  dtree <- dominator_tree(g, root = "R")
  names <- c("$root", V(g)$name)
  dtree$dom <- names[ifelse(dtree$dom < 0, 1, dtree$dom + 1)]
  dtree$leftout <- V(g)$name[dtree$leftout]
  expect_equal(
    dtree$dom,
    c("$root", "R", "R", "R", "R", "R", "C", "C", "D", "R", "R", "G", "R")
  )
  expect_equal(dtree$leftout, character())
  expect_equal(
    as_edgelist(dtree$domtree),
    structure(
      c("R", "R", "R", "R", "R", "C", "C", "D", "R", "R", "G", "R", "A", "B", "C", "D", "E", "F", "G", "L", "H", "I", "J", "K"),
      dim = c(12L, 2L)
    )
  )
})

test_that("min_st_separators works", {
  g_zachary <- make_graph("Zachary")
  msts <- min_st_separators(g_zachary)
  is <- sapply(msts, is_separator, graph = g_zachary)
  expect_true(unique(is))

  ## TODO: check that it is minimal
})

test_that("min_st_separators() works for the note case", {
  g_note <- make_graph(~ 0 - 1 - 2 - 3 - 4 - 1)
  expect_snapshot(
    min_st_separators(g_note),
    transform = function(x) gsub("from.*", "from something", x)
  )
})

test_that("Minimal s-t separators work", {
  # bug 1033045
  g <- graph_from_literal(a - -1:3 - -5 - -2:4 - -b, 1 - -2, 3 - -4)
  stsep <- min_st_separators(g)
  ims <- sapply(stsep, is_min_separator, graph = g)
  expect_equal(ims, rep(TRUE, 9))
})

test_that("min_separators works", {
  camp <- graph_from_literal(
    Harry:Steve:Don:Bert - Harry:Steve:Don:Bert,
    Pam:Brazey:Carol:Pat - Pam:Brazey:Carol:Pat,
    Holly - Carol:Pat:Pam:Jennie:Bill,
    Bill - Pauline:Michael:Lee:Holly,
    Pauline - Bill:Jennie:Ann,
    Jennie - Holly:Michael:Lee:Ann:Pauline,
    Michael - Bill:Jennie:Ann:Lee:John,
    Ann - Michael:Jennie:Pauline,
    Lee - Michael:Bill:Jennie,
    Gery - Pat:Steve:Russ:John,
    Russ - Steve:Bert:Gery:John,
    John - Gery:Russ:Michael
  )
  camp <- simplify(camp)
  sep <- min_separators(camp)
  expect_true(all(sapply(sep, is_min_separator, graph = camp)))
})

test_that("adhesion works", {
  karate <- make_graph("Zachary")
  expect_equal(adhesion(karate), 1)
  expect_equal(cohesion(karate), 1)

  kite <- graph_from_literal(
    Andre - Beverly:Carol:Diane:Fernando,
    Beverly - Andre:Diane:Ed:Garth,
    Carol - Andre:Diane:Fernando,
    Diane - Andre:Beverly:Carol:Ed:Fernando:Garth,
    Ed - Beverly:Diane:Garth,
    Fernando - Andre:Carol:Diane:Garth:Heather,
    Garth - Beverly:Diane:Ed:Fernando:Heather,
    Heather - Fernando:Garth:Ike,
    Ike - Heather:Jane,
    Jane - Ike
  )

  expect_equal(adhesion(kite), 1)
  expect_equal(cohesion(kite), 1)

  camp <- graph_from_literal(
    Harry:Steve:Don:Bert - Harry:Steve:Don:Bert,
    Pam:Brazey:Carol:Pat - Pam:Brazey:Carol:Pat,
    Holly - Carol:Pat:Pam:Jennie:Bill,
    Bill - Pauline:Michael:Lee:Holly,
    Pauline - Bill:Jennie:Ann,
    Jennie - Holly:Michael:Lee:Ann:Pauline,
    Michael - Bill:Jennie:Ann:Lee:John,
    Ann - Michael:Jennie:Pauline,
    Lee - Michael:Bill:Jennie,
    Gery - Pat:Steve:Russ:John,
    Russ - Steve:Bert:Gery:John,
    John - Gery:Russ:Michael
  )

  expect_equal(adhesion(camp), 2)
  expect_equal(cohesion(camp), 2)
})

# ---- ellipsis migration: argument coverage ----------------------------

test_that("min_cut() tail arguments and legacy positional recovery", {
  g <- make_graph(c(1, 2, 2, 3, 3, 4, 1, 6, 6, 5, 5, 4, 4, 1), directed = TRUE)
  cap <- c(3, 1, 2, 10, 1, 3, 2)

  # The capacity argument is used directly, no capacity edge attribute needed.
  res <- min_cut(g, source = 1, target = 4, capacity = cap, value_only = FALSE)
  expect_equal(res$value, 2)
  expect_equal(as.vector(res$cut), c(2, 5))

  lifecycle::expect_deprecated(res2 <- min_cut(g, 1, 4, cap, FALSE))
  expect_equal(
    res2,
    min_cut(g, source = 1, target = 4, capacity = cap, value_only = FALSE)
  )
})

test_that("max_flow() tail arguments and legacy positional recovery", {
  g <- make_graph(c(1, 2, 2, 3), directed = TRUE)

  # The first explicit capacity is the bottleneck of the single path.
  res <- max_flow(g, source = 1, target = 3, capacity = c(2, 5))
  expect_equal(res$value, 2)
  expect_equal(as.vector(res$flow), c(2, 2))

  lifecycle::expect_deprecated(res2 <- max_flow(g, 1, 3, c(2, 5)))
  expect_equal(res2, max_flow(g, source = 1, target = 3, capacity = c(2, 5)))
})

test_that("st_min_cuts() tail arguments and legacy positional recovery", {
  g <- graph_from_literal(a -+ b -+ c)

  # With these capacities only the cheaper second edge is a minimum cut.
  res <- st_min_cuts(g, source = "a", target = "c", capacity = c(2, 1))
  expect_equal(res$value, 1)
  expect_equal(unvs(res$cuts), list(2))

  lifecycle::expect_deprecated(res2 <- st_min_cuts(g, "a", "c", c(2, 1)))
  expect_equal(
    res2,
    st_min_cuts(g, source = "a", target = "c", capacity = c(2, 1))
  )
})

test_that("vertex_connectivity() tail arguments and legacy positional recovery", {
  g <- make_ring(5)

  # Disabling the quick degree checks must not change the result.
  expect_equal(vertex_connectivity(g, checks = FALSE), 2)

  lifecycle::expect_deprecated(
    res <- vertex_connectivity(g, NULL, NULL, FALSE)
  )
  expect_identical(res, vertex_connectivity(g, checks = FALSE))
})

test_that("edge_connectivity() tail arguments and legacy positional recovery", {
  g <- make_ring(5)

  # Disabling the quick degree checks must not change the result.
  expect_equal(edge_connectivity(g, checks = FALSE), 2)

  lifecycle::expect_deprecated(
    res <- edge_connectivity(g, NULL, NULL, FALSE)
  )
  expect_identical(res, edge_connectivity(g, checks = FALSE))
})

test_that("adhesion() tail arguments and legacy positional recovery", {
  g <- make_full_graph(5)

  # Disabling the quick degree checks must not change the result.
  expect_equal(adhesion(g, checks = FALSE), 4)

  lifecycle::expect_deprecated(res <- adhesion(g, FALSE))
  expect_identical(res, adhesion(g, checks = FALSE))
})

test_that("dominator_tree() tail arguments and legacy positional recovery", {
  # A directed path 1 -> 2 -> 3 -> 4.
  g <- make_ring(4, directed = TRUE, circular = FALSE)

  # mode = "in" reverses all edge directions, so vertex 4 dominates the path.
  res <- dominator_tree(g, root = 4, mode = "in")
  expect_equal(res$dom, c(2, 3, 4, -1))
  expect_length(res$leftout, 0)

  # The default mode = "out" follows the original directions from vertex 1.
  expect_equal(dominator_tree(g, root = 1)$dom, c(-1, 1, 2, 3))

  lifecycle::expect_deprecated(res2 <- dominator_tree(g, 4, "in"))
  ref <- dominator_tree(g, root = 4, mode = "in")
  expect_identical(res2$dom, ref$dom)
  expect_identical_graphs(res2$domtree, ref$domtree)
})

test_that("min_cut(value.only = ) is renamed to `value_only`", {
  g <- make_ring(5)
  expect_legacy_arg(min_cut, list(g), "value.only", "value_only", FALSE)
})

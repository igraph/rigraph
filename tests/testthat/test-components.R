test_that("components works", {
  igraph_local_seed(42)

  random_largest_component <- function(n) {
    largest_component(sample_gnp(n, 1 / n))
  }

  random_lg_list <- lapply(1:30, function(x) {
    random_largest_component(sample(100, 1))
  })
  lg_size <- sapply(random_lg_list, vcount)

  dis_union <- disjoint_union(random_lg_list)
  clu <- components(dis_union)

  expect_equal(as.numeric(table(clu$membership)), clu$csize)
  expect_equal(sort(clu$csize), sort(lg_size))
  expect_length(random_lg_list, clu$no)
})

test_that("components names results", {
  g <- make_ring(10) + make_full_graph(5)
  V(g)$name <- letters[1:15]

  clu <- components(g)
  expect_named(clu$membership, letters[1:15])
})

test_that("is_connected works", {
  ring <- make_ring(10)
  expect_true(is_connected(ring))

  g <- make_ring(10) + make_full_graph(5)
  expect_false(is_connected(g))
})

test_that("is_connected returns FALSE for the null graph", {
  empty <- make_empty_graph(0, directed = TRUE)
  expect_false(is_connected(empty))
})

test_that("decompose works", {
  igraph_local_seed(42)
  gnp <- sample_gnp(1000, 1 / 1500)
  gnp_decomposed <- decompose(gnp)
  gnp_comps <- components(gnp)
  Gsizes <- sapply(gnp_decomposed, vcount)
  expect_equal(sort(gnp_comps$csize), sort(Gsizes))
})

test_that("decompose works for many components", {
  large_empty <- make_empty_graph(5001, directed = TRUE)
  large_empty_decompose <- decompose(large_empty)
  expect_length(large_empty_decompose, 5001)
})

test_that("decompose works for many components and attributes", {
  large_empty <- make_empty_graph(5001, directed = TRUE)
  V(large_empty)$name <- seq_len(vcount(large_empty))
  large_empty_decompose <- decompose(large_empty)
  expect_length(large_empty_decompose, 5001)
})

test_that("decompose keeps attributes", {
  g <- make_ring(10) + make_ring(5)
  V(g)$name <- letters[1:(10 + 5)]
  # jarl-ignore apply_paste: as_edgelist() returns a matrix, not a data frame
  E(g)$name <- apply(as_edgelist(g), 1, paste, collapse = "-")
  g_decompose <- decompose(g)
  g_decompose <- g_decompose[order(sapply(g_decompose, vcount))]

  expect_length(g_decompose, 2)
  expect_equal(sapply(g_decompose, vcount), c(5, 10))
  expect_equal(V(g_decompose[[1]])$name, letters[1:5 + 10])
  expect_equal(V(g_decompose[[2]])$name, letters[1:10])
  # jarl-ignore apply_paste: as_edgelist() returns a matrix, not a data frame
  e1 <- apply(as_edgelist(g_decompose[[1]]), 1, paste, collapse = "-")
  # jarl-ignore apply_paste: as_edgelist() returns a matrix, not a data frame
  e2 <- apply(as_edgelist(g_decompose[[2]]), 1, paste, collapse = "-")
  expect_equal(E(g_decompose[[1]])$name, e1)
  expect_equal(E(g_decompose[[2]])$name, e2)
})

test_that("component_distribution() finds correct distribution", {
  g <- graph_from_literal(
    A,
    B - C,
    D - E - F,
    G - H
  )

  ref <- c(0.00, 0.25, 0.50, 0.25)

  expect_equal(component_distribution(g), ref)
})

test_that("component_distribution(mul_size = TRUE) weights by component size", {
  g <- graph_from_literal(
    A,
    B - C,
    D - E - F,
    G - H
  )

  # Share of the 8 vertices that sit in components of size 0, 1, 2, 3.
  ref <- c(0, 1, 4, 3) / 8

  expect_equal(component_distribution(g, mul_size = TRUE), ref)
  expect_equal(
    component_distribution(g, cumulative = TRUE, mul_size = TRUE),
    rev(cumsum(rev(ref)))
  )
})

test_that("largest component is actually the largest", {
  star <- make_star(20, mode = "undirected")
  ring <- make_ring(10)

  dis_union <- disjoint_union(star, ring)

  expect_isomorphic(largest_component(dis_union), star)
})

test_that("largest strongly and weakly components are correct", {
  g <- graph_from_literal(
    A -+ B,
    B -+ C,
    C -+ A,
    C -+ D,
    E
  )

  strongly <- graph_from_literal(
    A -+ B,
    B -+ C,
    C -+ A
  )
  expect_isomorphic(largest_component(g, mode = "strong"), strongly)

  weakly <- graph_from_literal(
    A -+ B,
    B -+ C,
    C -+ A,
    C -+ D
  )
  expect_isomorphic(largest_component(g, mode = "weak"), weakly)
})

test_that("the largest component of a null graph is a valid null graph", {
  nullgraph <- make_empty_graph(0, directed = TRUE)

  expect_isomorphic(
    largest_component(make_empty_graph(0, directed = TRUE)),
    nullgraph
  )
})

test_that("articulation_points works", {
  g <- make_full_graph(5) + make_full_graph(5)
  g_comps <- components(g)$membership
  g <- add_edges(g, c(match(1, g_comps), match(2, g_comps)))

  ap <- as.vector(articulation_points(g))
  deg <- degree(g)
  expect_equal(sort(which(deg == max(deg))), sort(ap))
})

test_that("bridges works", {
  kite <- make_graph("krackhardt_kite")
  expect_equal(
    sort(as.vector(bridges(kite))),
    (ecount(kite) - 1):(ecount(kite))
  )
})

test_that("biconnected_components works", {
  g <- make_full_graph(5) + make_full_graph(5)
  g_comps <- components(g)$membership
  g <- add_edges(g, c(match(1, g_comps), match(2, g_comps)))

  sortlist <- function(list) {
    list <- lapply(list, sort)
    list <- lapply(list, as.vector)
    list[order(sapply(list, paste, collapse = "x"))]
  }

  bc <- biconnected_components(g)
  expect_equal(bc$no, 3)
  expect_equal(
    sortlist(bc$tree_edges),
    list(c(11, 15, 18, 20), c(1, 5, 8, 10), 21)
  )
  expect_equal(sortlist(bc$component_edges), list(11:20, 1:10, 21))
  expect_equal(sortlist(bc$components), list(1:5, c(1, 6), 6:10))
  expect_equal(sort(as.vector(bc$articulation_points)), c(1, 6))

  expect_equal(
    sort(names(bc)),
    c(
    "articulation.points",
    "articulation_points",
    "component.edges",
    "component_edges",
    "components",
    "no",
    "tree.edges",
    "tree_edges"
  )
  )
  expect_s3_class(bc$articulation_points, "igraph.vs")
  expect_s3_class(bc$components[[1]], "igraph.vs")
  expect_s3_class(bc$component_edges[[1]], "igraph.es")
})

test_that("biconnected_components works without igraph.vs.es", {
  local_igraph_options(return.vs.es = FALSE)

  g <- make_full_graph(5) + make_full_graph(5)
  clu <- components(g)$membership
  g <- add_edges(g, c(match(1, clu), match(2, clu)))

  sortlist <- function(list) {
    list <- lapply(list, sort)
    list[order(sapply(list, paste, collapse = "x"))]
  }

  bc <- biconnected_components(g)
  expect_equal(bc$no, 3)
  expect_equal(
    sortlist(bc$tree_edges),
    list(c(11, 15, 18, 20), c(1, 5, 8, 10), 21)
  )
  expect_equal(sortlist(bc$component_edges), list(11:20, 1:10, 21))
  expect_equal(sortlist(bc$components), list(1:5, c(1, 6), 6:10))
  expect_equal(sort(bc$articulation_points), c(1, 6))

  expect_equal(
    sort(names(bc)),
    c(
    "articulation_points",
    "component_edges",
    "components",
    "no",
    "tree_edges"
  )
  )
})

test_that("is_biconnected works", {
  g <- make_full_graph(0)
  expect_false(is_biconnected(g))

  g <- make_full_graph(1)
  expect_false(is_biconnected(g))

  g <- make_full_graph(2)
  expect_true(is_biconnected(g))

  g <- make_full_graph(3)
  expect_true(is_biconnected(g))

  g <- make_graph(c(1, 2, 2, 3, 3, 1, 1, 4, 4, 4), directed = TRUE)
  expect_false(is_biconnected(g))
})

# ---- ellipsis migration: argument coverage ----------------------------

test_that("decompose() tail arguments and legacy positional recovery", {
  # A mutual pair, a directed pair, and an isolated vertex.
  g <- add_vertices(make_graph(c(1, 2, 2, 1, 3, 4), directed = TRUE), 1)

  # Only the mutual pair is a strong component with at least 2 vertices.
  res <- decompose(g, mode = "strong", max_comps = 2, min_vertices = 2)
  expect_length(res, 1)
  expect_equal(vcount(res[[1]]), 2)

  # max.comps caps the 3 weak components at 2.
  expect_length(decompose(g, max_comps = 2), 2)

  lifecycle::expect_deprecated(res2 <- decompose(g, "strong"))
  ref <- decompose(g, mode = "strong")
  expect_length(res2, length(ref))
  for (i in seq_along(res2)) {
    expect_identical_graphs(res2[[i]], ref[[i]])
  }
})

test_that("largest_component() legacy positional recovery", {
  g <- graph_from_literal(A -+ B, B -+ C, C -+ A, C -+ D)

  lifecycle::expect_deprecated(res <- largest_component(g, "strong"))
  expect_identical_graphs(res, largest_component(g, mode = "strong"))
})

test_that("component and decompose renames recover the legacy dotted names", {
  g <- make_ring(5) %du% make_ring(3)
  expect_legacy_arg(
    component_distribution,
    list(g),
    "mul.size",
    "mul_size",
    FALSE
  )
  expect_legacy_arg(decompose, list(g), "max.comps", "max_comps", 1)
  expect_legacy_arg(decompose, list(g), "min.vertices", "min_vertices", 4)
})

test_that("component_distribution() works on the null graph", {
  g <- make_empty_graph(0, directed = FALSE)
  expect_equal(component_distribution(g), numeric())
  expect_equal(component_distribution(g, cumulative = TRUE), numeric())
  expect_equal(component_distribution(g, mul_size = TRUE), numeric())
})

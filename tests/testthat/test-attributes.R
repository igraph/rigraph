test_that("assigning and querying attributes work", {
  ring <- graph_from_literal(A - B - C - D - E - F - G - A)
  E(ring)$weight <- seq_len(ecount(ring))

  expect_equal(V(ring)$name, LETTERS[seq_len(vcount(ring))])
  expect_equal(E(ring)$weight, seq_len(ecount(ring)))
})

test_that("bracketing works (not changing attribute of similar graphs)", {
  # https://github.com/igraph/igraph/issues/533
  g <- make_graph(c(1, 2, 1, 3, 3, 4), directed = TRUE)

  g <- set_vertex_attr(g, name = "weight", value = 1:vcount(g))
  graph2 <- set_vertex_attr(g, name = "weight", value = rep(1, vcount(g)))
  expect_equal(vertex_attr(g, name = "weight"), 1:4)

  g <- set_edge_attr(g, name = "weight", value = 1:ecount(g))
  graph2 <- set_edge_attr(g, name = "weight", value = rep(1, ecount(g)))
  expect_equal(edge_attr(g, name = "weight"), 1:3)

  g <- set_graph_attr(g, name = "name", "foo")
  graph2 <- set_graph_attr(g, name = "name", "foobar")
  expect_equal(graph_attr(g, name = "name"), "foo")
})

test_that("bracketing works with a function (not changing attribute of similar graphs)", {
  # https://github.com/igraph/igraph/issues/533
  g <- make_graph(c(1, 2, 1, 3, 3, 4), directed = TRUE)

  g <- set_vertex_attr(g, name = "weight", value = 1:vcount(g))
  g <- set_edge_attr(g, name = "weight", value = 1:ecount(g))
  g <- set_graph_attr(g, name = "name", "foo")

  copy_test <- function(g) {
    graph2 <- set_vertex_attr(g, name = "weight", value = rep(1, vcount(g)))
    graph2 <- set_edge_attr(graph2, name = "weight", value = rep(1, ecount(g)))
    graph2 <- set_graph_attr(graph2, name = "name", "foobar")
    graph2
  }

  g2 <- copy_test(g)
  expect_equal(vertex_attr(g, name = "weight"), 1:4)
  expect_equal(edge_attr(g, name = "weight"), 1:3)
  expect_equal(graph_attr(g, name = "name"), "foo")
})

test_that("bracketing works with shortcuts (not changing attribute of similar graphs)", {
  # https://github.com/igraph/igraph/issues/533
  g <- make_graph(c(1, 2, 1, 3, 3, 4), directed = TRUE)
  g <- set_vertex_attr(g, name = "weight", value = 1:vcount(g))
  g <- set_edge_attr(g, name = "weight", value = 1:ecount(g))
  g <- set_graph_attr(g, name = "name", "foo")

  copy_test <- function(graph) {
    V(graph)$weight <- rep(1, vcount(graph))
    E(graph)$weight <- rep(1, ecount(graph))
    graph$name <- "foobar"
  }

  g_copy <- copy_test(g)
  expect_equal(vertex_attr(g, name = "weight"), 1:4)
  expect_equal(edge_attr(g, name = "weight"), 1:3)
  expect_equal(graph_attr(g, name = "name"), "foo")
})

test_that("we can query all attributes at once", {
  g <- make_graph(c(1, 2, 1, 3, 2, 4), directed = TRUE)

  expect_equal(graph_attr(g), structure(list(), names = character(0)))
  expect_equal(unname(vertex_attr(g)), list())
  expect_equal(unname(edge_attr(g)), list())

  g$name <- "toy"
  g$layout <- cbind(1:4, 1:4)
  expect_equal(graph_attr(g), list(name = "toy", layout = cbind(1:4, 1:4)))

  V(g)$name <- letters[1:4]
  V(g)$color <- rainbow(4)
  expect_equal(vertex_attr(g), list(name = letters[1:4], color = rainbow(4)))

  E(g)$weight <- 1:3
  E(g)$label <- LETTERS[1:3]
  expect_equal(edge_attr(g), list(weight = 1:3, label = LETTERS[1:3]))
})

test_that("we can query single attributes with the generic functions", {
  g <- make_graph(c(1, 2, 1, 3, 2, 4), directed = TRUE)

  g$name <- "toy"
  expect_equal(graph_attr(g, "name"), "toy")

  g$layout <- cbind(1:4, 1:4)
  expect_equal(graph_attr(g, "layout"), cbind(1:4, 1:4))

  V(g)$name <- letters[1:4]
  expect_equal(vertex_attr(g, "name"), letters[1:4])

  V(g)$color <- rainbow(4)
  expect_equal(vertex_attr(g, "color"), rainbow(4))

  E(g)$weight <- 1:3
  expect_equal(edge_attr(g, "weight"), 1:3)

  E(g)$label <- LETTERS[1:3]
  expect_equal(edge_attr(g, "label"), LETTERS[1:3])
})

test_that("we can query a subset of vertices", {
  g <- make_graph(c(1, 2, 1, 3, 2, 4), directed = TRUE)

  V(g)$name <- letters[1:4]
  expect_equal(vertex_attr(g, "name", c(1, 3)), letters[c(1, 3)])

  V(g)$color <- as.list(rainbow(4))
  expect_equal(
    vertex_attr(g, "color", c("a", "c")),
    as.list(rainbow(4))[c(1, 3)]
  )

  E(g)$weight <- 1:3
  expect_equal(edge_attr(g, "weight", 2:3), 2:3)

  E(g)$label <- as.list(LETTERS[1:3])
  expect_equal(edge_attr(g, "label", 2:3), as.list(LETTERS[1:3])[2:3])
})

test_that("we can set all attributes at once", {
  g <- make_graph(c(1, 2, 1, 3, 2, 4), directed = TRUE)

  g$name <- "toy"
  g$layout <- cbind(1:4, 1:4)
  V(g)$name <- letters[1:4]
  V(g)$color <- as.list(rainbow(4))
  E(g)$weight <- 1:3
  E(g)$label <- as.list(LETTERS[1:3])

  g2 <- make_graph(c(2, 1, 3, 1, 4, 1), directed = TRUE)

  graph_attr(g2) <- graph_attr(g)
  expect_equal(graph_attr(g2), graph_attr(g))

  vertex_attr(g2) <- vertex_attr(g)
  expect_equal(vertex_attr(g2), vertex_attr(g))

  edge_attr(g2) <- edge_attr(g)
  expect_equal(edge_attr(g2), edge_attr(g))
})

test_that("we can set all attributes on some vertices/edges", {
  g <- make_graph(c(1, 2, 1, 3, 2, 4), directed = TRUE)

  V(g)$name <- letters[1:4]
  V(g)$color <- as.list(rainbow(4))
  E(g)$weight <- 1:3
  E(g)$label <- as.list(LETTERS[1:3])

  g2 <- make_graph(c(2, 1, 3, 1, 4, 1, 2, 5, 3, 6), directed = TRUE)

  vertex_attr(g2, vertices = c(1, 2, 4, 5)) <- vertex_attr(g)
  expect_equal(
    vertex_attr(g2),
    list(
      name = c(
        "a",
        "b",
        NA_character_,
        "c",
        "d",
        NA_character_
      ),
      color = list(
        rainbow(4)[1],
        rainbow(4)[2],
        NULL,
        rainbow(4)[3],
        rainbow(4)[4],
        NULL
      )
    )
  )

  edge_attr(g2, edges = c(1, 3, 5)) <- edge_attr(g)
  expect_equal(
    edge_attr(g2),
    list(
      weight = c(
        1L,
        NA_integer_,
        2L,
        NA_integer_,
        3L
      ),
      label = list("A", NULL, "B", NULL, "C")
    )
  )
})

test_that("cannot use vs/es from another graph", {
  g <- make_ring(10)
  g2 <- g + 1
  v <- V(g)[1:4]
  expect_error(g2 - v, "Cannot use a vertex sequence from another graph")

  e <- E(g)[1:2]
  expect_error(g2 - e, "Cannot use an edge sequence from another graph")
})

test_that("attribute combinations handle errors correctly", {
  g <- make_graph(c(1, 2, 2, 1), directed = TRUE)
  E(g)$weight <- c("a", "b")
  expect_error(
    as_undirected(g, edge_attr_combine = list(weight = "sum")),
    "invalid 'type'"
  )
  expect_error(
    as_undirected(g, edge_attr_combine = list(weight = sum)),
    "invalid 'type'"
  )
})

test_that("min and max attribute combinations return NA wherever it is", {
  g <- make_graph(c(1, 2, 1, 2), directed = FALSE)
  combine <- function(w, fun) {
    E(g)$w <- w
    E(simplify(g, edge_attr_combine = list(w = fun)))$w
  }

  for (fun in c("min", "max")) {
    expect_identical(combine(c(NA, 5), fun), NA_real_)
    expect_identical(combine(c(5, NA), fun), NA_real_)
    expect_identical(combine(c(5L, NA), fun), NA_real_)
    expect_identical(combine(c(5, NaN), fun), NaN)
    expect_identical(combine(c(NaN, NA), fun), NA_real_)
    expect_identical(combine(c(3, 5), fun), if (fun == "min") 3 else 5)
  }
})

test_that("can change type of attributes", {
  # https://github.com/igraph/rigraph/issues/466
  g <- make_ring(10)

  V(g)$foo <- 1
  expect_equal(V(g)$foo, rep(1, 10))

  V(g)$foo <- "a"
  expect_equal(V(g)$foo, rep("a", 10))

  V(g)$foo <- 2
  expect_equal(V(g)$foo, rep(2, 10))

  E(g)$foo <- 1
  expect_equal(E(g)$foo, rep(1, 10))

  E(g)$foo <- "a"
  expect_equal(E(g)$foo, rep("a", 10))

  E(g)$foo <- 2
  expect_equal(E(g)$foo, rep(2, 10))
})

test_that("setting attributes strips names", {
  # https://github.com/igraph/rigraph/issues/466
  g <- make_ring(10)

  V(g)$foo <- stats::setNames(1:10, letters[1:10])
  expect_identical(V(g)$foo, 1:10)

  E(g)$foo <- stats::setNames(1:10, letters[1:10])
  expect_identical(E(g)$foo, 1:10)

  V(g)$bar <- c(a = 1)
  expect_identical(V(g)$bar, rep(1, 10))

  E(g)$bar <- c(a = 1)
  expect_identical(E(g)$bar, rep(1, 10))
})

test_that("setting NULL attributes works and doesn't change the input", {
  # https://github.com/igraph/rigraph/issues/466
  g <- make_ring(10)

  expect_identical(set_vertex_attr(g, "foo", value = NULL), g)
  expect_identical(set_vertex_attr(g, "foo", 1:3, value = NULL), g)
  expect_identical(set_edge_attr(g, "foo", value = NULL), g)
  expect_identical(set_edge_attr(g, "foo", 1:3, value = NULL), g)
})

test_that("`g$attr <- NULL` removes the graph attribute", {
  g <- make_ring(3)
  g$foo <- "x"
  g$foo <- NULL
  expect_false("foo" %in% graph_attr_names(g))
  expect_identical(graph_attr_names(g), graph_attr_names(make_ring(3)))

  # Removing an attribute that does not exist leaves the graph unchanged.
  g$bar <- NULL
  expect_identical(graph_attr_names(g), graph_attr_names(make_ring(3)))
})

test_that("assert_named_list() works", {
  not_list <- 1:10
  expect_error(assert_named_list(not_list), "named list")

  expect_silent(assert_named_list(list()))

  unnamed_list <- as.list(1:10)
  expect_error(assert_named_list(unnamed_list), "named list")

  empty_name <- rlang::set_names(unnamed_list, c(as.character(1:9), ""))
  expect_error(assert_named_list(empty_name), "named list")

  dups <- rlang::set_names(unnamed_list, rep("bla", 10))
  expect_error(assert_named_list(dups), "named list")
})

test_that("is_bipartite works", {
  igraph_local_seed(42)
  biadj_mat1 <- matrix(
    sample(0:1, 35, replace = TRUE, prob = c(3, 1)),
    ncol = 5
  )
  g1 <- graph_from_biadjacency_matrix(biadj_mat1)
  expect_true(bipartite_mapping(g1)$res)

  biadj_mat2 <- matrix(
    sample(0:1, 35, replace = TRUE, prob = c(3, 1)),
    ncol = 5
  )
  g2 <- graph_from_biadjacency_matrix(biadj_mat2)
  expect_equal(
    bipartite_mapping(g2),
    list(res = TRUE, type = c(rep(FALSE, 7), rep(TRUE, 5)))
  )
})

test_that("is_bipartite checks that type attribute is logical or convertible", {
  g <- make_ring(4)

  # No type attribute
  expect_false(is_bipartite(g))

  # Logical type
  V(g)$type <- c(FALSE, TRUE, FALSE, TRUE)
  expect_true(is_bipartite(g))

  # Numeric 0/1 is convertible to logical
  V(g)$type <- c(0, 1, 0, 1)
  expect_true(is_bipartite(g))

  # Character not convertible via as.logical (produces NAs)
  V(g)$type <- c("a", "b", "a", "b")
  expect_false(is_bipartite(g))

  # NA-producing conversion
  V(g)$type <- c(1L, 2L, 1L, NA_integer_)
  expect_false(is_bipartite(g))

  # Logical with NA
  V(g)$type <- c(TRUE, FALSE, TRUE, NA)
  expect_false(is_bipartite(g))
})

test_that("handle_vertex_type_arg validates and converts the type attribute", {
  g <- make_ring(4)

  V(g)$type <- c(1, 0, 1, 0)
  expect_snapshot(handle_vertex_type_arg(NULL, g))

  V(g)$type <- c("a", "b", "a", "b")
  expect_snapshot_igraph_error(handle_vertex_type_arg(NULL, g))

  V(g)$type <- c(TRUE, FALSE, TRUE, NA)
  expect_snapshot_igraph_error(handle_vertex_type_arg(NULL, g))

  V(g)$type <- c(1L, 2L, 1L, NA_integer_)
  expect_snapshot_igraph_error(handle_vertex_type_arg(NULL, g))

  expect_snapshot_igraph_error(
    handle_vertex_type_arg(NULL, make_ring(4), required = TRUE)
  )
})

test_that("without_attr", {
  igraph_local_seed(42)
  g_stripped <- sample_gnp(10, 2 / 10) %>%
    delete_graph_attr("name") %>%
    delete_graph_attr("type") %>%
    delete_graph_attr("loops") %>%
    delete_graph_attr("p")

  igraph_local_seed(42)
  g_no_attr <- sample_(gnp(10, 2 / 10), without_attr())

  expect_identical_graphs(g_stripped, g_no_attr)
  expect_equal(graph_attr_names(g_no_attr), character())
  expect_equal(vertex_attr_names(g_no_attr), character())
  expect_equal(edge_attr_names(g_no_attr), character())
})


test_that("without_loops", {
  g1 <- make_graph(~ A - A:B:C, B - A:B:C, simplify = FALSE) %>%
    simplify(remove_multiple = FALSE)

  g2 <- make_(
    from_literal(A - A:B:C, B - A:B:C, simplify = FALSE),
    without_loops()
  )

  expect_identical_graphs(g1, g2)
  expect_all_false(which_loop(g2))
})


test_that("without_multiple", {
  g1 <- make_graph(~ A - A:B:C, B - A:B:C, simplify = FALSE) %>%
    simplify(remove_loops = FALSE)

  g2 <- make_(
    from_literal(A - A:B:C, B - A:B:C, simplify = FALSE),
    without_multiples()
  )

  expect_identical_graphs(g1, g2)
  expect_all_false(which_multiple(g2))
})


test_that("simplified", {
  g1 <- make_graph(~ A - A:B:C, B - A:B:C)

  g2 <- make_(
    from_literal(A - A:B:C, B - A:B:C, simplify = FALSE),
    simplified()
  )

  expect_identical_graphs(g1, g2)
  expect_true(!any(which_multiple(g2)))
  expect_true(!any(which_loop(g2)))
})


test_that("with_vertex_", {
  g1 <- make_graph(~ A - A:B:C, B - A:B:C) %>%
    set_vertex_attr("color", value = "red") %>%
    set_vertex_attr("foo", value = paste0("xx", 1:3))

  g2 <- make_(
    from_literal(A - A:B:C, B - A:B:C),
    with_vertex_(
      color = "red",
      foo = paste0("xx", 1:3)
    )
  )

  expect_identical_graphs(g1, g2)
  expect_equal(V(g2)$color, rep("red", gorder(g2)))
  expect_equal(V(g2)$foo, paste0("xx", 1:3))

  expect_snapshot(
    make_(from_literal(A - A:B:C, B - A:B:C), with_vertex_(color = 1:2)),
    error = TRUE
  )
})


test_that("with_edge_", {
  g1 <- make_graph(~ A - A:B:C, B - A:B:C) %>%
    set_edge_attr("color", value = "red") %>%
    set_edge_attr("foo", value = seq_len(3))

  g2 <- make_(
    from_literal(A - A:B:C, B - A:B:C),
    with_edge_(
      color = "red",
      foo = seq_len(3)
    )
  )

  expect_identical_graphs(g1, g2)
  expect_equal(E(g1)$color, E(g2)$color)
  expect_equal(E(g1)$foo, E(g2)$foo)

  expect_snapshot(
    make_(from_literal(A - A:B:C, B - A:B:C), with_edge_(color = 1:2)),
    error = TRUE
  )
})


test_that("with_vertex_() / with_edge_() silently skip NULL values", {
  # NULL attribute values are a no-op, matching i_set_vertex_attr / i_set_edge_attr.
  g <- make_(from_literal(A - B - C), with_vertex_(foo = NULL))
  expect_false("foo" %in% vertex_attr_names(g))

  g <- make_(from_literal(A - B - C), with_edge_(foo = NULL))
  expect_false("foo" %in% edge_attr_names(g))
})


test_that("with_vertex_() / with_edge_() coerce igraph.vs / igraph.es to numeric", {
  # Storing a vertex/edge iterator as an attribute would retain a stale ref to
  # the source graph; coerce to numeric to match i_set_vertex_attr behavior.
  g5 <- make_ring(5)
  g <- make_(ring(3), with_vertex_(foo = V(g5)[1:3]))
  expect_type(V(g)$foo, "double")
  expect_equal(V(g)$foo, c(1, 2, 3))

  g <- make_(ring(3), with_edge_(foo = E(g5)[1:3]))
  expect_type(E(g)$foo, "double")
  expect_equal(E(g)$foo, c(1, 2, 3))
})


test_that("with_graph_", {
  g1 <- make_graph(~ A - A:B:C, B - A:B:C) %>%
    set_graph_attr("color", value = "red") %>%
    set_graph_attr("foo", value = 1:5)

  g2 <- make_(
    from_literal(A - A:B:C, B - A:B:C),
    with_graph_(
      color = "red",
      foo = 1:5
    )
  )

  expect_identical_graphs(g1, g2)
  expect_equal(g1$color, g2$color)
  expect_equal(g1$foo, g2$foo)
})


test_that("adding and removing attributes", {
  g1 <- make_empty_graph(directed = TRUE)
  g2 <- make_empty_graph(directed = TRUE)

  g1$foo <- "bar"
  g1 <- delete_graph_attr(g1, "foo")
  E(g1)$foo <- "bar"
  g1 <- delete_edge_attr(g1, "foo")
  V(g1)$foo <- "bar"
  g1 <- delete_vertex_attr(g1, "foo")

  expect_identical_graphs(g1, g2)
})

test_that("error messages work", {
  g <- make_full_graph(5)
  expect_snapshot_igraph_error(set_vertex_attr(g, "test", value = c(1, 2)))
  expect_snapshot_igraph_error(set_edge_attr(g, "test", value = c(1, 2)))
  expect_snapshot_igraph_error(delete_graph_attr(g, "a"))
  expect_snapshot_igraph_error(delete_vertex_attr(g, "a"))
  expect_snapshot_igraph_error(delete_edge_attr(g, "a"))
  expect_snapshot_igraph_error(assert_named_list("a"))
  expect_snapshot_igraph_error(assert_named_list(list("a", "b")))
})

test_that("empty returns work", {
  g <- make_full_graph(5)
  expect_length(vertex_attr_names(g), 0)
  expect_length(vertex_attr_names(g), 0)
  expect_length(edge_attr_names(g), 0)
})

test_that("assign data.frame attributes works", {
  # https://github.com/igraph/rigraph/issues/1669
  g1 <- make_tree(10, 3, mode = "out")
  edge.attributes(g1) <- head(mtcars, ecount(g1))
  expect_no_error(E(g1)[c(1, 2)])

  g2 <- make_tree(10, 3, mode = "out")
  edge.attributes(g2, E(g2)[1:5]) <- head(mtcars, 5)
  expect_equal(E(g2)$wt, c(mtcars$wt[1:5], rep(NA, ecount(g2) - 5)))
})

test_that("good error message when not using character", {
  ring <- graph_from_literal(A - B - C - D - E - F - G - A)
  expect_snapshot_igraph_error({
    set_graph_attr(ring, 1, 1)
  })
})

test_that("duplicated vertex names are handled correctly", {
  g <- make_empty_graph(4)
  V(g)$name <- LETTERS[1:4]
  expect_snapshot(error = TRUE, {
    add_vertices(g, nv = 2, attr = list(name = c("A", "B")))
  })

  g <- graph_from_literal("A"--"B", "C"--"D")
  expect_snapshot(error = TRUE, {
    set_vertex_attr(g, "name", 2:3, "C")
  })
})

test_that("set_vertex_attrs() works", {
  igraph_local_seed(42)
  g <- make_ring(10)
  g <- set_vertex_attrs(g, color = "blue", size = 10, name = LETTERS[1:10])
  expect_equal(V(g)$color, rep("blue", vcount(g)))
  expect_equal(V(g)$size, rep(10, vcount(g)))
  expect_equal(V(g)$name, LETTERS[1:10])
  expect_snapshot_igraph_error({
    set_vertex_attrs(g)
  })

  attr_list <- list(age = 42, gender = "F")
  g <- set_vertex_attrs(g, !!!attr_list)
  expect_equal(V(g)$age, rep(42, vcount(g)))
  expect_equal(V(g)$gender, rep("F", vcount(g)))
})

test_that("attribute accessors with `index = ` are deprecated but still work", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_ring(5)
  V(g)$name <- letters[1:5]
  E(g)$weight <- 1:5

  expect_snapshot_igraph(res <- vertex_attr(g, "name", index = 2:3))
  expect_equal(res, vertex_attr(g, "name", vertices = 2:3))
  lifecycle::expect_deprecated(res <- edge_attr(g, "weight", index = 2:3))
  expect_equal(res, edge_attr(g, "weight", edges = 2:3))

  lifecycle::expect_deprecated(
    g2 <- set_vertex_attr(g, "x", index = 1:2, value = 1)
  )
  expect_identical_graphs(
    g2,
    set_vertex_attr(g, "x", vertices = 1:2, value = 1)
  )
  lifecycle::expect_deprecated(
    g2 <- set_edge_attr(g, "x", index = 1:2, value = 1)
  )
  expect_identical_graphs(g2, set_edge_attr(g, "x", edges = 1:2, value = 1))
  lifecycle::expect_deprecated(g2 <- set_vertex_attrs(g, x = 1, index = 1:2))
  expect_identical_graphs(g2, set_vertex_attrs(g, x = 1, vertices = 1:2))

  g2 <- g
  lifecycle::expect_deprecated(vertex_attr(g2, "x", index = 1:2) <- 1)
  g3 <- g
  vertex_attr(g3, "x", vertices = 1:2) <- 1
  expect_identical_graphs(g2, g3)

  g2 <- g
  lifecycle::expect_deprecated(edge_attr(g2, "x", index = 1:2) <- 1)
  g3 <- g
  edge_attr(g3, "x", edges = 1:2) <- 1
  expect_identical_graphs(g2, g3)

  expect_snapshot_igraph_error(vertex_attr(g, "name", vertices = 1, index = 2))
})

test_that("attribute replacement with `index = ` works from compiled code", {
  # Package code is byte-compiled, and compiled code does not bind the
  # `*tmp*` of a complex assignment (causaloptim, FCtools, MSCquartets).
  set_both <- compiler::cmpfun(function(graph) {
    vertex_attr(graph, "x", index = 1:2) <- 1
    edge_attr(graph, "y", index = E(graph)[1:2]) <- 2
    graph
  })
  g <- make_ring(4)
  rlang::local_options(lifecycle_verbosity = "quiet")
  g2 <- set_both(g)
  expect_equal(V(g2)$x, c(1, 1, NA, NA))
  expect_equal(E(g2)$y, c(2, 2, NA, NA))
})

test_that("attribute accessors keep positional selectors", {
  g <- make_ring(5)
  V(g)$name <- letters[1:5]
  expect_equal(vertex_attr(g, "name", 2:3), c("b", "c"))
  g2 <- set_vertex_attr(g, "x", 1:2, value = 1)
  expect_equal(V(g2)$x, c(1, 1, NA, NA, NA))
  # `value` also stays positional
  g2 <- set_vertex_attr(g, "x", 1:2, 1)
  expect_equal(V(g2)$x, c(1, 1, NA, NA, NA))
  g2 <- set_edge_attr(g, "x", 1:2, 1)
  expect_equal(E(g2)$x, c(1, 1, NA, NA, NA))
})

test_that("querying one attribute without an index returns it for all vertices/edges", {
  g <- make_ring(5)
  V(g)$name <- letters[1:5]
  V(g)$x <- 1:5
  E(g)$w <- 5:1

  expect_identical(vertex_attr(g, "x"), 1:5)
  expect_identical(vertex_attr(g, "x"), vertex_attr(g, "x", V(g)))
  expect_identical(vertex_attr(g, "x", V(g)[2:3]), 2:3)
  expect_null(vertex_attr(g, "nonexistent"))

  expect_identical(edge_attr(g, "w"), 5:1)
  expect_identical(edge_attr(g, "w"), edge_attr(g, "w", E(g)))
  expect_identical(edge_attr(g, "w", E(g)[2:3]), 4:3)
  expect_null(edge_attr(g, "nonexistent"))

  empty <- make_empty_graph(directed = TRUE)
  expect_null(vertex_attr(empty, "x"))
  expect_null(edge_attr(empty, "w"))
})

test_that("querying one attribute without an index keeps list and factor values", {
  g <- make_ring(3)
  V(g)$l <- list(1, "a", NULL)
  E(g)$f <- factor(c("x", "y", "x"))

  expect_identical(vertex_attr(g, "l"), V(g)$l)
  expect_identical(vertex_attr(g, "l"), list(1, "a", NULL))
  expect_identical(edge_attr(g, "f"), E(g)$f)
  expect_identical(edge_attr(g, "f"), factor(c("x", "y", "x")))

  no_edges <- make_empty_graph(3, directed = TRUE)
  E(no_edges)$w <- numeric()
  expect_identical(edge_attr(no_edges, "w"), E(no_edges)$w)
})

test_that("querying one attribute without an index points older sequences at the graph", {
  g <- make_ring(3)
  V(g)$x <- 1:3
  vs <- V(g)
  es <- E(g)

  g2 <- set_vertex_attr(g, "x", value = 4:6)
  expect_identical(vs$x, 1:3)

  vertex_attr(g2, "x")
  expect_identical(vs$x, 4:6)

  g3 <- set_vertex_attr(g2, "x", value = 7:9)
  edge_attr(g3, "x")
  expect_identical(vertex_attr(get_es_graph(es), "x"), 7:9)
})

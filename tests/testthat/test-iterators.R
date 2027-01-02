test_that("iterators work", {
  ring <- graph_from_literal(A - B - C - D - E - F - G - A)
  E(ring)$weight <- seq_len(ecount(ring))

  expect_equal(sort(E(ring)[weight < 4]$weight), 1:3)
  expect_equal(V(ring)[c("A", "C")]$name, c("A", "C"))

  igraph_with_seed(42, {
    g_pa <- sample_pa(100, power = 0.3, directed = TRUE)
  })

  expect_equal(as.numeric(E(g_pa)[1:3 %--% 2:6]), 1:4)
  expect_equal(as.numeric(E(g_pa)[1:5 %->% 1:6]), 1:4)
  expect_length(as.numeric(E(g_pa)[1:2 %->% 5:6]), 0)
  expect_equal(as.numeric(E(g_pa)[1:3 %<-% 30:60]), c(36, 38, 44, 56))
  expect_equal(as.numeric(E(g_pa)[1:3 %<-% 5:6]), 4)
})

test_that("subsetting returns the whole if no argument", {
  g <- make_ring(10)
  expect_length(V(g)[,], 10)
  expect_length(V(g)[, na_ok = FALSE], 10)
  expect_length(E(g)[,], 10)
})

test_that("complex attributes work", {
  g <- make_ring(10)
  foo <- lapply(1:vcount(g), seq, from = 1)
  V(g)$foo <- foo

  V(g)$foo[[5]][1:3] <- 0
  expect_equal(V(g)[(1:10)[-5]]$foo, foo[-5])
  expect_equal(V(g)[[5]]$foo, c(0, 0, 0, 4, 5))
  expect_equal(V(g)[5]$foo, list(c(0, 0, 0, 4, 5)))

  V(g)$foo <- foo
  V(g)[[5]]$foo[1:3] <- 0
  expect_equal(V(g)[(1:10)[-5]]$foo, foo[-5])
  expect_equal(V(g)[[5]]$foo, c(0, 0, 0, 4, 5))
  expect_equal(V(g)[5]$foo, list(c(0, 0, 0, 4, 5)))

  V(g)$foo <- foo
  V(g)[5]$foo[[1]][1:3] <- 0
  expect_equal(V(g)[(1:10)[-5]]$foo, foo[-5])
  expect_equal(V(g)[[5]]$foo, c(0, 0, 0, 4, 5))
  expect_equal(V(g)[5]$foo, list(c(0, 0, 0, 4, 5)))
})

test_that("indexing by numbers works", {
  g <- make_ring(10)
  V(g)$name <- letters[1:10]
  E(g)$weight <- seq(ecount(g))

  expect_equal(as.vector(V(g)[6:10][1:5]), 6:10)
  expect_equal(as.vector(E(g)[6:10][1:5]), 6:10)
})

test_that("selecting edges using vertex names works", {
  g <- make_ring(10)
  V(g)$name <- letters[1:10]

  e1 <- E(g)[c("a|b", "c|d")]
  expect_equal(as.vector(e1), c(1, 3))
})

test_that("indexing with characters work as expected", {
  g <- make_ring(10)
  V(g)$name <- letters[1:10]
  E(g)$name <- LETTERS[1:10]

  expect_equal(as.vector(V(g)[letters[3:6]]), 3:6)
  expect_equal(as.vector(E(g)[LETTERS[4:7]]), 4:7)

  expect_error(V(g)[1:5]["h"], "Unknown vertex selected")
  expect_error(E(g)[1:5]["H"], "Unknown edge selected")
  expect_error(E(g)[6:9]["a|b"], "Unknown edge selected")
})

test_that("variable lookup in environment works", {
  g <- make_ring(10)
  V(g)$name <- letters[1:10]
  E(g)$index <- 10:19

  name <- c("d", "e")
  index <- 3

  expect_equal(as.vector(V(g)[name]), 1:10)
  expect_error(E(g)[index], "Unknown edge selected")

  expect_equal(as.vector(V(g)[.env$name]), c(4, 5))
  expect_equal(as.vector(E(g)[.env$index]), 3)

  expect_equal(as.vector(E(g)[.data$index >= 15]), 6:10)
  expect_equal(as.vector(V(g)[.data$name %in% c("b", "c")]), 2:3)
})

test_that("attributes in an index are those of the sequence's elements", {
  g <- make_ring(10, directed = TRUE)
  V(g)$color <- rep(c("red", "blue"), 5)
  E(g)$weight <- 1:10

  expect_equal(as.vector(V(g)[3:6][color == "red"]), c(3, 5))
  expect_equal(as.vector(E(g)[3:6][weight > 4]), 5:6)
  expect_equal(as.vector(E(g)[3:6][.data$weight > 4]), 5:6)
  expect_equal(as.vector(E(g)[3:6][.from(4)]), 4)
})

test_that("an index computes only the attributes it refers to", {
  # Subsetting this attribute errors, so an index that reads no attribute
  # must not subset it.
  local_mocked_s3_method(
    "[",
    "igraph_test_no_subset",
    function(x, ...) stop("attribute was subset")
  )
  g <- make_ring(5)
  V(g)$fragile <- structure(1:5, class = "igraph_test_no_subset")
  E(g)$fragile <- structure(1:5, class = "igraph_test_no_subset")

  expect_equal(as.vector(V(g)[1:2]), 1:2)
  expect_equal(as.vector(E(g)[1:2]), 1:2)
  expect_error(V(g)[fragile > 2], "attribute was subset")
  expect_error(E(g)[fragile > 2], "attribute was subset")
})

test_that("V(g) returns complete iterator, completeness is lost with next subsetting", {
  g <- make_star(4, mode = "in")
  iter <- V(g)
  expect_true(is_complete_iterator(iter))
  expect_false(is_complete_iterator(iter[1]))
  expect_false(is_complete_iterator(iter[1:4]))
})

test_that("E(g) returns complete iterator, completeness is lost with next subsetting", {
  g <- make_full_graph(4)
  iter <- E(g)
  expect_true(is_complete_iterator(iter))
  expect_false(is_complete_iterator(iter[1]))
  expect_false(is_complete_iterator(iter[1:3]))
  expect_false(is_complete_iterator(E(g, P = 1:4)))
  expect_false(is_complete_iterator(E(g, path = 1:4)))
})

test_that("E(g, P=) accepts a two-column matrix or data frame (#1827)", {
  g <- make_ring(10)
  vec <- E(g, P = c(1, 2, 4, 5, 6, 7))
  mat <- E(g, P = matrix(c(1, 2, 4, 5, 6, 7), ncol = 2, byrow = TRUE))
  df <- E(g, P = data.frame(from = c(1, 4, 6), to = c(2, 5, 7)))
  expect_equal(as.vector(mat), as.vector(vec))
  expect_equal(as.vector(df), as.vector(vec))

  lifecycle::expect_deprecated(
    legacy <- E(g, P = matrix(c(1, 2, 4, 5, 6, 7), nrow = 2))
  )
  expect_equal(as.vector(legacy), as.vector(vec))
})

test_that("ids change when updating the graph", {
  g <- make_ring(10)

  g2 <- g + 1
  expect_false(graph_id(g) == graph_id(g2))

  g3 <- g + edge(1, 5)
  expect_false(graph_id(g) == graph_id(g3))
})


test_that("ids don't change when attributes change", {
  g <- make_ring(10)
  V(g)$color <- "green"
  E(g)$weight <- 1

  g2 <- set_vertex_attr(g, "color", value = "red")
  expect_equal(graph_id(g), graph_id(g2))

  g3 <- set_edge_attr(g, "weight", value = 3)
  expect_equal(graph_id(g), graph_id(g3))

  g4 <- set_vertex_attr(g, "name", value = LETTERS[1:10])
  expect_equal(graph_id(g), graph_id(g4))

  g5 <- set_edge_attr(g, "name", value = LETTERS[1:10])
  expect_equal(graph_id(g), graph_id(g5))
})


test_that("ids of vertex and edge sequences are correct", {
  g <- make_ring(10)

  vs <- V(g)
  expect_equal(graph_id(g), graph_id(vs))

  vs2 <- vs[1:5]
  expect_equal(graph_id(g), graph_id(vs2))

  es <- E(g)
  expect_equal(graph_id(g), graph_id(es))

  es2 <- es[1:5]
  expect_equal(graph_id(g), graph_id(es2))
})


test_that("ids of vertex and edge sequence remain after removing graph", {
  g <- make_ring(10)
  id <- graph_id(g)

  vs <- V(g)
  vs2 <- vs[1:5]
  es <- E(g)
  es2 <- es[1:5]

  rm(g)
  gc()

  expect_equal(id, graph_id(vs))
  expect_equal(id, graph_id(vs2))
  expect_equal(id, graph_id(es))
  expect_equal(id, graph_id(es2))
})

test_that("identical_graphs works", {
  g <- make_ring(5)
  g2 <- make_ring(5)
  expect_identical_graphs(g, g2)

  g3 <- make_ring(6)

  expect_not_identical_graphs(g, g3)
})

test_that("identical_graphs considers attributes", {
  igraph_local_seed(42)
  g <- sample_pa(10, directed = TRUE)
  g2 <- g

  expect_identical_graphs(g, g2)

  g2$m <- 2

  expect_not_identical_graphs(g, g2)
  expect_identical_graphs(g, g2, attrs = FALSE)
})

test_that("equal_graphs() ignores edge order", {
  g <- make_ring(10)
  g_edit <- g + edge(7, 9) + edge(8, 10) - edge("7|8") - edge("9|10")

  adj <- as_adjacency_matrix(g, sparse = FALSE)
  adj[7, 8] <- adj[8, 7] <- adj[9, 10] <- adj[10, 9] <- 0
  adj[7, 9] <- adj[9, 7] <- adj[8, 10] <- adj[10, 8] <- 1
  g_adj <- graph_from_adjacency_matrix(adj, mode = "undirected")

  expect_not_identical_graphs(g_edit, g_adj)
  expect_true(equal_graphs(g_edit, g_adj))
})

test_that("equal_graphs() ignores endpoint order in undirected graphs only", {
  g1 <- make_graph(c(1, 2, 2, 3), directed = FALSE)
  g2 <- make_graph(c(3, 2, 2, 1), directed = FALSE)
  expect_true(equal_graphs(g1, g2))

  d1 <- make_graph(c(1, 2, 2, 3), directed = TRUE)
  d2 <- make_graph(c(3, 2, 2, 1), directed = TRUE)
  expect_false(equal_graphs(d1, d2))
  expect_false(equal_graphs(g1, d1))
})

test_that("equal_graphs() respects edge multiplicities", {
  g1 <- make_graph(c(1, 2, 1, 2, 2, 3), directed = FALSE)
  g2 <- make_graph(c(2, 3, 2, 1, 1, 2), directed = FALSE)
  g3 <- make_graph(c(1, 2, 2, 3, 2, 3), directed = FALSE)
  expect_true(equal_graphs(g1, g2))
  expect_false(equal_graphs(g1, g3))
})

test_that("equal_graphs() respects self-loops", {
  g1 <- make_graph(c(1, 1, 1, 2), directed = FALSE)
  g2 <- make_graph(c(2, 1, 1, 1), directed = FALSE)
  g3 <- make_graph(c(2, 2, 1, 2), directed = FALSE)
  expect_true(equal_graphs(g1, g2))
  expect_false(equal_graphs(g1, g3))
})

test_that("equal_graphs() matches by name even when stored identically", {
  g1 <- make_graph(~ a - b, b - c)
  g2 <- set_vertex_attr(g1, "name", value = c("b", "a", "c"))
  expect_true(identical_graphs(g1, g2, attrs = FALSE))
  expect_false(equal_graphs(g1, g2))
  expect_true(equal_graphs(g1, g2, use_names = FALSE))
})

test_that("equal_graphs() distinguishes isomorphic graphs", {
  g1 <- make_star(4, mode = "undirected")
  g2 <- permute(g1, c(2, 1, 3, 4))
  expect_true(isomorphic(g1, g2))
  expect_false(equal_graphs(g1, g2))
  expect_false(equal_graphs(make_ring(5), make_ring(6)))
})

test_that("equal_graphs() matches vertices by name", {
  igraph_local_seed(50)
  edges <- unique(cbind(
    paste0("v", sample(100:200, 10)),
    paste0("v", sample(100:200, 10))
  ))
  vertices <- unique(as.vector(edges))

  g1 <- graph_from_data_frame(edges, directed = TRUE)
  g2 <- graph_from_data_frame(edges, directed = TRUE, vertices = sort(vertices))

  expect_not_identical_graphs(g1, g2)
  expect_true(equal_graphs(g1, g2))
  expect_false(equal_graphs(g1, g2, use_names = FALSE))
})

test_that("equal_graphs() compares vertex name sets", {
  g1 <- make_graph(~ a - b, b - c)
  g2 <- make_graph(~ a - b, b - d)
  g3 <- make_graph(~ a - b, b - c, d)
  expect_false(equal_graphs(g1, g2))
  expect_false(equal_graphs(g1, g3))
})

test_that("equal_graphs() uses IDs unless both graphs are named", {
  g1 <- make_ring(3)
  g2 <- set_vertex_attr(make_ring(3), "name", value = c("c", "b", "a"))

  expect_snapshot(res <- equal_graphs(g1, g2))
  expect_true(res)
  expect_true(equal_graphs(g1, g2, use_names = FALSE))
  expect_no_warning(equal_graphs(g1, g1))
})

test_that("equal_graphs() ignores attributes other than names", {
  g1 <- set_edge_attr(make_ring(3), "weight", value = 1:3)
  g2 <- set_graph_attr(make_ring(3), "name", "ring")
  expect_true(equal_graphs(g1, g2))
})

test_that("equal_graphs() compares selected vertex attributes", {
  star <- make_star(4, mode = "undirected")
  g1 <- set_vertex_attr(star, "color", value = c(1, 2, 2, 2))
  g1 <- set_vertex_attr(g1, "size", value = 1:4)
  g2 <- set_vertex_attr(star, "color", value = c(1, 3, 3, 3))
  g2 <- set_vertex_attr(g2, "size", value = 1:4)

  expect_true(equal_graphs(g1, g2))
  expect_true(equal_graphs(g1, g2, vertex_attrs = "size"))
  expect_false(equal_graphs(g1, g2, vertex_attrs = "color"))
  expect_false(equal_graphs(g1, g2, vertex_attrs = c("size", "color")))
  expect_true(equal_graphs(g1, g1, vertex_attrs = c("size", "color")))
  expect_true(equal_graphs(g1, g2, vertex_attrs = character()))
})

test_that("equal_graphs() compares vertex attributes after matching names", {
  edges <- data.frame(from = c("a", "b"), to = c("b", "c"))
  vertices1 <- data.frame(name = c("a", "b", "c"), color = c(1, 2, 3))
  vertices2 <- data.frame(name = c("c", "b", "a"), color = c(3, 2, 1))
  g1 <- graph_from_data_frame(edges, directed = FALSE, vertices = vertices1)
  g2 <- graph_from_data_frame(edges, directed = FALSE, vertices = vertices2)

  expect_true(equal_graphs(g1, g2, vertex_attrs = "color"))
})

test_that("equal_graphs() compares vertex attributes exactly", {
  g1 <- set_vertex_attr(make_ring(3), "color", value = c(1, 2, 3))
  g2 <- set_vertex_attr(make_ring(3), "color", value = 1:3)
  expect_false(equal_graphs(g1, g2, vertex_attrs = "color"))
})

test_that("equal_graphs() compares names as attributes when not matching by them", {
  g1 <- set_vertex_attr(make_ring(3), "name", value = c("a", "b", "c"))
  g2 <- set_vertex_attr(make_ring(3), "name", value = c("c", "b", "a"))

  expect_true(equal_graphs(g1, g2, use_names = FALSE))
  expect_false(equal_graphs(g1, g2, use_names = FALSE, vertex_attrs = "name"))
})

test_that("equal_graphs() errors", {
  g <- make_ring(3)
  dup <- set_vertex_attr(g, "name", value = c("a", "a", "b"))

  expect_snapshot(error = TRUE, {
    equal_graphs(dup, dup)
    equal_graphs(g, g, TRUE)
    equal_graphs(g, g, use_names = NA)
    equal_graphs(g, NULL)
    equal_graphs(g, g, vertex_attrs = 1)
    equal_graphs(g, g, vertex_attrs = NA_character_)
    equal_graphs(
      g,
      set_vertex_attr(g, "color", value = 1:3),
      vertex_attrs = "color"
    )
    equal_graphs(g, g, vertex_attrs = c("color", "size"))
  })
  expect_true(equal_graphs(dup, dup, use_names = FALSE))
})

test_that("we can create vertex/edge seqs", {
  g <- make_ring(10)
  V(g) %&&% expect_true(TRUE)
  E(g) %&&% expect_true(TRUE)

  V(g)$name <- letters[1:10]
  V(g) %&&% expect_true(TRUE)
  E(g) %&&% expect_true(TRUE)

  g <- make_ring(10)
  E(g)$name <- LETTERS[1:10]
  E(g) %&&% expect_true(TRUE)
})

test_that("vs/es keeps names", {
  g <- make_ring(10)
  V(g)$name <- letters[1:10]
  vs <- V(g)
  expect_equal(vs$name, names(vs))

  vs2 <- vs[4:7]
  expect_equal(vs2$name, names(vs2))

  E(g)$name <- LETTERS[1:10]
  es <- E(g)
  expect_equal(es$name, names(es))

  es2 <- es[4:7]
  expect_equal(es2$name, names(es2))
})

test_that("vs/es refers to the graph", {
  g <- make_ring(10)
  vs <- V(g)
  expect_identical(get_vs_graph(vs), g)

  es <- E(g)
  expect_identical(get_es_graph(es), g)
})

test_that("vs/es refers to the original graph", {
  ring1 <- ring2 <- make_ring(10)
  vs <- V(ring1)
  es <- E(ring1)

  ring1 <- ring1 + 4

  expect_identical(get_vs_graph(vs), ring2)
  expect_identical(get_es_graph(es), ring2)
})

test_that("vs/es references are weak", {
  g <- make_ring(10)
  vs <- V(g)
  es <- E(g)

  rm(g)
  gc()

  expect_null(get_vs_graph(vs))
  expect_null(get_es_graph(es))
})

test_that("vs/es of one graph share one weak reference (#288)", {
  g <- make_ring(10)
  ref <- attr(V(g), "env")

  expect_identical(attr(V(g), "env"), ref)
  expect_identical(attr(E(g), "env"), ref)
  expect_identical(attr(V(g)[1:3], "env"), ref)
})

test_that("a graph read back from a file gets a working reference", {
  g <- make_ring(10)
  V(g)
  tmp <- tempfile()
  on.exit(unlink(tmp))
  saveRDS(g, tmp)
  g2 <- readRDS(tmp)

  expect_identical(get_vs_graph(V(g2)), g2)
  expect_identical(get_es_graph(E(g2)), g2)
  expect_identical(attr(V(g2), "env"), attr(E(g2), "env"))
})

test_that("indexing a vertex sequence with one argument shares its reference", {
  g <- make_ring(10)
  V(g)$name <- letters[1:10]
  V(g)$color <- rep(c("red", "blue"), 5)
  vs <- V(g)

  by_name <- vs[c("c", "a")]
  by_attr <- vs[color == "red"]

  expect_identical(attr(by_name, "env"), attr(vs, "env"))
  expect_identical(attr(by_attr, "env"), attr(vs, "env"))
  expect_equal(as_ids(by_name), c("c", "a"))
  expect_equal(as.integer(by_attr), c(1L, 3L, 5L, 7L, 9L))
  expect_equal(as_ids(vs[c("c", "a"), "b"]), c("c", "a", "b"))
})

test_that("save/load breaks references", {
  g <- make_ring(10)
  vs <- V(g)
  es <- E(g)

  tmp <- tempfile()
  on.exit(try(unlink(tmp)))

  save(vs, es, file = tmp)
  rm(vs, es)
  gc()

  load(tmp)
  expect_null(get_vs_graph(vs))
  expect_null(get_es_graph(es))
})

test_that("vs/es keeps names after graph is deleted", {
  g <- make_ring(10)
  V(g)$name <- letters[1:10]
  vs <- V(g)

  E(g)$name <- LETTERS[1:10]
  es <- E(g)

  rm(g)
  gc()

  expect_named(vs, letters[1:10])

  vs2 <- vs[4:7]
  expect_named(vs2, letters[4:7])

  expect_named(es, LETTERS[1:10])

  es2 <- es[4:7]
  expect_named(es2, LETTERS[4:7])
})

test_that("both edge and vertex names", {
  g <- make_ring(10)
  V(g)$name <- letters[1:10]
  E(g)$name <- LETTERS[1:10]

  es <- E(g)
  expect_equal(as.vector(es), 1:10)
  expect_named(es, LETTERS[1:10])
  el <- as_edgelist(g)
  expect_equal(attr(es, "vnames"), paste(el[, 1], el[, 2], sep = "|"))

  x1 <- es[LETTERS[4:7]]
  x2 <- E(g)[4:7]
  expect_equal(as.vector(x1), as.vector(x2))
  expect_equal(names(x1), names(x2))
  expect_equal(attr(x1, "vnames"), attr(x2, "vnames"))

  y1 <- es[c("a|b", "d|e")]
  y2 <- E(g)[c(1, 4)]
  expect_equal(as.vector(y1), as.vector(y2))
  expect_equal(names(y1), names(y2))
  expect_equal(attr(y1, "vnames"), attr(y2, "vnames"))
})

test_that("printing connected vs/es works", {
  g <- make_ring(10)
  vs <- V(g)
  es <- E(g)

  expect_snapshot({
    vs
    es
    vs[1:5]
    es[1:5]
    vs[numeric()]
  })

  expect_snapshot({
    es[numeric()]
  })
})

test_that("printing named connected vs/es works", {
  g <- make_ring(10)
  V(g)$name <- letters[1:10]
  vs <- V(g)
  es <- E(g)

  expect_snapshot({
    vs
    es
    vs[1:5]
    es[1:5]
    vs[numeric()]
  })

  expect_snapshot({
    es[numeric()]
  })
})

test_that("printing unconnected vs/es works", {
  g <- make_ring(10)
  vs <- V(g)
  es <- E(g)

  rm(g)
  gc()

  expect_snapshot({
    vs
    es
  })

  g <- make_ring(10)
  V(g)$name <- letters[1:10]
  vs <- V(g)
  es <- E(g)

  rm(g)
  gc()

  expect_snapshot({
    vs
    es
  })
})

test_that("unconnected vs/es can be reused with the same graph", {
  g <- make_ring(10)
  vs <- V(g)
  es <- E(g)[1:5]

  tmp <- tempfile()
  on.exit(unlink(tmp))
  save(g, es, vs, file = tmp)

  rm(g, es, vs)
  gc()

  load(tmp)

  expect_equal(degree(g, vertices = vs), rep(2, 10))
  expect_identical_graphs(
    delete_edges(g, es),
    delete_edges(g, 1:5)
  )
})

test_that("indexing without arguments", {
  g <- make_ring(10)

  x <- V(g)[]
  expect_equal(ignore_attr = TRUE, V(g), x)

  x2 <- V(g)[[]]
  v <- set_single_index(V(g))

  expect_equal(ignore_attr = TRUE, v, x2)
})

test_that("vertex indexes are stored as raw numbers", {
  g <- make_ring(3, directed = TRUE)
  V(g)$id <- V(g)
  expect_identical(V(g)$id, as.numeric(1:3))
  expect_error(induced_subgraph(g, 1), NA)
})

test_that("edge indexes are stored as raw numbers", {
  g <- make_ring(3, directed = TRUE)
  E(g)$id <- E(g)
  expect_identical(E(g)$id, as.numeric(1:3))
  expect_error(induced_subgraph(g, 1:2), NA)
})

test_that("literal vertex indices give the same result as computed ones", {
  # A literal takes a fast path, wrapping it in `c()` forces the general one.
  g <- make_ring(5)
  V(g)$name <- letters[1:5]
  V(g)$color <- "red"
  v <- V(g)
  expect_identical(v["c"], v[c("c")])
  expect_identical(v[3], v[c(3)])
  expect_identical(v[3L], v[c(3L)])
  expect_identical(v[TRUE], v[c(TRUE)])
  expect_identical(v[FALSE], v[c(FALSE)])
  expect_identical(V(g)["c"]$color, "red")
  expect_identical(get_vs_graph(v["c"]), get_vs_graph(v))
  expect_identical(v[NA, na_ok = TRUE], v[c(NA), na_ok = TRUE])
})

test_that("unknown literal vertex indices error", {
  g <- make_ring(5)
  V(g)$name <- letters[1:5]
  expect_snapshot_igraph_error(V(g)["zz"])
  expect_snapshot_igraph_error(V(g)[NA])
  expect_snapshot_igraph_error(V(make_ring(5))["a"])
})

test_that("vertex names resolve to IDs", {
  g <- make_ring(5)
  V(g)$name <- letters[1:5]
  expect_identical(as_igraph_vs(g, c("e", "b")), c(5, 2))
  expect_identical(neighbors(g, "c"), V(g)[c("b", "d")])
  expect_snapshot_igraph_error(as_igraph_vs(g, "zz"))
})

test_that("logical indices are not recycled", {
  # https://github.com/igraph/rigraph/issues/848
  g <- make_ring(5)
  expect_snapshot_igraph_error(V(g)[c(TRUE, FALSE)])
  expect_snapshot_igraph_error(E(g)[c(TRUE, FALSE)])
  # A logical vector passed as a value bypasses the literal fast path.
  expect_error(
    do.call(`[`, list(V(g), c(TRUE, FALSE))),
    "Recycling is not allowed"
  )
  expect_error(
    rlang::inject(V(g)[!!c(TRUE, FALSE)]),
    "Recycling is not allowed"
  )
})

# ---- ellipsis migration: argument coverage ----------------------------

test_that("E() tail arguments and legacy positional recovery", {
  g <- make_ring(10, directed = TRUE)

  # The reversed pair is only matched when direction is ignored.
  expect_equal(as.numeric(E(g, P = c(1, 2))), 1)
  expect_equal(as.numeric(E(g, P = c(2, 1), directed = FALSE)), 1)
  # Path mode selects the consecutive edges along the given vertex path.
  expect_equal(as.numeric(E(g, path = c(1, 2, 3))), c(1, 2))
  expect_equal(as.numeric(E(g, path = c(3, 2, 1), directed = FALSE)), c(2, 1))

  lifecycle::expect_deprecated(
    res <- E(g, c(1, 2))
  )
  expect_equal(res, E(g, P = c(1, 2)))
})

test_that("identical_graphs() tail arguments and legacy positional recovery", {
  g1 <- make_ring(5)
  g2 <- make_ring(5)
  g2$foo <- 1

  # The graph attribute only breaks identity when attributes are compared.
  expect_false(identical_graphs(g1, g2))
  expect_true(identical_graphs(g1, g2, attrs = FALSE))

  lifecycle::expect_deprecated(
    res <- identical_graphs(g1, g2, FALSE)
  )
  expect_identical(res, identical_graphs(g1, g2, attrs = FALSE))
})

test_that("`V(g)[idx]$attr <-` and `E(g)[idx]$attr <-` set attributes as intended", {
  g <- make_ring(5)
  V(g)$color <- "red"
  E(g)$weight <- 1:5

  V(g)[1:3]$color <- "blue"
  expect_equal(V(g)$color, c("blue", "blue", "blue", "red", "red"))

  E(g)[1:3]$weight <- 0
  expect_equal(E(g)$weight, c(0, 0, 0, 4, 5))

  V(g)$color <- "green"
  expect_equal(V(g)$color, rep("green", 5))

  E(g)$weight <- 9
  expect_equal(E(g)$weight, rep(9, 5))
})

test_that("assigning `NA` blanks attribute values without removing the attribute", {
  g <- make_ring(5)
  V(g)$color <- "red"

  V(g)$color <- NA
  expect_true(all(is.na(V(g)$color)))
  expect_true("color" %in% vertex_attr_names(g))
})

test_that("assigning `NULL` to the full sequence removes the attribute", {
  g <- make_ring(5)
  V(g)$color <- "red"
  E(g)$weight <- 1:5

  V(g)$color <- NULL
  expect_false("color" %in% vertex_attr_names(g))

  E(g)$weight <- NULL
  expect_false("weight" %in% edge_attr_names(g))
})

test_that("assigning `NULL` to a subset of vertices/edges errors instead of silently doing nothing", {
  g <- make_ring(5)
  V(g)$color <- "red"
  E(g)$weight <- 1:5

  expect_snapshot(error = TRUE, {
    V(g)[1:3]$color <- NULL
  })
  expect_snapshot(error = TRUE, {
    E(g)[1:3]$weight <- NULL
  })
})

test_that("assigning `NULL` for a non-existent attribute errors like `delete_vertex_attr()`/`delete_edge_attr()`", {
  g <- make_ring(5)

  expect_snapshot(error = TRUE, {
    V(g)$color <- NULL
  })
  expect_snapshot(error = TRUE, {
    E(g)$weight <- NULL
  })
})

test_that("direct misuse of `V<-`/`E<-`/`[<-`/`[[<-` errors well", {
  g <- make_(
    ring(10),
    with_vertex_(
      name = LETTERS[1:10],
      color = sample(1:2, 10, replace = TRUE)
    )
  )
  expect_snapshot(error = TRUE, {
    V(g) <- "blue"
  })
  expect_snapshot(error = TRUE, {
    E(g) <- "blue"
  })
  expect_snapshot(error = TRUE, {
    V(g)[1] <- "blue"
  })
  expect_snapshot(error = TRUE, {
    E(g)[1] <- "blue"
  })
  expect_snapshot(error = TRUE, {
    V(g)[[1]] <- "blue"
  })
  expect_snapshot(error = TRUE, {
    E(g)[[1]] <- "blue"
  })
})

test_that("querying or setting attributes errors when the graph is unknown", {
  g <- make_ring(5)
  V(g)$color <- "red"
  E(g)$weight <- 1:5

  vs <- V(g)
  attr(vs, "env") <- NULL
  es <- E(g)
  attr(es, "env") <- NULL

  expect_snapshot(error = TRUE, vs$color)
  expect_snapshot(error = TRUE, {
    vs$color <- "blue"
  })
  expect_snapshot(error = TRUE, es$weight)
  expect_snapshot(error = TRUE, {
    es$weight <- 0
  })
})

test_that("`[<-.igraph.vs` reports an internal error when the graph is unknown", {
  # Defensive branch flagged in PR #2006 review as possibly disappearing
  # once attribute handling is reworked -- kept here as cheap insurance,
  # not exhaustive coverage.
  g <- make_ring(5)
  vs <- V(g)
  attr(vs, "env") <- NULL
  payload <- structure(1, name = "color", value = "blue")

  expect_snapshot_igraph_error({
    `[<-.igraph.vs`(vs, 1, value = payload)
  })
})

test_that("`$<-` on vertex and edge sequences keeps the `name`/`value` protocol", {
  # Packages such as bitriad define their own `V<-`-like replacement functions
  # that read these attributes, so they are part of the interface.
  g <- make_ring(5)

  vs <- V(g)[1:2]
  vs$color <- "red"
  expect_identical(attr(vs, "name"), "color")
  expect_identical(attr(vs, "value"), "red")

  es <- E(g)[1:2]
  es$weight <- 2
  expect_identical(attr(es, "name"), "weight")
  expect_identical(attr(es, "value"), 2)
})

test_that("custom replacement functions following the `V<-` protocol work", {
  # Modeled on `bitriad::\`V1<-\``.
  `V1<-` <- function(x, value) {
    if (
      !"name" %in% names(attributes(value)) ||
        !"value" %in% names(attributes(value))
    ) {
      stop("invalid indexing")
    }
    set_vertex_attr(
      x,
      attr(value, "name"),
      vertices = value,
      value = attr(value, "value")
    )
  }
  V1 <- function(graph) V(graph)

  g <- make_ring(5)
  V1(g)$label <- 1:5
  expect_identical(V(g)$label, 1:5)
  V1(g)[2]$label <- 10L
  expect_identical(V(g)$label, c(1L, 10L, 3L, 4L, 5L))
})

test_that("attributes called `name` and `value` can be set through `V()` and `E()`", {
  g <- make_ring(3)
  V(g)$value <- 1:3
  V(g)$name <- c("a", "b", "c")
  V(g)[2]$value <- 9L
  E(g)$name <- c("x", "y", "z")
  E(g)$value <- 4:6
  expect_identical(V(g)$name, c("a", "b", "c"))
  expect_identical(V(g)$value, c(1L, 9L, 3L))
  expect_identical(E(g)$name, c("x", "y", "z"))
  expect_identical(E(g)$value, 4:6)
})

test_that("vertex sequence lists keep non-character vertex names", {
  g <- make_ring(4)
  V(g)$name <- c(11, 12, 13, 14)
  expect_equal(names(ego(g, order = 1, vertices = 1)[[1]]), c("11", "12", "14"))
  expect_equal(
    names(max_cliques(g)[[1]]),
    names(V(g))[as.integer(max_cliques(g)[[1]])]
  )

  V(g)$name <- factor(c("a", "b", "c", "d"))
  expect_equal(names(ego(g, order = 1, vertices = 1)[[1]]), c("a", "b", "d"))
})

test_that("non-existent `from|to` edge names are an error, not dropped", {
  g <- make_graph(~ a - b, b - c, c - d)
  E(g)$w <- 1:3

  expect_error(edge_attr(g, "w", c("a|c", "c|d")), "Invalid edge name")
  expect_error(set_edge_attr(g, "w", "a|c", 99), "Invalid edge name")
  expect_error(delete_edges(g, "a|c"), "Invalid edge name")
  expect_error(delete_edges(make_ring(4), "1|3"), "Invalid edge name")
  expect_error(delete_edges(g, "a|b|c"), "Invalid edge name")
  expect_no_warning(
    expect_error(delete_edges(g, c("a|b", "nope")), "Invalid edge name")
  )
})

test_that("`from|to` edge names ignore the orientation only in undirected graphs", {
  g <- make_graph(~ a - b, b - c, c - d)
  E(g)$w <- 1:3

  expect_equal(as.vector(E(g)["b|a"]), as.vector(E(g)["a|b"]))
  expect_equal(as.vector(E(g)[c("d|c", "b|a")]), c(3, 1))
  expect_equal(as.vector(E(g)[2:3]["c|b"]), 2)
  expect_equal(edge_attr(g, "w", "b|a"), 1)
  expect_equal(E(set_edge_attr(g, "w", "c|b", 99))$w, c(1, 99, 3))
  expect_equal(ecount(delete_edges(g, "b|a")), 2)

  dg <- make_graph(~ a -+ b, b -+ c)
  expect_error(E(dg)["b|a"], "Unknown edge selected")
  expect_error(delete_edges(dg, "b|a"), "Invalid edge name")
})

test_that("`from|to` edge names use vertex IDs in graphs without vertex names", {
  g <- make_ring(4)
  E(g)$w <- 1:4

  expect_equal(as.vector(E(g)["1|2"]), 1)
  expect_equal(as.vector(E(g)["2|1"]), 1)
  expect_equal(as.vector(E(g)[c("4|3", "1|4")]), c(3, 4))
  expect_equal(as.vector(E(g)[2:3]["4|3"]), 3)
  expect_error(E(g)[2:3]["1|2"], "Unknown edge selected")
  expect_error(E(g)["1|3"], "Unknown edge selected")
  expect_error(E(g)["5|6"], "Unknown edge selected")
  expect_equal(edge_attr(g, "w", "2|1"), 1)
  expect_equal(E(delete_edges(g, "2|1"))$w, 2:4)

  dg <- make_ring(4, directed = TRUE)
  expect_equal(as.vector(E(dg)["1|2"]), 1)
  expect_error(E(dg)["2|1"], "Unknown edge selected")
  expect_error(edge_attr(dg, "x", "2|1"), "Invalid edge name")
})

test_that("`from|to` edge names select the lowest edge ID among parallel edges", {
  m <- make_graph(c("a", "b", "b", "c", "b", "a", "a", "b"), directed = FALSE)
  E(m)$w <- 1:4

  for (pair in c("a|b", "b|a")) {
    expect_equal(as.vector(E(m)[pair]), 1)
    expect_equal(edge_attr(m, "w", pair), 1)
    expect_equal(E(set_edge_attr(m, "w", pair, 99))$w, c(99, 2:4))
    expect_equal(E(delete_edges(m, pair))$w, 2:4)
  }
  expect_equal(as.vector(E(m)[3:4]["a|b"]), 3)

  um <- delete_vertex_attr(m, "name")
  for (pair in c("1|2", "2|1")) {
    expect_equal(as.vector(E(um)[pair]), 1)
    expect_equal(edge_attr(um, "w", pair), 1)
    expect_equal(E(delete_edges(um, pair))$w, 2:4)
  }
  expect_equal(as.vector(E(um)[3:4]["2|1"]), 3)

  # Many parallel pairs are resolved in one pass over the edges.
  ring <- make_ring(150)
  doubled <- add_edges(ring, c(t(ends(ring, edges = E(ring))[, 2:1])))
  E(doubled)$w <- seq_len(ecount(doubled))
  pairs <- paste(1:150, c(2:150, 1), sep = "|")
  expect_equal(edge_attr(doubled, "w", pairs), 1:150)
  expect_equal(edge_attr(doubled, "w", pairs[1:3]), 1:3)

  dm <- make_graph(c("a", "b", "b", "a", "a", "b"), directed = TRUE)
  E(dm)$w <- 1:3
  expect_equal(as.vector(E(dm)["b|a"]), 2)
  expect_equal(edge_attr(dm, "w", "b|a"), 2)
  expect_equal(edge_attr(dm, "w", "a|b"), 1)
  expect_equal(E(delete_edges(dm, "a|b"))$w, 2:3)
})

test_that("`from|to` edge names with non-existent vertices are an error", {
  g <- make_ring(4)

  expect_error(edge_attr(g, "x", "5|6"), "Invalid edge names")
  expect_error(edge_attr(g, "x", "0|1"), "Invalid edge names")
  expect_error(edge_attr(g, "x", "1.5|2"), "Invalid edge names")
  expect_error(edge_attr(g, "x", "a|b"), "Invalid edge names")
  expect_error(delete_edges(g, "4|5"), "Invalid edge names")
  expect_error(
    edge_attr(make_graph(~ a - b), "x", "a|zz"),
    "Invalid edge names"
  )
})

test_that("`from|to` pair keys stay distinct for large vertex counts", {
  # Small graphs use exact numeric keys.
  expect_equal(es_pair_key(2, 3, 10), 25)

  # With this many vertices, numeric keys `n * (n + 1) + 1` and
  # `n * (n + 1) + 2` round to the same double.
  n <- 2^30
  keys <- es_pair_key(c(n, n, 1), c(1, 2, n), n)
  expect_equal(anyDuplicated(keys), 0L)
  expect_equal(match(es_pair_key(n, 2, n), keys), 2L)
})

test_that("create_es_list() builds the same edge sequences as indexing E()", {
  g <- make_ring(6, directed = TRUE)
  g <- set_vertex_attr(g, "name", value = letters[1:6])
  g <- set_edge_attr(g, "name", value = paste0("e", 1:6))
  idx <- list(c(1, 3), integer(0), 6L, c(2, 2, 5))

  res <- create_es_list(g, idx)

  expect_length(res, length(idx))
  for (i in seq_along(idx)) {
    expect_identical(res[[i]], simple_es_index(E(g), idx[[i]], na_ok = TRUE))
  }
  expect_identical(attr(res[[1]], "vnames"), c("a|b", "c|d"))
  expect_identical(names(res[[1]]), c("e1", "e3"))
  expect_identical(as_ids(res[[4]]), c("b|c", "b|c", "e|f"))
  expect_true(identical_graphs(get_es_graph(res[[1]]), g))
})

test_that("E() labels edges by vertex names like paste() of ends()", {
  eager <- function(g, ids) {
    el <- ends(g, edges = ids)
    paste(el[, 1], el[, 2], sep = "|")
  }
  names <- list(
    letters[1:6],
    c("\u00e4", "b", NA, "d", "\u00fc", "f"),
    c(1.5, 2, 3, 4, 5, 6),
    factor(c("x", "y", "z", "u", "v", "w"))
  )
  for (directed in c(TRUE, FALSE)) {
    g <- make_graph(c(1, 2, 2, 3, 3, 1, 4, 2, 5, 5), n = 6, directed = directed)
    for (nm in names) {
      g <- set_vertex_attr(g, "name", value = nm)
      vnames <- attr(E(g), "vnames")

      expect_identical(vnames, eager(g, 1:5))
      expect_identical(vnames[c(4, 9, NA)], eager(g, 1:5)[c(4, 9, NA)])
      expect_identical(attr(E(g)[2:4], "vnames"), eager(g, 2:4))
      expect_identical(as.vector(E(g)[eager(g, 2)]), 2L)
      expect_identical(
        attr(create_es_list(g, list(c(1, 3)))[[1]], "vnames"),
        eager(g, c(1, 3))
      )
      expect_identical(attr(c(E(g)[1], E(g)[3]), "vnames"), eager(g, c(1, 3)))
      expect_identical(attr(E(g, P = V(g)[2:3]), "vnames"), eager(g, 2))
      expect_identical(attr(E(g, path = V(g)[1:3]), "vnames"), eager(g, 1:2))

      file <- withr::local_tempfile()
      saveRDS(E(g)[1:3], file)
      expect_identical(attr(readRDS(file), "vnames"), eager(g, 1:3))

      changed <- vnames
      changed[2] <- "zz"
      expect_identical(changed[1:2], c(eager(g, 1), "zz"))
      expect_identical(vnames, eager(g, 1:5))
    }
  }
})

test_that("indexing keeps the missing values a vertex sequence holds (#522)", {
  g <- make_graph(~ A - B, B - C, D - E)
  res <- bfs(
    g,
    "A",
    parent = TRUE,
    pred = TRUE,
    succ = TRUE,
    unreachable = FALSE
  )

  expect_equal(as.integer(res$parent[1]), NA_integer_)
  expect_equal(as.integer(res$parent[c("B", "C")]), c(1L, 2L))
  expect_equal(as.integer(res$parent[!is.na(res$parent)]), c(1L, 2L))
  expect_equal(as.integer(head(res$pred, 2)), c(NA, 1L))
  expect_no_error(utils::capture.output(str(res$parent), str(res$succ)))

  dfs_parent <- dfs(g, "A", parent = TRUE, unreachable = FALSE)$parent
  expect_equal(as.integer(dfs_parent[1:2]), c(NA, 1L))
})

test_that("indexing keeps the missing values an edge sequence holds (#522)", {
  g <- make_graph(~ A - B, B - C, D - E)
  inbound <- suppressWarnings(
    shortest_paths(g, "A", inbound.edges = TRUE)$inbound_edges
  )

  expect_equal(as.integer(inbound[1:3]), c(NA, 1L, 2L))
  expect_no_error(utils::capture.output(str(inbound)))
})

test_that("indices that select nothing still fail on sequences with missing values", {
  g <- make_graph(~ A - B, B - C, D - E)
  parent <- bfs(g, "A", parent = TRUE, unreachable = FALSE)$parent
  inbound <- suppressWarnings(
    shortest_paths(g, "A", inbound.edges = TRUE)$inbound_edges
  )

  expect_error(V(g)[99], "Unknown vertex selected")
  expect_error(V(g)["Z"], "Unknown vertex selected")
  expect_error(parent[9], "Unknown vertex selected")
  expect_error(parent[c(1, 9)], "Unknown vertex selected")
  expect_error(parent[NA], "Unknown vertex selected")
  expect_error(parent[c(TRUE, NA, TRUE, TRUE, TRUE)], "Unknown vertex selected")
  expect_length(parent[NA, na_ok = TRUE], 5)
  expect_equal(as.integer(parent[-1]), c(1L, 2L, NA, NA))
  expect_length(parent[TRUE], 5)
  expect_error(E(g)[99], "Unknown edge selected")
  expect_error(inbound[9], "Unknown edge selected")
  expect_error(E(g)["A|C"], "Unknown edge selected")
})

test_that("edge sequences with edge names keep their missing values (#522)", {
  g <- make_graph(~ 1 - 2, 2 - 3, 4 - 5)
  g <- delete_vertex_attr(g, "name")
  E(g)$name <- c("x", "y", "z")
  inbound <- suppressWarnings(
    shortest_paths(g, 1, inbound.edges = TRUE)$inbound_edges
  )

  expect_equal(as.integer(inbound[1:3]), c(NA, 1L, 2L))
  expect_equal(as.integer(inbound[c("x", "y")]), c(1L, 2L))
  expect_error(inbound["w"], "Unknown edge selected")
})

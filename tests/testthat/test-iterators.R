test_that("iterators work", {
  ring <- graph_from_literal(A - B - C - D - E - F - G - A)
  E(ring)$weight <- seq_len(ecount(ring))

  expect_equal(sort(E(ring)[weight < 4]$weight), 1:3)
  expect_equal(V(ring)[c("A", "C")]$name, c("A", "C"))

  igraph_with_seed(42, {
    g_pa <- sample_pa(100, power = 0.3)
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
})

test_that("V(g) returns complete iterator, completeness is lost with next subsetting", {
  g <- make_star(4)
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
  g <- sample_pa(10)
  g2 <- g

  expect_identical_graphs(g, g2)

  g2$m <- 2

  expect_not_identical_graphs(g, g2)
  expect_identical_graphs(g, g2, attrs = FALSE)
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

test_that("vs/es names stay right through subsetting", {
  g <- make_ring(5)
  V(g)$name <- c("a", "b", "a", NA, "e")
  vs <- V(g)

  expect_named(vs[c(3, 1, 3)], c("a", "a", "a"))
  expect_named(vs[2:5][c(3, 3, 1)], c(NA, NA, "b"))
  expect_named(vs[-(1:3)], c(NA, "e"))
  expect_identical(
    names(unclass(vs)[c(2, NA, 7)]),
    c("b", NA, NA)
  )
  expect_identical(names(vs[2:3]), c("b", "a"))
  for (cl in max_cliques(g)) {
    expect_identical(names(cl), V(g)$name[as.integer(cl)])
  }
})

test_that("vs/es names are coerced to character like `names<-`", {
  g <- make_ring(4)
  V(g)$name <- 11:14
  E(g)$name <- 21:24

  expect_named(V(g), c("11", "12", "13", "14"))
  expect_named(V(g)[2:3], c("12", "13"))
  expect_named(max_cliques(g)[[1]], c("11", "14"))
  expect_named(E(g), c("21", "22", "23", "24"))
  expect_named(E(g)[2:3], c("22", "23"))

  V(g)$name <- factor(c("x", "y", "z", "w"))
  expect_named(V(g), c("x", "y", "z", "w"))
  expect_named(max_cliques(g)[[1]], c("x", "w"))
})

test_that("vs/es names do not follow later changes of the graph", {
  g <- make_ring(5)
  V(g)$name <- letters[1:5]
  vs <- V(g)
  sub <- vs[2:3]
  cl <- max_cliques(g)

  V(g)$name <- LETTERS[1:5]

  expect_named(vs, letters[1:5])
  expect_named(sub, c("b", "c"))
  expect_true(all(unlist(lapply(cl, names)) %in% letters[1:5]))
  expect_named(V(g), LETTERS[1:5])
})

test_that("vs names survive serialization as plain names", {
  g <- make_ring(5)
  V(g)$name <- letters[1:5]
  cl <- max_cliques(g)
  sub <- V(g)[c(4, 2)]

  cl2 <- unserialize(serialize(cl, NULL))
  sub2 <- unserialize(serialize(sub, NULL))

  expect_identical(lapply(cl2, names), lapply(cl, names))
  expect_named(sub2, c("d", "b"))
})

test_that("writing into lazy names never changes the graph's names", {
  source <- letters[1:5]

  x <- lazy_index_names(source, c(2L, 4L))
  x[1] <- "z"
  expect_identical(x, c("z", "d"))

  y <- lazy_index_names(source)
  y[1] <- "z"
  expect_identical(y, c("z", "b", "c", "d", "e"))

  expect_identical(source, letters[1:5])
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

  expect_equal(degree(g, v = vs), rep(2, 10))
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

test_that("logical indices are not recycled", {
  # https://github.com/igraph/rigraph/issues/848
  g <- make_ring(5)
  expect_snapshot_igraph_error(V(g)[c(TRUE, FALSE)])
  expect_snapshot_igraph_error(E(g)[c(TRUE, FALSE)])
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
      index = value,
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

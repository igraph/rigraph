test_that("dfs() uses 1-based root vertex index", {
  g <- make_ring(3)
  expect_equal(dfs(g, root = 1)$root, 1)
})

test_that("dfs() requires exactly one, non-negative root vertex", {
  g <- make_ring(4)
  expect_error(dfs(g, root = c(1, 2)), "exactly one vertex, not 2")
  expect_error(dfs(g, root = integer()), "exactly one vertex, not 0")
  expect_error(dfs(g, root = -1), "must be a positive vertex ID")
  # On a two-vertex graph, `-1` would otherwise select vertex 2 alone.
  expect_error(dfs(make_ring(2), root = -1), "must be a positive vertex ID")

  V(g)$name <- letters[1:4]
  expect_equal(dfs(g, root = "c")$root, 3)
  expect_error(dfs(g, root = c("a", "b")), "exactly one vertex")
  expect_equal(dfs(g, root = V(g)[2])$root, 2)
})

test_that("dfs() does not pad order", {
  g <- make_star(3, mode = "in")
  expect_equal(as.numeric(dfs(g, root = 2, unreachable = FALSE)$order), c(2, 1))

  local_igraph_options(return.vs.es = FALSE)
  expect_equal(as.numeric(dfs(g, root = 2, unreachable = FALSE)$order), c(2, 1))
  expect_equal(
    as.numeric(
      dfs(g, root = 2, unreachable = FALSE, order_out = TRUE)$order.out
    ),
    c(1, 2)
  )
})

test_that("dfs() deprecated arguments", {
  g <- make_star(3, mode = "in")

  expect_snapshot_igraph_error({
    d <- dfs(
      g,
      root = 2,
      unreachable = FALSE,
      neimode = "out",
      father = TRUE
    )
  })
})

test_that("degree() works", {
  igraph_local_seed(42)
  gnp1 <- sample_gnp(100, 1 / 100)
  gnp1_deg <- degree(gnp1)
  el <- as_edgelist(gnp1)
  expect_equal(as.numeric(table(el)), gnp1_deg[gnp1_deg != 0])

  expect_equal(gnp1_deg / (vcount(gnp1) - 1), degree(gnp1, normalized = TRUE))

  gnp2 <- sample_gnp(100, 2 / 100, directed = TRUE)
  gnp2_deg_in <- degree(gnp2, mode = "in")
  el2 <- as_edgelist(gnp2)
  expect_equal(as.numeric(table(el2[, 2])), gnp2_deg_in[gnp2_deg_in != 0])

  gnp2_deg_out <- degree(gnp2, mode = "out")
  expect_equal(as.numeric(table(el2[, 1])), gnp2_deg_out[gnp2_deg_out != 0])

  expect_equal(
    gnp2_deg_in / (vcount(gnp2) - 1),
    degree(gnp2, mode = "in", normalized = TRUE)
  )
  expect_equal(
    gnp2_deg_out / (vcount(gnp2) - 1),
    degree(gnp2, mode = "out", normalized = TRUE)
  )
  expect_equal(
    degree(gnp2, mode = "all") / (vcount(gnp2) - 1),
    degree(gnp2, mode = "all", normalized = TRUE)
  )
})

test_that("max_degree() works", {
  g <- make_graph(c(1, 2, 2, 2, 2, 3), directed = TRUE)
  expect_equal(max_degree(g, mode = "all"), 4)
  expect_equal(max_degree(g, mode = "out"), 2)
  expect_equal(max_degree(g, loops = FALSE, mode = "all"), 2)
  expect_equal(max_degree(g, mode = "out", loops = FALSE), 1)
  expect_equal(max_degree(g, mode = "in", loops = FALSE), 1)
  expect_equal(max_degree(g, vertices = integer(), mode = "all"), 0)
  expect_equal(
    max_degree(g, vertices = NULL, mode = "all"),
    max_degree(g, mode = "all")
  )
  expect_equal(max_degree(make_empty_graph(directed = TRUE), mode = "all"), 0)
})

test_that("mean_degree() works", {
  igraph_local_seed(42)
  # Undirected graph: formula is 2 * edges / vertices
  g_undirected <- make_ring(10)
  expect_equal(mean_degree(g_undirected), 2)

  # Directed graph: formula is edges / vertices
  # This graph has edges 1->2, 2->2 (loop), 2->3, so 3 edges / 3 vertices = 1
  g_directed <- make_graph(c(1, 2, 2, 2, 2, 3), directed = TRUE)
  expect_equal(mean_degree(g_directed), 1)

  # Test loops parameter: excluding the self-loop (2->2)
  # Without loops: (3 edges - 1 loop) / 3 vertices = 2/3
  expect_equal(mean_degree(g_directed, loops = FALSE), 2 / 3)

  # Empty graph
  expect_true(is.nan(mean_degree(make_empty_graph(directed = TRUE))))

  # Compare with manual calculation for undirected graph
  g_random <- sample_gnp(100, 0.05)
  manual_mean <- 2 * ecount(g_random) / vcount(g_random)
  expect_equal(mean_degree(g_random), manual_mean)

  # For directed graph
  g_directed_random <- sample_gnp(100, 0.05, directed = TRUE)
  manual_mean_dir <- ecount(g_directed_random) / vcount(g_directed_random)
  expect_equal(mean_degree(g_directed_random), manual_mean_dir)
})

test_that("BFS uses 1-based root vertex index", {
  g <- make_ring(3)
  expect_equal(bfs(g, root = 1)$root, 1)
})

test_that("BFS works from multiple root vertices", {
  g <- make_ring(10) %du% make_ring(10)

  expect_equal(
    as.vector(bfs(g, 1)$order),
    c(1, 2, 10, 3, 9, 4, 8, 5, 7, 6, 11, 12, 20, 13, 19, 14, 18, 15, 17, 16)
  )

  expect_equal(
    as.vector(bfs(g, 1, unreachable = FALSE)$order),
    c(1, 2, 10, 3, 9, 4, 8, 5, 7, 6)
  )

  expect_equal(
    as.vector(bfs(g, c(1, 12), unreachable = FALSE)$order),
    c(1, 2, 10, 3, 9, 4, 8, 5, 7, 6, 12, 11, 13, 20, 14, 19, 15, 18, 16, 17)
  )

  expect_equal(
    as.vector(bfs(g, c(12, 1, 15), unreachable = FALSE)$order),
    c(12, 11, 13, 20, 14, 19, 15, 18, 16, 17, 1, 2, 10, 3, 9, 4, 8, 5, 7, 6)
  )
})

test_that("BFS reports all requested root vertices", {
  # https://github.com/igraph/rigraph/issues/1639
  g <- make_ring(10) %du% make_ring(10)
  roots <- c(1, 5, 15)
  out <- bfs(g, root = roots, unreachable = FALSE)
  expect_equal(as.vector(out$root), roots)
})

test_that("BFS the restricted set is one indexed", {
  # https://github.com/igraph/rigraph/issues/133
  g <- graph_from_edgelist(matrix(c(1, 2, 2, 3), ncol = 2, byrow = TRUE))

  expect_equal(
    as.numeric(bfs(g, 1, restricted = c(1, 2), unreachable = FALSE)$order),
    c(1, 2)
  )
})

test_that("BFS callback works", {
  env <- new.env()
  env$history <- list()

  callback <- function(graph, data, extra) {
    env$history <- append(env$history, list(data))
    FALSE
  }

  g <- make_ring(5, directed = TRUE)
  bfs(g, root = 3, mode = "out", callback = callback)

  names <- c("vid", "pred", "succ", "rank", "dist")
  expect_equal(
    env$history,
    list(
      setNames(c(3, 0, 4, 1, 0), names),
      setNames(c(4, 3, 5, 2, 1), names),
      setNames(c(5, 4, 1, 3, 2), names),
      setNames(c(1, 5, 2, 4, 3), names),
      setNames(c(2, 1, 0, 5, 4), names)
    )
  )
})

test_that("BFS callback does not blow up when an invalid value is returned", {
  env <- new.env()
  env$history <- list()

  callback <- function(graph, data, extra) {
    env$history <- append(env$history, list(data))
    data
  }

  g <- make_ring(5, directed = TRUE)
  bfs(g, root = 3, mode = "out", callback = callback)

  # returned value is coerced to TRUE so it should terminate the search after
  # one step

  names <- c("vid", "pred", "succ", "rank", "dist")
  expect_equal(
    env$history,
    list(setNames(c(3, 0, 4, 1, 0), names))
  )
})

test_that("BFS callback does not blow up when an error is raised within the callback", {
  # jarl-ignore unreachable_code: test design
  callback <- function(graph, data, extra) {
    cli::cli_abort("test")
    FALSE
  }

  g <- make_ring(5, directed = TRUE)
  expect_error(bfs(g, root = 3, mode = "out", callback = callback), "test")

  expect_true(TRUE)
})

test_that("BFS callback does not blow up when another igraph function is raised within the callback", {
  skip("nested igraph call handling not implemented yet")

  callback <- function(graph, data, extra) {
    neighbors(graph, 1)
    FALSE
  }

  g <- make_ring(5, directed = TRUE)
  bfs(g, root = 3, mode = "out", callback = callback)

  expect_true(TRUE)
})

test_that("bfs() works", {
  expect_snapshot({
    g <- graph_from_literal(a -+ b -+ c, z -+ a, d)
    bfs(
      g,
      root = 2,
      mode = "out",
      unreachable = FALSE,
      order = TRUE,
      rank = TRUE,
      parent = TRUE,
      pred = TRUE,
      succ = TRUE,
      dist = TRUE
    )
  })
})

test_that("bfs() deprecated arguments", {
  g <- graph_from_literal(a -+ b -+ c, z -+ a, d)

  expect_snapshot_igraph_error({
    b <- bfs(
      g,
      root = 2,
      neimode = "out",
      unreachable = FALSE,
      order = TRUE,
      rank = TRUE,
      father = TRUE,
      pred = TRUE,
      succ = TRUE,
      dist = TRUE
    )
  })
})

test_that("bfs() does not pad order", {
  g <- make_star(3, mode = "in")
  expect_equal(as.numeric(bfs(g, root = 2, unreachable = FALSE)$order), c(2, 1))

  local_igraph_options(return.vs.es = FALSE)
  expect_equal(as.numeric(bfs(g, root = 2, unreachable = FALSE)$order), c(2, 1))
})

test_that("diameter() works -- undirected", {
  igraph_local_seed(42)
  g <- largest_component(sample_gnp(30, 3 / 30))
  sp <- distances(g)
  expect_equal(max(sp), diameter(g))

  g <- largest_component(sample_gnp(100, 1 / 100))
  sp <- distances(g)
  sp[sp == Inf] <- NA
  expect_equal(max(sp, na.rm = TRUE), diameter(g))
})

test_that("diameter() works -- directed", {
  igraph_local_seed(42)
  g <- sample_gnp(30, 3 / 30, directed = TRUE)
  sp <- distances(g, mode = "out")
  sp[sp == Inf] <- NA
  expect_equal(max(sp, na.rm = TRUE), diameter(g, unconnected = TRUE))
})

test_that("diameter() works -- weighted", {
  igraph_local_seed(42)
  g <- sample_gnp(30, 3 / 30, directed = TRUE)
  E(g)$weight <- sample(1:10, ecount(g), replace = TRUE)
  sp <- distances(g, mode = "out")
  sp[sp == Inf] <- NA
  expect_equal(max(sp, na.rm = TRUE), diameter(g, unconnected = TRUE))
})

test_that("diameter() works -- Bug #680538", {
  g <- make_tree(30, mode = "undirected")
  E(g)$weight <- 2
  expect_equal(diameter(g, unconnected = FALSE), 16)
})

test_that("diameter() correctly handles disconnected graphs", {
  g <- make_tree(7, 2, mode = "undirected") %du%
    make_tree(4, 3, mode = "undirected")
  expect_equal(diameter(g, unconnected = TRUE), 4)
  expect_equal(diameter(g, unconnected = FALSE), Inf)
  E(g)$weight <- 2
  expect_equal(diameter(g, unconnected = FALSE), Inf)
})

test_that("get_diameter() works", {
  igraph_local_seed(42)
  g <- make_ring(10)
  E(g)$weight <- sample(seq_len(ecount(g)))
  d <- diameter(g)
  gd <- get_diameter(g)
  sp <- distances(g)

  expect_equal(d, max(sp))
  expect_equal(sp[gd[1], gd[length(gd)]], d)

  d <- diameter(g, weights = NA)
  gd <- get_diameter(g, weights = NA)
  sp <- distances(g, weights = NA)

  expect_equal(d, max(sp))
  length(gd) == d + 1
  expect_equal(sp[gd[1], gd[length(gd)]], d)
})

test_that("farthest_vertices() works", {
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

  fn <- farthest_vertices(kite)
  fn$vertices <- as.vector(fn$vertices)
  expect_equal(fn, list(vertices = c(1, 10), distance = 4))

  expect_equal(
    distances(kite, vertices = fn$vertices[1], to = fn$vertices[2])[1],
    fn$distance
  )
  expect_equal(diameter(kite), fn$distance)
})

test_that("distances() works", {
  g <- make_graph(
    c(1, 5, 1, 7, 1, 8, 1, 10, 2, 6, 2, 7, 2, 8, 2, 10, 3, 4, 3, 5, 3, 9, 5, 6, 5, 7, 5, 10, 6, 8, 7, 8, 7, 9, 8, 9, 8, 10, 9, 10),
    directed = FALSE
  )

  mu <- distances(g, algorithm = "unweighted")

  # unit weights
  E(g)$weight <- rep(1, ecount(g))

  ma <- distances(g) # automatic
  md <- distances(g, algorithm = "dijkstra")
  mbf <- distances(g, algorithm = "bellman-ford")
  mj <- distances(g, algorithm = "johnson")
  mfw <- distances(g, algorithm = "floyd-warshall")

  expect_equal(mu, ma)
  expect_equal(mu, md)
  expect_equal(mu, mbf)
  expect_equal(mu, mj)
  expect_equal(mu, mfw)

  E(g)$weight <- 0.25 * (1:ecount(g))

  ma <- distances(g) # automatic
  md <- distances(g, algorithm = "dijkstra")
  mbf <- distances(g, algorithm = "bellman-ford")
  mj <- distances(g, algorithm = "johnson")
  mfw <- distances(g, algorithm = "floyd-warshall")

  expect_equal(ma, md)
  expect_equal(ma, mbf)
  expect_equal(ma, mj)
  expect_equal(ma, mfw)
})

test_that("distances() with Johnson's algorithm supports all modes", {
  g <- make_graph(c(1, 2, 2, 3, 3, 4, 4, 1, 1, 3), directed = TRUE)
  E(g)$weight <- c(-1, 2, 3, 4, 5)

  for (mode in c("out", "in")) {
    expect_equal(
      distances(g, mode = mode, algorithm = "johnson"),
      distances(g, mode = mode, algorithm = "bellman-ford")
    )
    # Repeated source vertices are allowed.
    expect_equal(
      distances(g, c(1, 1, 3), mode = mode, algorithm = "johnson"),
      distances(g, c(1, 1, 3), mode = mode, algorithm = "bellman-ford")
    )
  }

  expect_snapshot_igraph_error(
    distances(g, mode = "all", algorithm = "johnson")
  )
})

test_that("all_shortest_paths() works", {
  edges <- matrix(
    c(
      "s", "a", 2, "s", "b", 4, "a", "t", 4, "b",
      "t", 2, "a", "1", 1, "a", "2", 1, "a", "3",
      2, "1", "b", 1, "2", "b", 2, "3", "b", 1
    ),
    byrow = TRUE,
    ncol = 3,
    dimnames = list(NULL, c("from", "to", "weight"))
  )
  edges <- as.data.frame(edges)
  edges[[3]] <- as.numeric(as.character(edges[[3]]))

  g <- graph_from_data_frame(as.data.frame(edges))

  sortlist <- function(list) {
    list <- lapply(list, sort)
    list <- lapply(list, as.vector)
    list[order(sapply(list, paste, collapse = "!"))]
  }

  sp1 <- all_shortest_paths(g, "s", "t", weights = NA)

  expect_equal(
    sortlist(sp1$vpaths),
    list(c(1, 2, 7), c(1, 3, 7))
  )
  expect_equal(
    sp1$nrgeo,
    c(1, 1, 1, 1, 1, 1, 2)
  )

  sp2 <- all_shortest_paths(g, "s", "t")

  expect_equal(
    sortlist(sp2$vpaths),
    list(c(1, 2, 3, 4, 7), c(1, 2, 7), c(1, 3, 7))
  )
  expect_equal(sp2$nrgeo, c(1, 1, 2, 1, 1, 1, 3))
})

test_that("shortest_paths() works", {
  edges <- matrix(
    c(
      "s", "a", 2, "s", "b", 4, "a", "t", 4,
      "b", "t", 2, "a", "1", 1, "a", "2", 1,
      "a", "3", 2, "1", "b", 1, "2", "b", 2,
      "3", "b", 1
    ),
    byrow = TRUE,
    ncol = 3,
    dimnames = list(NULL, c("from", "to", "weight"))
  )
  edges <- as.data.frame(edges)
  edges[[3]] <- as.numeric(as.character(edges[[3]]))

  g <- graph_from_data_frame(as.data.frame(edges))

  all1 <- all_shortest_paths(g, "s", "t", weights = NA)$vpaths

  s1 <- shortest_paths(g, "s", "t", weights = NA)

  expect_true(s1$vpath %in% all1)
})

test_that("shortest_paths() requires exactly one, non-negative `from` vertex", {
  g <- make_ring(4)
  expect_snapshot(error = TRUE, {
    shortest_paths(g, from = c(1, 2), to = 3)
    shortest_paths(g, from = -1, to = 3)
  })
  expect_error(shortest_paths(g, from = integer(), to = 3), "not 0")
  expect_error(
    shortest_paths(make_ring(2), from = -1, to = 1),
    "must be a positive vertex ID"
  )

  V(g)$name <- letters[1:4]
  expect_equal(
    as.integer(shortest_paths(g, from = "a", to = "c")$vpath[[1]]),
    c(1L, 2L, 3L)
  )
  expect_error(shortest_paths(g, from = c("a", "b"), to = "c"), "not 2")
})

test_that("distances() and shortest_paths() treat any all-NA `weights` as unweighted", {
  g <- make_ring(4)
  E(g)$weight <- c(0.5, 0.7, 0.2, 0.9)

  expect_equal(distances(g)[1, 3], 1.1)
  for (w in list(NA, rep(NA, 4), rep(NA_real_, 4), NaN, numeric())) {
    expect_equal(distances(g, weights = w)[1, 3], 2)
    expect_equal(
      as.integer(shortest_paths(g, 1, 3, weights = w)$vpath[[1]]),
      c(1L, 2L, 3L)
    )
  }

  expect_error(distances(g, weights = c(1, NA, 1, 1)), "NaN")
  expect_error(distances(g, weights = c(1, 2)), "length")
})

test_that("shortest_paths() can handle negative weights", {
  g <- make_tree(7, mode = "out")
  E(g)$weight <- -1
  sps <- shortest_paths(g, 2)$vpath

  expect_true(length(sps) == 7)
  expect_equal(ignore_attr = TRUE, as.vector(sps[[1]]), integer(0))
  expect_equal(ignore_attr = TRUE, as.vector(sps[[2]]), c(2))
  expect_equal(ignore_attr = TRUE, as.vector(sps[[3]]), integer(0))
  expect_equal(ignore_attr = TRUE, as.vector(sps[[4]]), c(2, 4))
  expect_equal(ignore_attr = TRUE, as.vector(sps[[5]]), c(2, 5))
  expect_equal(ignore_attr = TRUE, as.vector(sps[[6]]), integer(0))
  expect_equal(ignore_attr = TRUE, as.vector(sps[[7]]), integer(0))
})

test_that("k_shortest_paths() works", {
  g <- make_ring(5)
  res <- k_shortest_paths(g, 1, 2, k = 3)
  expect_length(res$vpaths, 2)
  expect_length(res$epaths, 2)
  expect_equal(as.numeric(res$vpaths[[1]]), c(1, 2))
  expect_equal(as.numeric(res$epaths[[1]]), c(1))
  expect_equal(as.numeric(res$vpaths[[2]]), c(1, 5, 4, 3, 2))
  expect_equal(as.numeric(res$epaths[[2]]), c(5, 4, 3, 2))
})

test_that("k_shortest_paths() works with weights", {
  g <- make_graph(c(1, 2, 1, 3, 3, 2), directed = TRUE)
  E(g)$weight <- c(5, 2, 1)
  res <- k_shortest_paths(g, 1, 2, k = 3)
  expect_length(res$vpaths, 2)
  expect_length(res$epaths, 2)
  expect_equal(as.numeric(res$vpaths[[1]]), c(1, 3, 2))
  expect_equal(as.numeric(res$epaths[[1]]), c(2, 3))
  expect_equal(as.numeric(res$vpaths[[2]]), c(1, 2))
  expect_equal(as.numeric(res$epaths[[2]]), c(1))
})

test_that("k_shortest_paths() rejects arguments in `...` (#3206)", {
  g <- make_ring(5)
  E(g)$weight <- c(1, 1, 1, 1, 10)
  # A positional `weights` would otherwise be dropped silently.
  expect_snapshot(error = TRUE, k_shortest_paths(g, 1, 5, k = 1, rep(1, 5)))
  expect_error(
    k_shortest_paths(g, 1, 5, k = 1, wieghts = NA),
    class = "rlib_error_dots_nonempty"
  )
})

test_that("max_degree() rejects arguments in `...` (#3206)", {
  g <- make_ring(5)
  expect_error(
    max_degree(g, foo = 1, mode = "all"),
    class = "rlib_error_dots_nonempty"
  )
  expect_error(
    max_degree(g, 1:2, mode = "all"),
    class = "rlib_error_dots_nonempty"
  )
})

test_that("transitivity() works", {
  igraph_local_seed(42)
  g <- sample_gnp(100, p = 10 / 100)

  t1 <- transitivity(g, type = "global")
  expect_equal(t1, 0.10483870967741935887)

  t2 <- transitivity(g, type = "average")
  expect_equal(t2, 0.10159943848720931481)

  t3 <- transitivity(g, type = "local", vertices = V(g))
  t33 <- transitivity(g, type = "local")
  est3 <- structure(
    c(0, 0.06667, 0.1028, 0.1016, 0.1333, 0.2222),
    names = c(
      "Min.",
      "1st Qu.",
      "Median",
      "Mean",
      "3rd Qu.",
      "Max."
    ),
    class = c("summaryDefault", "table")
  )
  expect_equal(summary(t3), est3, tolerance = 1e-3)
  expect_equal(summary(t33), est3, tolerance = 1e-3)
})

test_that("no integer overflow", {
  igraph_local_seed(42)
  g <- make_star(80000, mode = "undirected") + edges(sample(2:1000), 100)
  mtr <- min(transitivity(g, type = "local"), na.rm = TRUE)
  expect_true(mtr > 0)
})

# Check that transitivity() produces named vectors, see #943
# The four tests below check four existing code paths
test_that("local transitivity() produces named vectors", {
  g <- make_graph(~ a - b - c - a - d)
  E(g)$weight <- 1:4
  t1 <- transitivity(g, type = "local")
  expect_named(t1, V(g)$name)

  t2 <- transitivity(g, type = "barrat")
  expect_named(t2, V(g)$name)

  vs <- c("a", "c")
  t3 <- transitivity(g, type = "local", vertices = vs)
  expect_named(t3, vs)

  t4 <- transitivity(g, type = "barrat", vertices = vs)
  expect_named(t4, vs)
})

test_that("constraint() works", {
  constraint.orig <- function(graph, nodes = V(graph), weights = NA) {
    ensure_igraph(graph)
    idx <- degree(graph) != 0
    A <- as_adjacency_matrix(graph, weights = weights, sparse = FALSE)
    A <- A[idx, idx]
    n <- sum(idx)

    one <- c(rep(1, n))
    CZ <- A + t(A)
    cs <- CZ %*% one # degree of vertices
    ics <- 1 / cs
    CS <- ics %*% t(one) # 1/degree of vertices
    P <- CZ * CS # intermediate result: proportionate tie strengths
    PSQ <- P %*% P # sum paths of length two
    P.bi <- as.numeric(P > 0) # exclude paths to non-contacts (& reflexive):
    PC <- (P + (PSQ * P.bi))^2 # dyadic constraint
    ci <- PC %*% one # overall constraint
    dim(ci) <- NULL

    ci2 <- numeric(vcount(graph))
    ci2[idx] <- ci
    ci2[!idx] <- NaN
    ci2[nodes]
  }

  karate <- make_graph("Zachary")

  c1 <- constraint(karate)
  c2 <- constraint.orig(karate)
  expect_equal(c1, c2)

  igraph_local_seed(42)
  E(karate)$weight <- sample(1:10, replace = TRUE, ecount(karate))
  wc1 <- constraint(karate)
  wc2 <- constraint.orig(karate, weights = "weight")
  expect_equal(wc1, wc2)
})

test_that("ego() works", {
  igraph_local_seed(42)
  neig <- function(graph, order, vertices) {
    sp <- distances(graph)
    v <- unique(unlist(lapply(vertices, function(x) {
      which(sp[x, ] <= order)
    })))
    induced_subgraph(graph, c(v, vertices))
  }

  g <- sample_gnp(50, 5 / 50)

  v <- sample(vcount(g), 1)
  g1 <- make_ego_graph(g, 2, v)[[1]]
  g2 <- neig(g, 2, v)
  expect_isomorphic(g1, g2)

  #########

  nei <- function(graph, order, vertices) {
    sp <- distances(graph)
    v <- unique(unlist(lapply(vertices, function(x) {
      which(sp[x, ] <= order)
    })))
    v
  }

  v1 <- ego(g, 2, v)[[1]]
  v2 <- nei(g, 2, v)
  expect_equal(as.vector(sort(v1)), sort(v2))

  #########

  s <- ego_size(g, 2, v)[[1]]
  expect_length(v1, s)
})

test_that("mindist works", {
  g <- make_ring(10)
  expect_equal(ego_size(g, order = 2, mindist = 0), rep(5, 10))
  expect_equal(ego_size(g, order = 2, mindist = 1), rep(4, 10))
  expect_equal(ego_size(g, order = 2, mindist = 2), rep(2, 10))

  n0 <- unvs(ego(g, order = 2, 5:6, mindist = 0))
  n1 <- unvs(ego(g, order = 2, 5:6, mindist = 1))
  n2 <- unvs(ego(g, order = 2, 5:6, mindist = 2))

  expect_equal(lapply(n0, sort), list(3:7, 4:8))
  expect_equal(lapply(n1, sort), list(c(3, 4, 6, 7), c(4, 5, 7, 8)))
  expect_equal(lapply(n2, sort), list(c(3, 7), c(4, 8)))

  ng0 <- make_ego_graph(g, order = 2, 5:6, mindist = 0)
  ng1 <- make_ego_graph(g, order = 2, 5:6, mindist = 1)
  ng2 <- make_ego_graph(g, order = 2, 5:6, mindist = 2)

  expect_equal(sapply(ng0, vcount), c(5, 5))
  expect_equal(sapply(ng1, vcount), c(4, 4))
  expect_equal(sapply(ng2, vcount), c(2, 2))

  expect_equal(sapply(ng0, ecount), c(4, 4))
  expect_equal(sapply(ng1, ecount), c(2, 2))
  expect_equal(sapply(ng2, ecount), c(0, 0))
})

test_that("is_matching() works", {
  df <- data.frame(x = 1:5, y = letters[1:5])
  g <- graph_from_data_frame(df)

  expect_true(is_matching(g, c(6:10, 1:5)))
  expect_true(is_matching(g, c(6:9, NA, 1:4, NA)))
  expect_true(is_matching(g, rep(NA, 10)))

  expect_false(is_matching(g, c(1:10)))
  expect_false(is_matching(g, c(6:10, 5:1)))
  expect_false(is_matching(g, c(2)))
})

test_that("is_matching() works with names", {
  df <- data.frame(x = 1:5, y = letters[1:5])
  g <- graph_from_data_frame(df)

  expect_true(is_matching(
    g,
    c("a", "b", "c", "d", "e", "1", "2", "3", "4", "5")
  ))
  expect_true(is_matching(g, c("a", "b", "c", "d", NA, "1", "2", "3", "4", NA)))

  expect_false(is_matching(
    g,
    c("1", "2", "3", "4", "5", "a", "b", "c", "d", "e")
  ))
  expect_false(is_matching(
    g,
    c("a", "b", "c", "d", "e", "5", "4", "3", "2", "1")
  ))
  expect_false(is_matching(g, c("a", "b")))
})

test_that("is_max_matching() works", {
  df <- data.frame(x = 1:5, y = letters[1:5])
  g <- graph_from_data_frame(df)

  expect_true(is_max_matching(g, c(6:10, 1:5)))
  expect_false(is_max_matching(g, c(6:9, NA, 1:4, NA)))
  expect_false(is_max_matching(g, rep(NA, 10)))

  expect_false(is_max_matching(g, c(1:10)))
  expect_false(is_max_matching(g, c(6:10, 5:1)))
  expect_false(is_max_matching(g, c(2)))
})

test_that("is_max_matching() works with names", {
  df <- data.frame(x = 1:5, y = letters[1:5])
  g <- graph_from_data_frame(df)

  expect_true(is_max_matching(
    g,
    c("a", "b", "c", "d", "e", "1", "2", "3", "4", "5")
  ))
  expect_false(is_max_matching(
    g,
    c("a", "b", "c", "d", NA, "1", "2", "3", "4", NA)
  ))

  expect_false(is_max_matching(
    g,
    c("1", "2", "3", "4", "5", "a", "b", "c", "d", "e")
  ))
  expect_false(is_max_matching(
    g,
    c("a", "b", "c", "d", "e", "5", "4", "3", "2", "1")
  ))
  expect_false(is_max_matching(g, c("a", "b")))
})

test_that("max_bipartite_match() works", {
  df <- data.frame(x = 1:5, y = letters[1:5])
  g <- graph_from_data_frame(df)
  V(g)$type <- 1:vcount(g) > 5
  match <- max_bipartite_match(g)

  expect_equal(match$matching_size, 5)
  expect_equal(match$matching_weight, 5)
  expect_equal(sort(as.vector(match$matching)), sort(V(g)$name))
})

test_that("max_bipartite_match() handles missing types gracefully", {
  df <- data.frame(x = 1:5, y = letters[1:5])
  g <- graph_from_data_frame(df)
  expect_error(max_bipartite_match(g), "supply .*types.* argument")
})

test_that("unfold_tree() works", {
  g <- make_tree(7, 2, mode = "out")
  g <- add_edges(g, c(2, 7, 1, 4))
  g2 <- unfold_tree(g, roots = 1, mode = "all")
  expect_isomorphic(
    g2$tree,
    make_graph(c(
      1, 2, 1, 3, 2, 8, 2, 5, 3, 6, 3, 9, 2, 7, 1, 4
    ), directed = TRUE)
  )
  expect_equal(g2$vertex_index, c(1, 2, 3, 4, 5, 6, 7, 4, 7))
})

test_that("count_components() counts correctly", {
  g <- make_star(20, mode = "undirected")
  h <- make_ring(10)

  G <- disjoint_union(g, h)

  expect_equal(count_components(G), 2L)
})

test_that("a null graph has zero components", {
  g <- make_empty_graph(0, directed = TRUE)

  expect_equal(count_components(g), 0L)
})

test_that("count_reachable() works for directed graphs", {
  # Directed path graph: 1 -> 2 -> 3 -> 4 -> 5
  g <- make_graph(~ 1 -+ 2 -+ 3 -+ 4 -+ 5)

  # Out mode: count vertices reachable via outgoing edges
  out_counts <- count_reachable(g, mode = "out")
  expect_equal(out_counts, c(5, 4, 3, 2, 1))

  # In mode: count vertices from which current vertex is reachable
  in_counts <- count_reachable(g, mode = "in")
  expect_equal(in_counts, c(1, 2, 3, 4, 5))

  # All mode: treat as undirected
  all_counts <- count_reachable(g, mode = "all")
  expect_equal(all_counts, rep(5, 5))
})

test_that("count_reachable() works for undirected graphs", {
  # Undirected path graph
  g <- make_graph(~ 1 - 2 - 3 - 4 - 5)

  # All vertices are reachable from each other in an undirected path
  counts <- count_reachable(g, mode = "out")
  expect_equal(counts, rep(5, 5))
})

test_that("count_reachable() works for graphs with multiple components", {
  # Graph with three components: 1-2-3, 4-5, 6
  g <- make_graph(~ 1 - 2 - 3, 4 - 5, 6)

  counts <- count_reachable(g, mode = "all")
  expect_equal(counts, c(3, 3, 3, 2, 2, 1))
})

test_that("count_reachable() works for empty and single-vertex graphs", {
  # Empty graph
  g0 <- make_empty_graph(0, directed = TRUE)
  expect_equal(count_reachable(g0, mode = "out"), integer(0))

  # Single vertex
  g1 <- make_empty_graph(1, directed = TRUE)
  expect_equal(count_reachable(g1, mode = "out"), 1L)
})

test_that("girth() works", {
  ## No cycle in a tree
  g <- make_tree(1000, 3, mode = "out")
  gi <- girth(g)
  expect_equal(gi$girth, Inf)
  expect_equal(as.vector(gi$cycle), numeric())

  ## The worst case running time is for a ring
  g <- make_ring(100)
  gi <- girth(g)
  expect_equal(gi$girth, 100)
  expect_equal(sort(diff(as.vector(gi$cycle))), c(-99, rep(1, 98)))
})

test_that("coreness() works", {
  g <- make_ring(10)
  g <- add_edges(g, c(1, 2, 2, 3, 1, 3))
  gc <- coreness(g)
  expect_equal(gc, c(3, 3, 3, 2, 2, 2, 2, 2, 2, 2))
})

test_that("laplacian_matrix() works", {
  skip_if_not_installed("Matrix")
  mat <- rbind(
    c(116, 210, 200),
    c(210, 386, 380),
    c(200, 380, 401)
  )

  Ai <- graph_from_adjacency_matrix(
    as(mat, "dgCMatrix"),
    weighted = TRUE,
    mode = "undirected",
    loops = "once"
  )

  expect_snapshot(laplacian_matrix(Ai, normalization = "unnormalized"))
})

test_that("laplacian_matrix(normalized =) is defunct", {
  g <- make_ring(5)
  expect_error(
    laplacian_matrix(g, normalized = TRUE, sparse = FALSE),
    class = "defunctError"
  )
  expect_no_warning(laplacian_matrix(g, sparse = FALSE))
})

test_that("mean_distance works", {
  igraph_local_seed(42)
  avg_path_length <- function(graph) {
    sp <- distances(graph, mode = "out")
    if (is_directed(graph)) {
      diag(sp) <- NA
    } else {
      sp[lower.tri(sp, diag = TRUE)] <- NA
    }
    sp[sp == "Inf"] <- NA
    mean(sp, na.rm = TRUE)
  }

  giant.component <- function(graph, mode = "weak") {
    clu <- components(graph, mode = mode)
    induced_subgraph(graph, which(clu$membership == which.max(clu$csize)))
  }

  g <- giant.component(sample_gnp(100, 3 / 100))
  expect_equal(avg_path_length(g), mean_distance(g))

  g <- giant.component(
    sample_gnp(100, 6 / 100, directed = TRUE),
    mode = "strong"
  )
  expect_equal(avg_path_length(g), mean_distance(g))

  g <- sample_gnp(100, 2 / 100)
  expect_equal(avg_path_length(g), mean_distance(g))

  g <- sample_gnp(100, 4 / 100, directed = TRUE)
  expect_equal(avg_path_length(g), mean_distance(g))
})

test_that("mean_distance works correctly for disconnected graphs", {
  g <- make_full_graph(5) %du% make_full_graph(7)
  md <- mean_distance(g, unconnected = FALSE)
  expect_equal(Inf, md)
  md <- mean_distance(g, unconnected = TRUE)
  expect_equal(1, md)
})

test_that("mean_distance can provide details", {
  igraph_local_seed(42)
  avg_path_length <- function(graph) {
    sp <- distances(graph, mode = "out")
    if (is_directed(graph)) {
      diag(sp) <- NA
    } else {
      sp[lower.tri(sp, diag = TRUE)] <- NA
    }
    sp[sp == "Inf"] <- NA
    mean(sp, na.rm = TRUE)
  }

  giant.component <- function(graph, mode = "weak") {
    clu <- components(graph, mode = mode)
    induced_subgraph(graph, which(clu$membership == which.max(clu$csize)))
  }

  g <- giant.component(sample_gnp(100, 3 / 100))
  md <- mean_distance(g, details = TRUE)
  expect_equal(avg_path_length(g), md$res)

  g <- make_full_graph(5) %du% make_full_graph(7)
  md <- mean_distance(g, details = TRUE, unconnected = TRUE)
  expect_equal(1, md$res)
  expect_equal(70, md$unconnected)

  g <- make_full_graph(5) %du% make_full_graph(7)
  md <- mean_distance(g, details = TRUE, unconnected = FALSE)
  expect_equal(Inf, md$res)
  expect_equal(70, md$unconnected)
})

test_that("any_multiple(), count_multiple(), which_multiple() works", {
  # g <- sample_pa(10, m = 3, algorithm = "bag")
  g <- graph_from_edgelist(cbind(
    c(2, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 5, 6, 6, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 10, 10),
    c(1, 1, 1, 1, 1, 1, 1, 2, 3, 4, 3, 4, 3, 1, 1, 1, 3, 1, 2, 4, 1, 1, 2, 4, 1, 4, 1)
  ))
  im <- which_multiple(g)
  cm <- count_multiple(g)
  expect_true(any_multiple(g))
  expect_equal(
    im,
    c(
      FALSE, TRUE, TRUE, FALSE, TRUE, TRUE, FALSE, FALSE, FALSE,
      FALSE, FALSE, TRUE, FALSE, FALSE, TRUE, FALSE, FALSE, TRUE,
      FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, TRUE
    )
  )
  expect_equal(
    cm,
    c(3, 3, 3, 3, 3, 3, 1, 1, 1, 2, 1, 2, 1, 2, 2, 2, 1, 2, 1, 1, 1, 1, 1, 1, 2, 1, 2)
  )
  expect_equal(
    count_multiple(simplify(g)),
    rep(1, ecount(simplify(g)))
  )

  ## Direction of the edge is important
  expect_false(any_multiple(make_graph(c(1, 2, 2, 1), directed = TRUE)))
  expect_equal(
    which_multiple(make_graph(c(1, 2, 2, 1), directed = TRUE)),
    c(FALSE, FALSE)
  )
  expect_equal(
    which_multiple(make_graph(c(1, 2, 2, 1), dir = FALSE)),
    c(FALSE, TRUE)
  )

  ## Remove multiple edges but keep multiplicity
  # g <- sample_pa(10, m = 3, algorithm = "bag")
  g <- graph_from_edgelist(cbind(
    c(2, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 5, 6, 6, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 10, 10),
    c(1, 1, 1, 1, 1, 2, 2, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 4, 1, 4, 1, 1, 6, 4, 1, 5, 8)
  ))
  E(g)$weight <- 1
  g <- simplify(g)
  expect_false(any_multiple(g))
  expect_false(any(which_multiple(g)))
  expect_equal(
    E(g)$weight,
    c(3, 2, 1, 2, 1, 3, 2, 1, 2, 1, 2, 1, 1, 1, 1, 1, 1, 1)
  )
})

test_that("any_loop(), which_loop(), count_loops() works", {
  # Graph with loops
  g <- make_graph(c(1, 1, 2, 2, 3, 3, 4, 5), directed = TRUE)
  expect_true(any_loop(g))
  expect_equal(which_loop(g), c(TRUE, TRUE, TRUE, FALSE))
  expect_equal(count_loops(g), 3)

  # Graph without loops
  g2 <- make_graph(c(1, 2, 2, 3, 3, 4), directed = TRUE)
  expect_false(any_loop(g2))
  expect_equal(which_loop(g2), c(FALSE, FALSE, FALSE))
  expect_equal(count_loops(g2), 0)

  # Empty graph
  g3 <- make_empty_graph(n = 5, directed = TRUE)
  expect_false(any_loop(g3))
  expect_equal(count_loops(g3), 0)

  # Graph with only loops
  g4 <- make_graph(c(1, 1, 2, 2, 3, 3), directed = TRUE)
  expect_true(any_loop(g4))
  expect_equal(which_loop(g4), c(TRUE, TRUE, TRUE))
  expect_equal(count_loops(g4), 3)
})

test_that("edge_density works", {
  igraph_local_seed(42)
  g <- sample_gnp(50, 4 / 50)
  gd <- edge_density(g)
  gd2 <- ecount(g) / vcount(g) / (vcount(g) - 1) * 2
  expect_equal(gd, gd2)

  ####

  g <- sample_gnp(50, 4 / 50, directed = TRUE)
  gd <- edge_density(g)
  gd2 <- ecount(g) / vcount(g) / (vcount(g) - 1)
  expect_equal(gd, gd2)
})

test_that("edge_density() ignores edge weights by default", {
  g <- make_ring(4)
  unweighted <- edge_density(g)
  E(g)$weight <- 2
  expect_equal(edge_density(g), unweighted)
  expect_equal(
    edge_density(g, loops = TRUE),
    edge_density(make_ring(4), loops = TRUE)
  )
})

test_that("edge_density() uses edge weights on request", {
  g <- make_ring(4)
  expect_equal(edge_density(g, weights = NULL), 4 / 6)
  expect_equal(edge_density(g, weights = 1:4), 10 / 6)

  E(g)$weight <- c(0.5, 1, 1.5, 2)
  expect_equal(edge_density(g, weights = NULL), 5 / 6)
  expect_equal(edge_density(g, weights = NULL, loops = TRUE), 5 / 10)
  # Explicit weights take precedence over the attribute.
  expect_equal(edge_density(g, weights = 1:4), 10 / 6)
  expect_equal(edge_density(g, weights = NA), 4 / 6)

  dg <- make_ring(4, directed = TRUE)
  expect_equal(edge_density(dg, weights = 1:4), 10 / 12)
  expect_equal(edge_density(dg, weights = 1:4, loops = TRUE), 10 / 16)

  expect_error(edge_density(g, weights = 1:3), "Weight vector length")
})

test_that("knn works", {
  igraph_local_seed(42)

  ## Some trivial ones
  g <- make_ring(10)
  expect_equal(knn(g), list(knn = rep(2, 10), knnk = c(NaN, 2)))

  g2 <- make_star(10, mode = "in")
  expect_equal(
    knn(g2, mode = "all"),
    list(knn = c(1, rep(9, 9)), knnk = c(9, rep(NaN, 7), 1))
  )

  ## A scale-free one, try to plot 'knnk'
  g3 <- simplify(sample_pa(1000, m = 5, directed = TRUE))
  r3 <- knn(g3, mode = "all")
  expect_equal(r3$knn[43], 46)
  expect_equal(r3$knn[1000], 192.4)
  expect_equal(r3$knnk[100], 18.78)
  expect_length(r3$knnk, 359)

  ## A random graph
  g4 <- sample_gnp(1000, p = 5 / 1000)
  r4 <- knn(g4)
  expect_equal(r4$knn[1000], 20 / 3)
  expect_length(r4$knnk, 15)
  expect_equal(r4$knnk[12], 19 / 3)

  ## A weighted graph
  g5 <- make_star(10, mode = "in")
  E(g5)$weight <- seq(ecount(g5))
  r5 <- knn(g5, mode = "all")
  expect_equal(
    r5,
    structure(
      list(
        knn = c(1, rep(9, 9)),
        knnk = c(9, NaN, NaN, NaN, NaN, NaN, NaN, NaN, 1)
      ),
      names = c("knn", "knnk")
    )
  )
})

test_that("reciprocity works", {
  g <- make_graph(c(1, 2, 2, 1, 2, 3, 3, 4, 4, 4), directed = TRUE)
  expect_equal(reciprocity(g), 0.5)
  expect_equal(reciprocity(g, ignore_loops = FALSE), 0.6)
})

test_that("feedback_arc_set works", {
  skip_if_no_glpk()

  g <- make_graph(c(1, 2, 2, 3, 3, 1, 4, 2, 3, 4), directed = TRUE)
  fas <- feedback_arc_set(g)
  expect_equal(as.vector(fas), c(2))
})

test_that("feedback_arc_set works with weights", {
  skip_if_no_glpk()

  g <- make_ring(4, directed = TRUE)
  E(g)$weight <- 4:1
  fas <- feedback_arc_set(g)
  expect_equal(as.vector(fas), c(4))
})

test_that("feedback_arc_set works with undirected graphs", {
  skip_if_no_glpk()

  g <- make_ring(10)
  fas <- feedback_arc_set(g)
  expect_length(fas, 1)
})

test_that("feedback_vertex_set works", {
  skip_if_no_glpk()

  g <- make_lattice(c(3, 3))
  fvs <- feedback_vertex_set(g)
  expect_length(fvs, 2)
})

test_that("feedback_vertex_set works with weights", {
  skip_if_no_glpk()

  g <- make_ring(5, directed = TRUE)
  V(g)$weight <- 5:1
  fvs <- feedback_vertex_set(g)
  expect_equal(as.vector(fvs), c(5))
})

# ---- ellipsis migration: argument coverage ----------------------------

test_that("diameter() tail arguments and legacy positional recovery", {
  g <- make_ring(4, directed = TRUE)
  E(g)$weight <- c(1, 2, 3, 4)

  # Ignoring both direction and weights turns the graph into a plain 4-ring.
  expect_equal(
    diameter(g, directed = FALSE, unconnected = FALSE, weights = NA),
    2
  )

  lifecycle::expect_deprecated(res <- diameter(g, FALSE))
  expect_identical(res, diameter(g, directed = FALSE))
})

test_that("get_diameter() tail arguments and legacy positional recovery", {
  g <- make_ring(4, directed = TRUE)
  E(g)$weight <- c(1, 2, 3, 4)

  path <- get_diameter(g, directed = FALSE, unconnected = FALSE, weights = NA)
  expect_equal(as.numeric(path), c(1, 2, 3))

  lifecycle::expect_deprecated(res <- get_diameter(g, FALSE))
  expect_equal(res, get_diameter(g, directed = FALSE))
})

test_that("farthest_vertices() tail arguments and legacy positional recovery", {
  g <- make_ring(4, directed = TRUE)
  E(g)$weight <- c(1, 2, 3, 4)

  fv <- farthest_vertices(
    g,
    directed = FALSE,
    unconnected = FALSE,
    weights = NA
  )
  expect_equal(as.numeric(fv$vertices), c(1, 3))
  expect_equal(fv$distance, 2)

  lifecycle::expect_deprecated(res <- farthest_vertices(g, FALSE))
  expect_equal(res, farthest_vertices(g, directed = FALSE))
})

test_that("mean_distance() tail arguments and legacy positional recovery", {
  g <- make_ring(4, directed = TRUE)
  E(g)$weight <- c(1, 2, 3, 4)

  # On the unweighted undirected 4-ring the mean pairwise distance is 8/6.
  expect_equal(
    mean_distance(g, weights = NA, directed = FALSE, unconnected = TRUE),
    4 / 3
  )

  lifecycle::expect_deprecated(res <- mean_distance(g, NA))
  expect_identical(res, mean_distance(g, weights = NA))
})

test_that("degree() tail arguments and legacy positional recovery", {
  g <- make_graph(c(1, 2, 2, 2, 2, 3), directed = TRUE)

  # loops = FALSE drops the self-loop at vertex 2 before normalizing.
  expect_equal(
    degree(g, mode = "all", loops = FALSE, normalized = TRUE),
    c(0.5, 1, 0.5)
  )

  lifecycle::expect_deprecated(res <- degree(g, V(g), "out"))
  expect_identical(res, degree(g, V(g), mode = "out"))
})

test_that("mean_degree() legacy positional recovery", {
  g <- make_graph(c(1, 2, 2, 2, 2, 3), directed = TRUE)

  lifecycle::expect_deprecated(res <- mean_degree(g, FALSE))
  expect_identical(res, mean_degree(g, loops = FALSE))
})

test_that("distances() legacy positional recovery", {
  g <- make_ring(5, directed = TRUE)

  lifecycle::expect_deprecated(res <- distances(g, V(g), V(g), "out"))
  expect_identical(res, distances(g, vertices = V(g), to = V(g), mode = "out"))
})

test_that("shortest_paths() tail arguments and legacy positional recovery", {
  g <- make_ring(5, directed = TRUE)

  # Plain indices: the es wrapper cannot represent 'no inbound edge' entries.
  local_igraph_options(return.vs.es = FALSE)
  res <- shortest_paths(
    g,
    1,
    3,
    mode = "out",
    weights = NA,
    output = "both",
    predecessors = TRUE,
    inbound_edges = TRUE,
    algorithm = "bellman-ford"
  )
  expect_equal(res$vpath, list(c(1, 2, 3)))
  expect_equal(res$epath, list(c(1, 2)))
  expect_equal(res$predecessors, c(0, 1, 2, -1, -1))
  expect_equal(res$inbound_edges, c(0, 1, 2, 0, 0))

  lifecycle::expect_deprecated(res2 <- shortest_paths(g, 1, 3, "out"))
  expect_equal(res2, shortest_paths(g, 1, 3, mode = "out"))
})

test_that("shortest_paths() returns inbound edges as an edge sequence", {
  g <- make_ring(5, directed = TRUE)

  local_igraph_options(return.vs.es = TRUE)
  res <- shortest_paths(g, 1, 3, inbound_edges = TRUE)
  expect_s3_class(res$inbound_edges, "igraph.es")
  # The source and the unreached vertices have no inbound edge.
  expect_equal(as.vector(res$inbound_edges), c(NA, 1, 2, NA, NA))
  expect_snapshot(print(res$inbound_edges))

  local_igraph_options(print.style = "cli")
  expect_snapshot(print(res$inbound_edges))
})

test_that("all_shortest_paths() tail arguments and legacy positional recovery", {
  g <- make_ring(5, directed = TRUE)

  res <- all_shortest_paths(g, 1, 3, mode = "all", weights = NA)
  expect_equal(lapply(res$vpaths, as.numeric), list(c(1, 2, 3)))
  expect_equal(res$nrgeo, rep(1, 5))

  lifecycle::expect_deprecated(res2 <- all_shortest_paths(g, 1, 3, "all"))
  expect_equal(res2, all_shortest_paths(g, 1, 3, mode = "all"))
})

test_that("subcomponent() needs exactly one vertex", {
  g <- make_ring(4)
  expect_snapshot(error = TRUE, subcomponent(g, 1:2))
  expect_snapshot(error = TRUE, subcomponent(g, integer()))
})

test_that("subcomponent() rejects a negative vertex ID", {
  # On a 2-vertex graph, -1 used to select "all but vertex 1" (#3215).
  g <- make_ring(2, directed = FALSE)
  expect_snapshot(error = TRUE, subcomponent(g, -1, mode = "all"))
  expect_equal(as.numeric(subcomponent(g, 2, mode = "all")), c(2, 1))
  V(g)$name <- c("a", "b")
  expect_equal(as_ids(subcomponent(g, "b", mode = "all")), c("b", "a"))
})

test_that("subcomponent() tail arguments and legacy positional recovery", {
  g <- make_graph(c(1, 2, 2, 3), directed = TRUE)

  expect_equal(as.numeric(sort(subcomponent(g, 2, mode = "out"))), c(2, 3))
  expect_equal(as.numeric(sort(subcomponent(g, 2, mode = "in"))), c(1, 2))

  lifecycle::expect_deprecated(res <- subcomponent(g, 2, "out"))
  expect_equal(res, subcomponent(g, 2, mode = "out"))
})

test_that("induced_subgraph() tail arguments and legacy positional recovery", {
  g <- make_ring(10)

  sub <- induced_subgraph(g, 1:3, algorithm = "create_from_scratch")
  expect_equal(vcount(sub), 3)
  expect_equal(ecount(sub), 2)
  expect_isomorphic(
    sub,
    induced_subgraph(g, 1:3, algorithm = "copy_and_delete")
  )

  lifecycle::expect_deprecated(
    res <- induced_subgraph(g, 1:3, "create_from_scratch")
  )
  expect_identical_graphs(
    res,
    induced_subgraph(g, 1:3, algorithm = "create_from_scratch")
  )
})

test_that("subgraph_from_edges() tail arguments and legacy positional recovery", {
  g <- make_ring(10)

  sub <- subgraph_from_edges(g, 1:2, delete_vertices = FALSE)
  expect_equal(vcount(sub), 10)
  expect_equal(ecount(sub), 2)

  lifecycle::expect_deprecated(res <- subgraph_from_edges(g, 1:2, FALSE))
  expect_identical_graphs(
    res,
    subgraph_from_edges(g, 1:2, delete_vertices = FALSE)
  )
})

test_that("transitivity() tail arguments and legacy positional recovery", {
  g <- make_graph(~ a - b - c - a - d)
  E(g)$weight <- 1:4

  # Unit weights reduce "barrat" to the local coefficient,
  # and isolates = "zero" maps the degree-one vertex d to 0 instead of NaN.
  expect_equal(
    transitivity(
      g,
      type = "barrat",
      vertices = V(g),
      weights = rep(1, 4),
      isolates = "zero"
    ),
    c(a = 1 / 3, b = 1, c = 1, d = 0)
  )

  lifecycle::expect_deprecated(res <- transitivity(g, "local", V(g)))
  expect_identical(res, transitivity(g, type = "local", vertices = V(g)))
})

test_that("constraint() tail arguments and legacy positional recovery", {
  g <- make_graph(~ a - b - c - a)
  E(g)$weight <- c(1, 2, 3)

  # Explicit unit weights override the weight attribute:
  # every vertex of an unweighted triangle has constraint 1.125.
  expect_equal(
    constraint(g, vertices = V(g), weights = rep(1, 3)),
    c(a = 1.125, b = 1.125, c = 1.125)
  )

  lifecycle::expect_deprecated(res <- constraint(g, V(g), rep(1, 3)))
  expect_identical(res, constraint(g, V(g), weights = rep(1, 3)))
})

test_that("reciprocity() tail arguments and legacy positional recovery", {
  g <- make_graph(c(1, 2, 2, 1, 2, 3), directed = TRUE)

  # One of the two connected dyads is reciprocated.
  expect_equal(reciprocity(g, ignore_loops = TRUE, mode = "ratio"), 0.5)

  lifecycle::expect_deprecated(res <- reciprocity(g, FALSE))
  expect_identical(res, reciprocity(g, ignore_loops = FALSE))
})

test_that("edge_density() tail arguments and legacy positional recovery", {
  g <- make_graph(c(1, 1, 1, 2), directed = FALSE)

  # With loops allowed, 2 vertices give 3 possible edges.
  expect_equal(edge_density(g, loops = TRUE), 2 / 3)

  lifecycle::expect_deprecated(res <- edge_density(g, TRUE))
  expect_identical(res, edge_density(g, loops = TRUE))
})

test_that("ego_size() tail arguments and legacy positional recovery", {
  g <- make_ring(5, directed = TRUE)

  expect_equal(
    ego_size(g, order = 1, vertices = 1, mode = "out", mindist = 1),
    1
  )

  lifecycle::expect_deprecated(res <- ego_size(g, 1, 1, "out"))
  expect_identical(res, ego_size(g, 1, 1, mode = "out"))
})

test_that("ego() tail arguments and legacy positional recovery", {
  g <- make_ring(5, directed = TRUE)

  e <- ego(g, order = 1, vertices = 1, mode = "out", mindist = 1)
  expect_equal(as.numeric(e[[1]]), 2)

  lifecycle::expect_deprecated(res <- ego(g, 1, 1, "out"))
  expect_equal(res, ego(g, 1, 1, mode = "out"))
})

test_that("make_ego_graph() tail arguments and legacy positional recovery", {
  g <- make_ring(5, directed = TRUE)

  mg <- make_ego_graph(g, order = 1, vertices = 1, mode = "out", mindist = 1)
  expect_length(mg, 1)
  expect_equal(vcount(mg[[1]]), 1)
  expect_equal(ecount(mg[[1]]), 0)

  lifecycle::expect_deprecated(res <- make_ego_graph(g, 1, 1, "out"))
  ref <- make_ego_graph(g, 1, 1, mode = "out")
  expect_length(res, length(ref))
  expect_identical_graphs(res[[1]], ref[[1]])
})

test_that("connect() tail arguments and legacy positional recovery", {
  g <- make_ring(5, directed = TRUE)

  gc <- connect(g, 2, mode = "out")
  expect_equal(ecount(gc), 10)
  expect_equal(sort(as.numeric(neighbors(gc, 1, mode = "out"))), c(2, 3))

  lifecycle::expect_deprecated(res <- connect(g, 2, "out"))
  expect_identical_graphs(res, connect(g, 2, mode = "out"))
})

test_that("coreness() tail arguments and legacy positional recovery", {
  g <- make_ring(5, directed = TRUE)

  expect_equal(coreness(g, mode = "out"), rep(1, 5))

  lifecycle::expect_deprecated(res <- coreness(g, "out"))
  expect_identical(res, coreness(g, mode = "out"))
})

test_that("topo_sort() tail arguments and legacy positional recovery", {
  g <- make_graph(c(1, 2, 2, 3), directed = TRUE)

  expect_equal(as.numeric(topo_sort(g, mode = "in")), c(3, 2, 1))

  lifecycle::expect_deprecated(res <- topo_sort(g, "in"))
  expect_equal(res, topo_sort(g, mode = "in"))
})

test_that("feedback_arc_set() tail arguments and legacy positional recovery", {
  skip_if_no_glpk()

  g <- make_ring(4, directed = TRUE)

  # The exact algorithm removes the cheapest edge of the single cycle.
  fas <- feedback_arc_set(g, weights = c(4, 3, 2, 1), algorithm = "exact_ip")
  expect_equal(as.numeric(fas), 4)

  lifecycle::expect_deprecated(res <- feedback_arc_set(g, c(4, 3, 2, 1)))
  expect_equal(res, feedback_arc_set(g, weights = c(4, 3, 2, 1)))

  # The legacy `algo` name is recovered as `algorithm`.
  lifecycle::expect_deprecated(
    res_legacy <- feedback_arc_set(
      g,
      weights = c(4, 3, 2, 1),
      algo = "exact_ip"
    )
  )
  expect_equal(res_legacy, fas)
})

test_that("feedback_vertex_set() tail arguments and legacy positional recovery", {
  skip_if_no_glpk()

  g <- make_ring(4, directed = TRUE)

  # The cheapest vertex of the single cycle is removed.
  fvs <- feedback_vertex_set(g, weights = c(4, 3, 2, 1), algorithm = "exact_ip")
  expect_equal(as.numeric(fvs), 4)

  lifecycle::expect_deprecated(res <- feedback_vertex_set(g, c(4, 3, 2, 1)))
  expect_equal(res, feedback_vertex_set(g, weights = c(4, 3, 2, 1)))

  # The legacy `algo` name is recovered as `algorithm`.
  lifecycle::expect_deprecated(
    res_legacy <- feedback_vertex_set(
      g,
      weights = c(4, 3, 2, 1),
      algo = "exact_ip"
    )
  )
  expect_equal(res_legacy, fvs)
})

test_that("girth() tail arguments and legacy positional recovery", {
  g <- make_ring(5)

  gi <- girth(g, cycle = FALSE)
  expect_equal(gi$girth, 5)
  expect_null(gi$cycle)

  lifecycle::expect_deprecated(res <- girth(g, FALSE))
  expect_equal(res, gi)
})

test_that("girth() keeps the old name `circle` working", {
  g <- make_ring(5)

  lifecycle::expect_deprecated(res <- girth(g, circle = FALSE))
  expect_identical(res, girth(g, cycle = FALSE))

  gi <- girth(g)
  expect_named(gi, c("girth", "cycle", "circle"))
  expect_length(gi$cycle, 5)
  expect_identical(gi$circle, gi$cycle)
  expect_named(girth(g, cycle = FALSE), c("girth", "cycle", "circle"))
})

test_that("components() legacy positional recovery", {
  g <- make_graph(c(1, 2, 2, 3), directed = TRUE)

  lifecycle::expect_deprecated(res <- components(g, "strong"))
  expect_equal(res$no, 3)
  expect_identical(res, components(g, mode = "strong"))
})

test_that("is_connected() tail arguments and legacy positional recovery", {
  g <- make_graph(c(1, 2, 2, 3), directed = TRUE)

  expect_false(is_connected(g, mode = "strong"))
  expect_true(is_connected(g, mode = "weak"))

  lifecycle::expect_deprecated(res <- is_connected(g, "strong"))
  expect_identical(res, is_connected(g, mode = "strong"))
})

test_that("count_components() tail arguments and legacy positional recovery", {
  g <- make_graph(c(1, 2, 2, 3), directed = TRUE)

  expect_equal(count_components(g, mode = "strong"), 3)
  expect_equal(count_components(g, mode = "weak"), 1)

  lifecycle::expect_deprecated(res <- count_components(g, "strong"))
  expect_identical(res, count_components(g, mode = "strong"))
})

test_that("count_reachable() legacy positional recovery", {
  g <- make_graph(c(1, 2, 2, 3), directed = TRUE)

  lifecycle::expect_deprecated(res <- count_reachable(g, "in"))
  expect_identical(res, count_reachable(g, mode = "in"))
})

test_that("unfold_tree() tail arguments and legacy positional recovery", {
  g <- make_tree(7, 2, mode = "out")
  g <- add_edges(g, c(2, 7, 1, 4))

  res <- unfold_tree(g, mode = "out", roots = 1)
  expect_equal(res$vertex_index, c(1, 2, 3, 4, 5, 6, 7, 4, 7))
  expect_equal(vcount(res$tree), 9)

  lifecycle::expect_deprecated(res2 <- unfold_tree(g, "out", 1))
  ref <- unfold_tree(g, mode = "out", roots = 1)
  expect_identical(res2$vertex_index, ref$vertex_index)
  expect_identical_graphs(res2$tree, ref$tree)
})

test_that("max_bipartite_match() tail arguments and legacy positional recovery", {
  g <- make_bipartite_graph(c(FALSE, FALSE, TRUE, TRUE), c(1, 3, 1, 4, 2, 4))

  # The heavy 1-4 edge beats the two unit edges combined.
  m <- max_bipartite_match(
    g,
    types = V(g)$type,
    weights = c(1, 3, 1),
    eps = 1e-4
  )
  expect_equal(m$matching_size, 1)
  expect_equal(m$matching_weight, 3)
  expect_equal(m$matching, c(4, NA, NA, 1))

  lifecycle::expect_deprecated(
    res <- max_bipartite_match(g, V(g)$type, c(1, 3, 1))
  )
  expect_identical(
    res,
    max_bipartite_match(g, V(g)$type, weights = c(1, 3, 1))
  )
})

test_that("which_mutual() tail arguments and legacy positional recovery", {
  g <- make_graph(c(1, 2, 2, 1, 3, 3), directed = TRUE)

  # loops = FALSE stops counting the self-loop as mutual.
  expect_equal(
    which_mutual(g, edges = E(g), loops = FALSE),
    c(TRUE, TRUE, FALSE)
  )

  lifecycle::expect_deprecated(res <- which_mutual(g, E(g), FALSE))
  expect_identical(res, which_mutual(g, E(g), loops = FALSE))
})

test_that("knn() tail arguments and legacy positional recovery", {
  g <- make_star(4, mode = "out")
  E(g)$weight <- 1:3

  # weights = NA ignores the weight attribute;
  # only the centre has out-neighbours, each with in-degree 1.
  r <- knn(
    g,
    vertices = V(g),
    mode = "out",
    neighbor_degree_mode = "in",
    weights = NA
  )
  expect_equal(r$knn, c(1, NaN, NaN, NaN))
  expect_equal(r$knnk, c(NaN, NaN, 1))

  lifecycle::expect_deprecated(res <- knn(g, V(g), "out"))
  expect_identical(res, knn(g, V(g), mode = "out"))
})

# ---- vertex selector rename: v/vids/nodes -> vertices -----------------

test_that("degree(v = ) is deprecated but still works", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_ring(10)
  expect_snapshot_igraph(
    res_legacy <- degree(g, v = 1:3)
  )
  expect_identical(res_legacy, degree(g, vertices = 1:3))
})

test_that("degree() rejects `vertices` supplied both directly and as `v`", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_ring(10)
  expect_snapshot(
    degree(g, vertices = 1:3, v = 1:3),
    error = TRUE
  )
})

test_that("ego(nodes = ) and induced_subgraph(vids = ) are deprecated but still work", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_ring(10)

  lifecycle::expect_deprecated(
    res_legacy <- ego(g, order = 1, nodes = 1:3)
  )
  expect_equal(res_legacy, ego(g, order = 1, vertices = 1:3))

  lifecycle::expect_deprecated(
    res_legacy <- induced_subgraph(g, vids = 1:5)
  )
  expect_identical_graphs(res_legacy, induced_subgraph(g, vertices = 1:5))
})

test_that("distances(v = ) and max_degree(v = ) are deprecated but still work", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_ring(10)

  lifecycle::expect_deprecated(
    res_legacy <- distances(g, v = 1:3)
  )
  expect_identical(res_legacy, distances(g, vertices = 1:3))

  lifecycle::expect_deprecated(
    res_legacy <- max_degree(g, v = 1:3)
  )
  expect_identical(res_legacy, max_degree(g, vertices = 1:3))
})

test_that("transitivity(vids = ) is recovered as `vertices`", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_graph(~ a - b - c - a - d)
  lifecycle::expect_deprecated(
    res_legacy <- transitivity(g, type = "local", vids = c("a", "c"))
  )
  expect_identical(
    res_legacy,
    transitivity(g, type = "local", vertices = c("a", "c"))
  )
})

test_that("subcomponent(v = ) is deprecated but still works", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_graph(~ A - +B - +C)
  lifecycle::expect_deprecated(
    res_legacy <- subcomponent(g, v = 2, mode = "out")
  )
  expect_equal(res_legacy, subcomponent(g, vertex = 2, mode = "out"))
})

test_that("edge queries with `eids = ` are deprecated but still work", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_graph(c(1, 2, 2, 1, 1, 1, 2, 3, 2, 3), directed = TRUE)

  expect_snapshot_igraph(res <- which_multiple(g, eids = 4:5))
  expect_equal(res, which_multiple(g, edges = 4:5))
  lifecycle::expect_deprecated(res <- count_multiple(g, eids = 4:5))
  expect_equal(res, count_multiple(g, edges = 4:5))
  lifecycle::expect_deprecated(res <- which_loop(g, eids = 3))
  expect_equal(res, which_loop(g, edges = 3))
  lifecycle::expect_deprecated(res <- which_mutual(g, eids = 1:2))
  expect_equal(res, which_mutual(g, edges = 1:2))
  lifecycle::expect_deprecated(res <- subgraph_from_edges(g, eids = 1:2))
  expect_identical_graphs(res, subgraph_from_edges(g, edges = 1:2))
})

test_that("snake_case renames in the structural properties recover the legacy dotted names", {
  g <- make_ring(5, directed = TRUE)
  expect_legacy_arg(
    shortest_paths,
    list(g, 1),
    "inbound.edges",
    "inbound_edges",
    FALSE
  )
  expect_legacy_arg(
    subgraph_from_edges,
    list(g, 1:2),
    "delete.vertices",
    "delete_vertices",
    FALSE
  )
  expect_legacy_arg(reciprocity, list(g), "ignore.loops", "ignore_loops", FALSE)
  expect_legacy_arg(
    knn,
    list(g, mode = "all"),
    "neighbor.degree.mode",
    "neighbor_degree_mode",
    "in"
  )
  expect_legacy_arg(dfs, list(g, 1), "order.out", "order_out", TRUE)
  cb <- function(graph, data, extra) FALSE
  expect_legacy_arg(dfs, list(g, 1), "in.callback", "in_callback", cb)
  expect_legacy_arg(dfs, list(g, 1), "out.callback", "out_callback", cb)
})

test_that("induced_subgraph(impl = ) is renamed to `algorithm`", {
  g <- make_ring(10)
  expect_legacy_arg(
    induced_subgraph,
    list(g, 1:5),
    "impl",
    "algorithm",
    "copy_and_delete"
  )
})

test_that("constraint(), ego_size(), make_ego_graph() and knn() accept their legacy selector names with a deprecation", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_graph("zachary")

  lifecycle::expect_deprecated(res_constraint <- constraint(g, nodes = 1:5))
  expect_identical(res_constraint, constraint(g, vertices = 1:5))

  lifecycle::expect_deprecated(res_size <- ego_size(g, nodes = 1:5))
  expect_identical(res_size, ego_size(g, vertices = 1:5))

  lifecycle::expect_deprecated(res_ego <- make_ego_graph(g, nodes = 1:5))
  res <- make_ego_graph(g, vertices = 1:5)
  expect_length(res_ego, length(res))
  for (i in seq_along(res)) {
    expect_identical_graphs(res_ego[[i]], res[[i]])
  }

  lifecycle::expect_deprecated(res_knn <- knn(g, vids = 1:5))
  expect_identical(res_knn, knn(g, vertices = 1:5))
})

test_that("laplacian_matrix() ignores the `weight` attribute with `weights = NA`", {
  unweighted <- make_ring(5)
  weighted <- unweighted
  E(weighted)$weight <- 1:5
  for (sparse in c(FALSE, TRUE)) {
    expect_equal(
      laplacian_matrix(weighted, weights = NA, sparse = sparse),
      laplacian_matrix(unweighted, sparse = sparse)
    )
  }
})

test_that("a defaulted `mode` on a directed graph warns about the coming change (#622)", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_ring(5, directed = TRUE)
  ug <- make_ring(5)

  expect_snapshot_igraph(degree(g))
  lifecycle::expect_deprecated(distances(g))
  lifecycle::expect_deprecated(ego(g))
  lifecycle::expect_deprecated(degree_distribution(g))

  expect_no_warning(degree(ug))
  expect_no_warning(degree(g, mode = "all"))
  expect_no_warning(degree_distribution(g, mode = "all"))
  # Positional `mode` recovered from the pre-3.0.0 signature counts as given.
  expect_identical(
    suppressWarnings(degree(g, V(g), "all")),
    degree(g, mode = "all")
  )
  # Also when it reaches `degree()` through `degree_distribution()`
  expect_identical(
    suppressWarnings(degree_distribution(g, FALSE, V(g), "out")),
    degree_distribution(g, mode = "out")
  )
})

test_that("degree_distribution() works on the null graph", {
  g <- make_empty_graph(0, directed = FALSE)
  expect_equal(degree_distribution(g), numeric())
  expect_equal(degree_distribution(g, cumulative = TRUE), numeric())
})

test_that("farthest_vertices() works on the null graph", {
  g <- make_empty_graph(0, directed = FALSE)
  res <- farthest_vertices(g)
  expect_length(res$vertices, 0)
  expect_equal(res$distance, diameter(g))
  expect_identical(res$distance, NaN)
})

test_that("farthest_vertices() handles a disconnected graph with unconnected = FALSE", {
  g <- make_graph(~ a - b, c)
  res <- farthest_vertices(g, unconnected = FALSE)
  expect_length(res$vertices, 0)
  expect_equal(res$distance, diameter(g, unconnected = FALSE))
  expect_identical(res$distance, Inf)
})

test_that("subgraph_centrality() works", {
  frucht_graph <- make_graph("Frucht")
  expect_equal(
    subgraph_centrality(frucht_graph),
    Matrix::diag(Matrix::expm(as_adjacency_matrix(
      frucht_graph,
      sparse = FALSE
    ))),
    tolerance = 1e-10
  )

  grotzsch_graph <- make_graph("Grotzsch")
  expect_equal(
    subgraph_centrality(grotzsch_graph),
    Matrix::diag(Matrix::expm(as_adjacency_matrix(
      grotzsch_graph,
      sparse = FALSE
    ))),
    tolerance = 1e-10
  )
})

test_that("subgraph_centrality() ignored edge directions", {
  igraph_local_seed(137)
  g <- sample_gnm(10, 20, directed = TRUE)
  expect_equal(
    subgraph_centrality((g)),
    subgraph_centrality(as_undirected(g, mode = "each"))
  )
})

test_that("`authority_score()` works", {
  igraph_local_seed(42)
  rlang::local_options(lifecycle_verbosity = "quiet")
  mscale <- function(x) {
    if (sd(x) != 0) {
      x <- scale(x)
    }
    if (x[1] < 0) {
      x <- -x
    }
    x
  }

  g1 <- make_graph(
    c(
      1, 3, 1, 6, 1, 10, 2, 1, 3, 1, 4, 2, 4, 7, 4, 9, 5, 4, 5, 6, 5, 8, 6, 3,
      7, 1, 7, 5, 7, 6, 7, 10, 8, 4, 9, 6, 10, 5, 10, 7
    ),
    directed = TRUE
  )
  A <- as_adjacency_matrix(g1, sparse = FALSE)
  s1 <- eigen(t(A) %*% A)$vectors[, 1]
  s2 <- authority_score(g1)$vector
  expect_equal(
    s2,
    c(
      0.519632767970952, 0.0191587307007462, 0.327572049088003,
      0.238728053455971, 0.449690304629051, 1, 0.0966933781044594,
      0.204851318050036, 0.0191587307007462, 0.653243552177761
    )
  )
  expect_equal(mscale(s1), mscale(s2), ignore_attr = TRUE)

  g2 <- make_graph(
    c(1, 2, 1, 4, 2, 3, 2, 4, 3, 1, 3, 5, 4, 3, 5, 1, 5, 2),
    directed = TRUE
  )
  A <- as_adjacency_matrix(g2, sparse = FALSE)
  s1 <- eigen(t(A) %*% A)$vectors[, 1]
  s2 <- authority_score(g2)$vector
  expect_equal(
    s2,
    c(
      0.763521118433368, 1, 0.546200349457202,
      0.918985947228995, 0.28462967654657
    )
  )
  expect_equal(mscale(s1), mscale(s2), ignore_attr = TRUE)

  rlang::with_options(lifecycle_verbosity = "warning", {
    expect_snapshot_igraph(
      s3 <- authority_score(g2, options = arpack_defaults)$vector
    )
  })
  expect_equal(s2, s3)
})

test_that("`hub_score()` works", {
  igraph_local_seed(42)
  rlang::local_options(lifecycle_verbosity = "quiet")
  mscale <- function(x) {
    if (sd(x) != 0) {
      x <- scale(x)
    }
    if (x[1] < 0) {
      x <- -x
    }
    x
  }

  g1 <- make_graph(
    c(
      1, 3, 1, 6, 1, 10, 2, 1, 3, 1, 4, 2, 4, 7, 4, 9, 5, 4, 5, 6, 5, 8, 6, 3,
      7, 1, 7, 5, 7, 6, 7, 10, 8, 4, 9, 6, 10, 5, 10, 7
    ),
    directed = TRUE
  )
  A <- as_adjacency_matrix(g1, sparse = FALSE)
  s1 <- eigen(A %*% t(A))$vectors[, 1]
  s2 <- hub_score(g1)$vector
  expect_equal(
    s2,
    c(
      0.755296579522977, 0.198139015063149, 0.198139015063149,
      0.0514804231207635, 0.550445261472941, 0.124905139108053,
      1, 0.0910284037021176, 0.381305851509012, 0.208339295395331
    )
  )
  expect_equal(mscale(s1), mscale(s2), ignore_attr = TRUE)

  g2 <- make_graph(
    c(1, 2, 1, 4, 2, 3, 2, 4, 3, 1, 3, 5, 4, 3, 5, 1, 5, 2),
    directed = TRUE
  )
  A <- as_adjacency_matrix(g2, sparse = FALSE)
  s1 <- eigen(A %*% t(A))$vectors[, 1]
  s2 <- hub_score(g2)$vector
  expect_equal(
    s2,
    c(
      1, 0.763521118433368, 0.546200349457203,
      0.28462967654657, 0.918985947228995
    )
  )
  expect_equal(mscale(s1), mscale(s2), ignore_attr = TRUE)

  rlang::with_options(lifecycle_verbosity = "warning", {
    expect_snapshot_igraph(
      s3 <- hub_score(g2, options = arpack_defaults)$vector
    )
  })
  expect_equal(s2, s3)
})

test_that("authority_score survives stress test", {
  skip_on_cran()

  igraph_local_seed(42)

  expect_principal <- function(M, lambda) {
    expect_equal(eigen(M)$values[1], lambda)
  }

  expect_ev <- function(M, v, lambda) {
    expect_equal(as.vector(M %*% v), lambda * v)
  }

  expect_good <- function(M, v, lambda) {
    expect_principal(M, lambda)
    expect_ev(M, v, lambda)
  }

  for (i in 1:100) {
    repeat {
      G <- sample_gnm(10, sample(15:25, 1), directed = FALSE)
      if (is_connected(G)) break
    }
    G <- as_directed(G, mode = "mutual")
    hs <- hits_scores(G)
    M <- as_adjacency_matrix(G, sparse = FALSE)
    expect_good(M %*% t(M), hs$hub, hs$value)
  }
})

test_that("hits_scores(scale = ) is deprecated but still works", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_star(10, mode = "in")

  expect_snapshot_igraph(
    res_legacy <- hits_scores(g, scale = FALSE)
  )
  # ARPACK starts from a random vector, so compare with a tolerance.
  expect_equal(
    res_legacy[c("hub", "authority")],
    hits_scores(g, normalized = FALSE)[c("hub", "authority")]
  )

  expect_snapshot_igraph(
    error = TRUE,
    hits_scores(g, normalized = FALSE, scale = FALSE)
  )
})

test_that("`hits_score()` works -- authority", {
  igraph_local_seed(42)
  mscale <- function(x) {
    if (sd(x) != 0) {
      x <- scale(x)
    }
    if (x[1] < 0) {
      x <- -x
    }
    x
  }

  g1 <- make_graph(
    c(
      1, 3, 1, 6, 1, 10, 2, 1, 3, 1, 4, 2, 4, 7, 4, 9, 5, 4, 5, 6, 5, 8, 6, 3,
      7, 1, 7, 5, 7, 6, 7, 10, 8, 4, 9, 6, 10, 5, 10, 7
    ),
    directed = TRUE
  )
  A <- as_adjacency_matrix(g1, sparse = FALSE)
  s1 <- eigen(t(A) %*% A)$vectors[, 1]
  s2 <- hits_scores(g1)$authority
  expect_equal(
    s2,
    c(
      0.519632767970952, 0.0191587307007462, 0.327572049088003,
      0.238728053455971, 0.449690304629051, 1, 0.0966933781044594,
      0.204851318050036, 0.0191587307007462, 0.653243552177761
    )
  )
  expect_equal(mscale(s1), mscale(s2), ignore_attr = TRUE)

  g2 <- make_graph(
    c(1, 2, 1, 4, 2, 3, 2, 4, 3, 1, 3, 5, 4, 3, 5, 1, 5, 2),
    directed = TRUE
  )
  A <- as_adjacency_matrix(g2, sparse = FALSE)
  s1 <- eigen(t(A) %*% A)$vectors[, 1]
  s2 <- hits_scores(g2)$authority
  expect_equal(
    s2,
    c(
      0.763521118433368, 1, 0.546200349457202,
      0.918985947228995, 0.28462967654657
    )
  )
  expect_equal(mscale(s1), mscale(s2), ignore_attr = TRUE)
})

test_that("`hits_scores()` works -- hub", {
  igraph_local_seed(42)
  mscale <- function(x) {
    if (sd(x) != 0) {
      x <- scale(x)
    }
    if (x[1] < 0) {
      x <- -x
    }
    x
  }

  g1 <- make_graph(
    c(
      1, 3, 1, 6, 1, 10, 2, 1, 3, 1, 4, 2, 4, 7, 4, 9, 5, 4, 5, 6, 5, 8, 6, 3,
      7, 1, 7, 5, 7, 6, 7, 10, 8, 4, 9, 6, 10, 5, 10, 7
    ),
    directed = TRUE
  )
  A <- as_adjacency_matrix(g1, sparse = FALSE)
  s1 <- eigen(A %*% t(A))$vectors[, 1]
  s2 <- hits_scores(g1)$hub
  expect_equal(
    s2,
    c(
      0.755296579522977, 0.198139015063149, 0.198139015063149,
      0.0514804231207635, 0.550445261472941, 0.124905139108053,
      1, 0.0910284037021176, 0.381305851509012, 0.208339295395331
    )
  )
  expect_equal(mscale(s1), mscale(s2), ignore_attr = TRUE)

  g2 <- make_graph(
    c(1, 2, 1, 4, 2, 3, 2, 4, 3, 1, 3, 5, 4, 3, 5, 1, 5, 2),
    directed = TRUE
  )
  A <- as_adjacency_matrix(g2, sparse = FALSE)
  s1 <- eigen(A %*% t(A))$vectors[, 1]
  s2 <- hits_scores(g2)$hub
  expect_equal(
    s2,
    c(
      1, 0.763521118433368, 0.546200349457203,
      0.28462967654657, 0.918985947228995
    )
  )
  expect_equal(mscale(s1), mscale(s2), ignore_attr = TRUE)
})

test_that("betweenness() works for kite graph", {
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
  nf <- (vcount(kite) - 1) * (vcount(kite) - 2) / 2
  bet <- structure(betweenness(kite) / nf, names = V(kite)$name)
  bet <- round(sort(bet, decreasing = TRUE), 3)
  expect_equal(
    bet,
    structure(
      c(0.389, 0.231, 0.231, 0.222, 0.102, 0.023, 0.023, 0.000, 0.000, 0.000),
      names = c("Heather", "Fernando", "Garth", "Ike", "Diane", "Andre", "Beverly", "Carol", "Ed", "Jane")
    )
  )

  bet2 <- structure(betweenness(kite, normalized = TRUE), names = V(kite)$name)
  bet2 <- round(sort(bet2, decreasing = TRUE), 3)
  expect_equal(bet2, bet)
})

test_that("weighted betweenness() works", {
  nontriv <- make_graph(c(
    0, 19, 0, 16, 0, 20, 1, 19, 2, 5, 3, 7, 3, 8,
    4, 15, 4, 11, 5, 8, 5, 19, 6, 7, 6, 10, 6, 8,
    6, 9, 7, 20, 9, 10, 9, 20, 10, 19,
    11, 12, 11, 20, 12, 15, 13, 15,
    14, 18, 14, 16, 14, 17, 15, 16, 17, 18
  ) + 1, dir = FALSE)

  E(nontriv)$weight <- c(
    0.5249, 1, 0.1934, 0.6274, 0.5249,
    0.0029, 0.3831, 0.05, 0.6274, 0.3831,
    0.5249, 0.0587, 0.0579, 0.0562, 0.0562,
    0.1934, 0.6274, 0.6274, 0.6274, 0.0418,
    0.6274, 0.3511, 0.3511, 0.1486, 1, 1,
    0.0711, 0.2409
  )

  nontrivRes <- c(
    20, 0, 0, 0, 0, 19, 80, 85, 32, 0, 10,
    75, 70, 0, 36, 81, 60, 0, 19, 19, 86
  )

  bet <- betweenness(nontriv)
  expect_equal(bet, nontrivRes)
})

test_that("betweenness()'s normalization works well", {
  g1 <- graph_from_literal(0 +-+ 1 +-+ 2)

  b11 <- betweenness(g1, normalized = TRUE, directed = FALSE)
  expect_equal(b11, c("0" = 0, "1" = 1, "2" = 0))

  b12 <- betweenness(g1, normalized = TRUE, directed = TRUE)
  expect_equal(b12, c("0" = 0, "1" = 1, "2" = 0))

  g2 <- graph_from_literal(0 --- 1 --- 2)

  b2 <- betweenness(g2, normalized = TRUE)
  expect_equal(b2, c("0" = 0, "1" = 1, "2" = 0))

  # Star centers lie on all shortest paths between other vertices.
  expect_equal(
    betweenness(make_star(5, mode = "undirected"), normalized = TRUE)[1],
    1
  )
  expect_equal(
    betweenness(make_star(5, mode = "mutual"), normalized = TRUE)[1],
    1
  )
})

test_that("betweenness() normalizes to zero in graphs with fewer than three vertices", {
  expect_equal(
    betweenness(make_empty_graph(1, directed = TRUE), normalized = TRUE),
    0
  )
  expect_equal(
    betweenness(make_graph(c(1, 2), directed = FALSE), normalized = TRUE),
    c(0, 0)
  )
  expect_equal(
    betweenness(make_graph(c(1, 2, 2, 1), directed = TRUE), normalized = TRUE),
    c(0, 0)
  )
})

test_that("betweenness() -- shortest paths are compared with tolerance when calculating betweenness", {
  # The test case below is designed in a way that the paths 3-6 and 3-4-6 have the
  # same total weight when compared with a tolerance, but they appear different
  # if the comparison is made without an epsilon tolerance due to numeric
  # inaccuracies.
  #
  # See https://github.com/igraph/rigraph/issues/314

  from <- c(1, 2, 3, 3, 3, 4, 6, 7, 2, 9, 5, 7, 9, 9, 5, 8)
  to <- c(4, 3, 6, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16)
  edges <- cbind(from, to)
  edges.dists <- c(
    1.9617537, 0.9060834, 2.2165446, 1.6251956,
    2.4473929, 0.5913490, 8.7093236, 2.8387330,
    6.1225042, 20.7217776, 6.8027218, 16.3147479,
    5.2605598, 6.6816853, 4.9482123, 1.8989790
  )

  g <- graph_from_data_frame(edges, directed = FALSE)
  result <- betweenness(g, weights = edges.dists)

  expect_equal(
    result[1:5],
    c("1" = 0, "2" = 44, "3" = 71, "4" = 36.5, "6" = 44)
  )
})

test_that("edge_betweenness() works", {
  igraph_local_seed(42)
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

  bet <- betweenness(kite)
  ebet <- edge_betweenness(kite)

  bet2 <- sapply(1:vcount(kite), function(x) {
    ae <- E(kite)[.inc(x)]
    (sum(ebet[ae]) - vcount(kite) + 1) / 2
  })

  expect_equal(unname(bet), bet2)

  #### Weighted

  E(kite)$weight <- sample(1:10, ecount(kite), replace = TRUE)

  bet <- betweenness(kite)
  ebet <- edge_betweenness(kite)
  bet2 <- sapply(1:vcount(kite), function(x) {
    ae <- E(kite)[.inc(x)]
    (sum(ebet[ae]) - vcount(kite) + 1) / 2
  })

  expect_equal(unname(bet), bet2)
})

# Subset betweenness by enumerating all shortest paths from each source to
# each target. Returns the vertex and edge scores summed over ordered pairs.
brute_subset_betweenness <- function(graph, sources, targets) {
  vb <- numeric(vcount(graph))
  eb <- numeric(ecount(graph))
  for (s in sources) {
    for (t in setdiff(targets, s)) {
      sp <- all_shortest_paths(graph, from = s, to = t)
      n_paths <- length(sp$vpaths)
      if (n_paths == 0) {
        next
      }
      for (path in sp$vpaths) {
        inner <- as.numeric(path)[-c(1, length(path))]
        vb[inner] <- vb[inner] + 1 / n_paths
      }
      for (path in sp$epaths) {
        eb[as.numeric(path)] <- eb[as.numeric(path)] + 1 / n_paths
      }
    }
  }
  list(vertex = vb, edge = eb)
}

test_that("betweenness() and edge_betweenness() compute subset betweenness", {
  g <- make_graph(
    c(1, 2, 1, 3, 2, 4, 3, 4, 4, 5, 5, 6, 2, 6, 6, 7, 3, 7),
    directed = TRUE
  )
  sources <- c(1, 2, 3)
  targets <- c(3, 6, 7)

  expected <- brute_subset_betweenness(g, sources, targets)
  expect_equal(
    betweenness(g, sources = sources, targets = targets),
    expected$vertex
  )
  expect_equal(
    edge_betweenness(g, sources = sources, targets = targets),
    expected$edge
  )

  # In undirected graphs, the scores are half of those summed over ordered
  # pairs.
  ug <- as_undirected(g)
  expected <- brute_subset_betweenness(ug, sources, targets)
  expect_equal(
    betweenness(ug, sources = sources, targets = targets),
    expected$vertex / 2
  )
  expect_equal(
    edge_betweenness(ug, sources = sources, targets = targets),
    expected$edge / 2
  )
})

test_that("subset betweenness with all vertices equals plain betweenness", {
  g <- make_graph("Zachary")
  E(g)$weight <- rep(1:3, length.out = ecount(g))

  expect_equal(betweenness(g, sources = V(g)), betweenness(g))
  expect_equal(betweenness(g, targets = V(g)), betweenness(g))
  expect_equal(
    betweenness(g, sources = V(g), targets = V(g), normalized = TRUE),
    betweenness(g, normalized = TRUE)
  )
  expect_equal(edge_betweenness(g, sources = V(g)), edge_betweenness(g))
  expect_equal(
    edge_betweenness(g, sources = V(g), targets = V(g), normalized = TRUE),
    edge_betweenness(g, normalized = TRUE)
  )
})

test_that("subset betweenness respects `vertices`, `edges` and vertex names", {
  g <- make_ring(6)
  V(g)$name <- letters[1:6]

  # Two shortest paths lead from a to d. As a is not a target and d is not a
  # source, the undirected pair counts half.
  res <- betweenness(g, vertices = c("b", "c"), sources = "a", targets = "d")
  expect_equal(res, c(b = 0.25, c = 0.25))

  eres <- edge_betweenness(g, edges = 1:2, sources = "a", targets = "d")
  expect_equal(eres, c(0.25, 0.25))
})

test_that("normalized subset betweenness divides by the number of pairs", {
  g <- make_graph(c(1, 2, 2, 3, 3, 4, 2, 5), directed = TRUE)
  sources <- c(1, 2)
  targets <- c(2, 3, 4)

  raw <- betweenness(g, sources = sources, targets = targets)
  # Ordered pairs (s, t) with s != t and neither equal to v.
  pairs <- vapply(
    seq_len(vcount(g)),
    function(v) {
      grid <- expand.grid(s = setdiff(sources, v), t = setdiff(targets, v))
      sum(grid$s != grid$t)
    },
    numeric(1)
  )
  expected <- ifelse(pairs > 0, raw / pairs, 0)
  expect_equal(
    betweenness(g, sources = sources, targets = targets, normalized = TRUE),
    expected
  )

  eraw <- edge_betweenness(g, sources = sources, targets = targets)
  # Ordered pairs (s, t) with s != t: 2 * 3 - 1.
  expect_equal(
    edge_betweenness(
      g,
      sources = sources,
      targets = targets,
      normalized = TRUE
    ),
    eraw / 5
  )
})

test_that("subset betweenness rejects duplicate sources and targets", {
  g <- make_ring(5)
  expect_snapshot(error = TRUE, {
    betweenness(g, sources = c(1, 1, 2))
  })
  expect_snapshot(error = TRUE, {
    edge_betweenness(g, targets = c(3, 3))
  })

  V(g)$name <- letters[1:5]
  expect_snapshot(error = TRUE, {
    betweenness(g, targets = c("a", "c", "c"))
  })
})

test_that("subset betweenness cannot be combined with `cutoff`", {
  g <- make_ring(5)
  expect_snapshot(error = TRUE, {
    betweenness(g, sources = 1:2, cutoff = 2)
  })
  expect_snapshot(error = TRUE, {
    edge_betweenness(g, targets = 1:2, cutoff = 0)
  })
  expect_snapshot(error = TRUE, {
    betweenness(g, sources = 1:2, cutoff = NA)
  })
  expect_snapshot(error = TRUE, {
    edge_betweenness(g, sources = 1:2, cutoff = c(-1, -1))
  })
  # A negative or infinite cutoff means no limit and is accepted.
  expect_equal(
    betweenness(g, sources = 1:2, cutoff = -1),
    betweenness(g, sources = 1:2)
  )
  expect_equal(
    edge_betweenness(g, sources = 1:2, cutoff = Inf),
    edge_betweenness(g, sources = 1:2)
  )
})

test_that("normalized subset betweenness halves the pair count for undirected paths", {
  g <- make_ring(5)
  # Six ordered pairs between {1, 2} and {3, 4}, halved to three.
  raw <- edge_betweenness(g, sources = 1:2, targets = 3:4)
  norm <- edge_betweenness(g, sources = 1:2, targets = 3:4, normalized = TRUE)
  expect_equal(norm, raw / 2)

  dg <- make_ring(5, directed = TRUE)
  expect_equal(
    edge_betweenness(
      dg,
      sources = 1:2,
      targets = 3:4,
      normalized = TRUE,
      directed = FALSE
    ),
    norm
  )
})

test_that("edge_betweenness() normalizes by the number of vertex pairs", {
  g <- make_star(5, mode = "undirected")
  # Each edge lies on the paths from its leaf to the four other vertices.
  expect_equal(edge_betweenness(g), rep(4, 4))
  expect_equal(edge_betweenness(g, normalized = TRUE), rep(4 / 10, 4))

  dg <- make_star(5, mode = "out")
  # Each edge carries a single ordered pair, out of 5 * 4.
  expect_equal(edge_betweenness(dg, normalized = TRUE), rep(1 / 20, 4))
  expect_equal(
    edge_betweenness(dg, normalized = TRUE, directed = FALSE),
    rep(4 / 10, 4)
  )
})

test_that("normalized edge_betweenness() gives zero rather than NaN without vertex pairs", {
  g <- make_graph(c(1, 1), n = 1, directed = FALSE)
  expect_equal(edge_betweenness(g, normalized = TRUE), 0)

  g2 <- make_graph(c(1, 2), directed = FALSE)
  expect_equal(edge_betweenness(g2, normalized = TRUE), 1)
})

test_that("closeness() works", {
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

  clo <- closeness(kite) * (vcount(kite) - 1)
  expect_equal(
    round(sort(clo, decreasing = TRUE), 3),
    c(Fernando = 0.643, Garth = 0.643, Diane = 0.600, Heather = 0.600, Andre = 0.529, Beverly = 0.529, Carol = 0.500, Ed = 0.500, Ike = 0.429, Jane = 0.310)
  )

  clo2 <- closeness(kite, normalized = TRUE)
  expect_equal(clo, clo2)
})

## TODO: weighted closeness

test_that("closeness() centralization works", {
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

  c1 <- closeness(kite, normalized = TRUE)
  c2 <- centr_clo(kite)
  expect_equal(unname(c1), c2$res)
  expect_equal(c2$centralization, 0.270374931581828)
  expect_equal(c2$theoretical_max, 4.23529411764706)
})

test_that("power_centrality() works", {
  ## Generate some test data from Bonacich, 1987:
  fig1 <- graph_from_literal(A -+ B -+ C:D)
  fig1.bp <- lapply(seq(0, 0.8, by = 0.2), function(x) {
    round(power_centrality(fig1, exponent = x), 2)
  })
  expect_equal(
    fig1.bp,
    list(
      c(A = 0.89, B = 1.79, C = 0, D = 0),
      c(A = 1.15, B = 1.64, C = 0, D = 0),
      c(A = 1.34, B = 1.49, C = 0, D = 0),
      c(A = 1.48, B = 1.35, C = 0, D = 0),
      c(A = 1.59, B = 1.22, C = 0, D = 0)
    )
  )

  g.c <- make_graph(c(1, 2, 1, 3, 2, 4, 3, 5), dir = FALSE)
  bp.c <- lapply(seq(-0.5, 0.5, by = 0.1), function(x) {
    round(power_centrality(g.c, exponent = x), 2)[c(1, 2, 4)]
  })

  expect_equal(
    bp.c,
    list(
      c(0.00, 1.58, 0.00),
      c(0.73, 1.45, 0.36),
      c(0.97, 1.34, 0.49),
      c(1.09, 1.27, 0.54),
      c(1.15, 1.23, 0.58),
      c(1.20, 1.20, 0.60),
      c(1.22, 1.17, 0.61),
      c(1.25, 1.16, 0.62),
      c(1.26, 1.14, 0.63),
      c(1.27, 1.13, 0.64),
      c(1.28, 1.12, 0.64)
    )
  )

  g.d <- make_graph(c(1, 2, 1, 3, 1, 4, 2, 5, 3, 6, 4, 7), dir = FALSE)
  bp.d <- lapply(seq(-0.4, 0.4, by = 0.1), function(x) {
    round(power_centrality(g.d, exponent = x), 2)[c(1, 2, 5)]
  })
  expect_equal(
    bp.d,
    list(
      c(1.62, 1.08, 0.54),
      c(1.62, 1.08, 0.54),
      c(1.62, 1.08, 0.54),
      c(1.62, 1.08, 0.54),
      c(1.62, 1.08, 0.54),
      c(1.62, 1.08, 0.54),
      c(1.62, 1.08, 0.54),
      c(1.62, 1.08, 0.54),
      c(1.62, 1.08, 0.54)
    )
  )

  g.e <- make_graph(c(1, 2, 1, 3, 1, 4, 2, 5, 2, 6, 3, 7, 3, 8, 4, 9, 4, 10), dir = FALSE)
  bp.e <- lapply(seq(-0.4, 0.4, by = 0.1), function(x) {
    round(power_centrality(g.e, exponent = x), 2)[c(1, 2, 5)]
  })
  expect_equal(
    bp.e,
    list(
      c(-1.00, 1.67, -0.33),
      c(0.36, 1.81, 0.12),
      c(1.00, 1.67, 0.33),
      c(1.30, 1.55, 0.43),
      c(1.46, 1.46, 0.49),
      c(1.57, 1.40, 0.52),
      c(1.63, 1.36, 0.54),
      c(1.68, 1.33, 0.56),
      c(1.72, 1.30, 0.57)
    )
  )

  g.f <- make_graph(c(1, 2, 1, 3, 1, 4, 2, 5, 2, 6, 2, 7, 3, 8, 3, 9, 3, 10, 4, 11, 4, 12, 4, 13),
    dir = FALSE
  )
  bp.f <- lapply(seq(-0.4, 0.4, by = 0.1), function(x) {
    round(power_centrality(g.f, exponent = x), 2)[c(1, 2, 5)]
  })
  expect_equal(
    bp.f,
    list(
      c(-1.72, 1.53, -0.57),
      c(-0.55, 2.03, -0.18),
      c(0.44, 2.05, 0.15),
      c(1.01, 1.91, 0.34),
      c(1.33, 1.78, 0.44),
      c(1.52, 1.67, 0.51),
      c(1.65, 1.59, 0.55),
      c(1.74, 1.53, 0.58),
      c(1.80, 1.48, 0.60)
    )
  )
})

test_that("eigen_centrality() works", {
  igraph_local_seed(42)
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
  evc <- round(eigen_centrality(kite)$vector, 3)
  expect_equal(
    evc,
    structure(
      c(0.732, 0.732, 0.594, 1, 0.827, 0.594, 0.827, 0.407, 0.1, 0.023),
      names = c("Andre", "Beverly", "Carol", "Diane", "Fernando", "Ed", "Garth", "Heather", "Ike", "Jane")
    )
  )

  ## Eigenvector-centrality, small stress-test

  set.seed(20250907)

  expect_principal <- function(M, lambda, eps = 1e-12) {
    expect_lt(abs(eigen(M)$values[1] - lambda), eps)
  }

  expect_ev <- function(M, v, lambda, eps = 1e-12) {
    expect_lt(max(abs(M %*% v - lambda * v)), eps)
  }

  expect_good <- function(M, v, lambda, eps = 1e-12) {
    expect_principal(M, lambda, eps)
    expect_ev(M, v, lambda, eps)
  }

  # Most of these graphs are disconnected, and warn that some centralities
  # are nearly zero; no other warning is expected.
  for (i in 1:1000) {
    G <- sample_gnm(10, sample(1:20, 1))
    ev <- withCallingHandlers(
      eigen_centrality(G),
      warning = function(w) {
        expect_match(
          conditionMessage(w),
          "eigenvector centralities are nearly zero"
        )
        invokeRestart("muffleWarning")
      }
    )
    expect_good(
      as_adjacency_matrix(G, sparse = FALSE),
      ev$vector,
      ev$value
    )
  }
})

test_that("dense alpha_centrality() works", {
  g.1 <- make_graph(c(1, 3, 2, 3, 3, 4, 4, 5), directed = TRUE)
  ac1 <- alpha_centrality(g.1, sparse = FALSE)
  expect_equal(ac1, c(1, 1, 3, 4, 5))

  g.2 <- make_graph(c(2, 1, 3, 1, 4, 1, 5, 1), directed = TRUE)
  ac2 <- alpha_centrality(g.2, sparse = FALSE)
  expect_equal(ac2, c(5, 1, 1, 1, 1))

  g.3 <- make_graph(c(1, 2, 2, 3, 3, 4, 4, 1, 5, 1), directed = TRUE)
  ac3 <- alpha_centrality(g.3, alpha = 0.5, sparse = FALSE)
  expect_equal(ac3, c(76, 68, 64, 62, 30) / 30)
})

test_that("sparse alpha_centrality() works", {
  g.1 <- make_graph(c(1, 3, 2, 3, 3, 4, 4, 5), directed = TRUE)
  ac1 <- alpha_centrality(g.1, sparse = TRUE)
  expect_equal(ac1, c(1, 1, 3, 4, 5))

  g.2 <- make_graph(c(2, 1, 3, 1, 4, 1, 5, 1), directed = TRUE)
  ac2 <- alpha_centrality(g.2, sparse = TRUE)
  expect_equal(ac2, c(5, 1, 1, 1, 1))

  g.3 <- make_graph(c(1, 2, 2, 3, 3, 4, 4, 1, 5, 1), directed = TRUE)
  ac3 <- alpha_centrality(g.3, alpha = 0.5, sparse = TRUE)
  expect_equal(ac3, c(76, 68, 64, 62, 30) / 30)
})

##############################
## weighted version

test_that("weighted dense alpha_centrality() works", {
  igraph_local_seed(42)
  star <- make_star(10, mode = "in")
  E(star)$weight <- sample(ecount(star))

  ac1 <- alpha_centrality(star, sparse = FALSE)
  expect_equal(ac1, c(46, 1, 1, 1, 1, 1, 1, 1, 1, 1))

  ac2 <- alpha_centrality(star, weights = "weight", sparse = FALSE)
  expect_equal(ac2, c(46, 1, 1, 1, 1, 1, 1, 1, 1, 1))

  ac3 <- alpha_centrality(star, weights = NA, sparse = FALSE)
  expect_equal(ac3, c(vcount(star), 1, 1, 1, 1, 1, 1, 1, 1, 1))
})

test_that("weighted sparse alpha_centrality() works", {
  igraph_local_seed(42)
  star <- make_star(10, mode = "in")
  E(star)$weight <- sample(ecount(star))

  ac1 <- alpha_centrality(star, sparse = TRUE)
  expect_equal(ac1, c(46, 1, 1, 1, 1, 1, 1, 1, 1, 1))

  ac2 <- alpha_centrality(star, weights = "weight", sparse = TRUE)
  expect_equal(ac2, c(46, 1, 1, 1, 1, 1, 1, 1, 1, 1))

  ac3 <- alpha_centrality(star, weights = NA, sparse = TRUE)
  expect_equal(ac3, c(vcount(star), 1, 1, 1, 1, 1, 1, 1, 1, 1))
})

test_that("alpha_centrality() works with custom weight attribute names", {
  igraph_local_seed(42)
  star <- make_star(10, mode = "in")
  E(star)$myweight <- sample(ecount(star))

  # Test sparse version with custom attribute name
  ac_sparse <- alpha_centrality(star, weights = "myweight", sparse = TRUE)
  expect_equal(ac_sparse, c(46, 1, 1, 1, 1, 1, 1, 1, 1, 1))

  # Test dense version with custom attribute name
  ac_dense <- alpha_centrality(star, weights = "myweight", sparse = FALSE)
  expect_equal(ac_dense, c(46, 1, 1, 1, 1, 1, 1, 1, 1, 1))

  # Ensure both versions give the same result
  expect_equal(ac_sparse, ac_dense)
})

test_that("alpha_centrality() accepts a numeric weights vector", {
  igraph_local_seed(42)
  star <- make_star(10, mode = "in")
  w <- sample(ecount(star))
  E(star)$weight <- w

  ac_attr <- alpha_centrality(star, weights = "weight", sparse = FALSE)
  ac_vec <- alpha_centrality(star, weights = w, sparse = FALSE)
  expect_equal(ac_vec, ac_attr)

  ac_attr_sp <- alpha_centrality(star, weights = "weight", sparse = TRUE)
  ac_vec_sp <- alpha_centrality(star, weights = w, sparse = TRUE)
  expect_equal(ac_vec_sp, ac_attr_sp)
})

test_that("alpha_centrality() does not mutate the input graph", {
  igraph_local_seed(42)
  star <- make_star(10, mode = "in")
  w <- sample(ecount(star))
  alpha_centrality(star, weights = w, sparse = FALSE)
  expect_false("weight" %in% edge_attr_names(star))
  alpha_centrality(star, weights = w, sparse = TRUE)
  expect_false("weight" %in% edge_attr_names(star))
})

test_that("power_centrality() supports edge weights, #903", {
  # A weighted graph and an equivalent graph with parallel edges in place of
  # weights should give the same power_centrality result when the unweighted
  # variant has the equivalent multi-edge structure.
  incidence <- matrix(c(1, 0, 1, 0, 1, 1, 1, 1, 1), nrow = 3, ncol = 3)
  bipartite <- graph_from_biadjacency_matrix(incidence)
  gph_weighted <- bipartite_projection(bipartite, which = TRUE)
  adj_weighted <- as_adjacency_matrix(gph_weighted, weights = "weight")
  gph_unweighted <- graph_from_adjacency_matrix(adj_weighted)

  expect_equal(
    power_centrality(gph_weighted, sparse = FALSE),
    power_centrality(gph_unweighted, sparse = FALSE)
  )
  expect_equal(
    power_centrality(gph_weighted, sparse = TRUE),
    power_centrality(gph_unweighted, sparse = TRUE)
  )
})

test_that("power_centrality(weights = NA) ignores `weight` attribute", {
  g <- make_ring(5, directed = FALSE)
  E(g)$weight <- c(1, 2, 3, 4, 5)
  unwt <- make_ring(5, directed = FALSE)
  expect_equal(
    power_centrality(g, weights = NA, sparse = FALSE),
    power_centrality(unwt, sparse = FALSE)
  )
})

test_that("power_centrality() accepts a numeric weights vector", {
  g <- make_ring(5, directed = FALSE)
  w <- c(1.5, 2.5, 3.5, 4.5, 5.5)
  E(g)$weight <- w
  expect_equal(
    power_centrality(g, weights = w, sparse = FALSE),
    power_centrality(g, sparse = FALSE)
  )
})

test_that("undirected alpha_centrality() works, #653", {
  g <- make_ring(10)

  ac1 <- alpha_centrality(g, sparse = TRUE)
  ac2 <- alpha_centrality(g, sparse = FALSE)
  expect_equal(ac1, ac2)

  g2 <- as_directed(g, mode = "mutual")
  ac3 <- alpha_centrality(g2, sparse = FALSE)
  expect_equal(ac1, ac3)
})

test_that("spectrum() works for symmetric matrices", {
  igraph_local_seed(42)

  std <- function(x) {
    x <- zapsmall(x)
    apply(x, 2, function(col) {
      if (any(col < 0) && col[which(col != 0)[1]] < 0) {
        -col
      } else {
        col
      }
    })
  }

  g <- sample_gnp(50, 5 / 50)
  e0 <- eigen(as_adjacency_matrix(g, sparse = FALSE))

  e1 <- spectrum(g, which = list(howmany = 4, pos = "LA"))
  expect_equal(e0$values[1:4], e1$values)
  expect_equal(std(e0$vectors[, 1:4]), std(e1$vectors))

  e2 <- spectrum(g, which = list(howmany = 4, pos = "SA"))
  expect_equal(e0$values[50:47], e2$values)
  expect_equal(std(e0$vectors[, 50:47]), std(e2$vectors))

  expect_error(
    spectrum(
      g,
      which = list(howmany = 4, pos = "SA"),
      options = arpack_defaults
    ),
    class = "defunctError"
  )
})

test_that("arpack() rejects a function as options", {
  f <- function(x, extra = NULL) x
  expect_error(
    arpack(
      f,
      options = function() list(n = 10, nev = 2, ncv = 4),
      sym = TRUE
    ),
    class = "defunctError"
  )
})

test_that("arpack works for identity matrix", {
  igraph_local_seed(42)
  f <- function(x, extra = NULL) x
  res <- arpack(f, options = list(n = 10, nev = 2, ncv = 4), sym = TRUE)
  expect_equal(res$values, c(1, 1))
})

test_that("arpack works on the Laplacian of a star", {
  igraph_local_seed(42)
  f <- function(x, extra = NULL) {
    y <- x
    y[1] <- (length(x) - 1) * x[1] - sum(x[-1])
    for (i in 2:length(x)) {
      y[i] <- x[i] - x[1]
    }
    y
  }

  r1 <- arpack(f, options = list(n = 10, nev = 1, ncv = 3), sym = TRUE)
  r2 <- eigen(laplacian_matrix(make_star(10, mode = "undirected")))

  correctSign <- function(x) {
    if (x[1] < 0) {
      -x
    } else {
      x
    }
  }
  expect_equal(r1$values, r2$values[1])
  expect_equal(correctSign(r1$vectors), correctSign(r2$vectors[, 1]))
})

####
# Complex case

test_that("arpack works for non-symmetric matrices", {
  igraph_local_seed(42)
  A <- structure(
    c(
      -6, -6, 7, 6, 1, -9, -3, 2, -9, -7, 0, 1, -7, 8,
      -7, 10, 0, 0, 1, 1, 10, 0, 8, -4, -4, -5, 8, 9, -6, 9, 3, 8,
      6, -1, 9, -9, -6, -3, -1, -7, 8, -4, -4, 10, 0, 5, -2, 0, 7,
      10, 1, 4, -8, 3, 5, 3, -7, -9, 10, -1, -4, -7, -1, 7, 5, -5,
      1, -4, 9, -2, 10, 1, -7, 7, 6, 7, -3, 0, 9, -5, -8, 1, -3,
      -3, -8, -7, -8, 10, 8, 7, 0, 6, -7, -8, 10, 10, 1, 0, -2, 6
    ),
    dim = c(10L, 10L)
  )

  f <- function(x, extra = NULL) A %*% x
  res <- arpack(
    f,
    options = list(n = 10, nev = 3, ncv = 7, which = "LM"),
    sym = FALSE
  )
  ## This is needed because they might return a different complex conjugate
  expect_equal(abs(res$values / eigen(A)$values[1:3]), c(1, 1, 1))
  expect_equal(
    (res$values[1] * res$vectors[, 1]) / (A %*% res$vectors[, 1]),
    cbind(rep(1 + 0i, nrow(A)))
  )
  expect_equal(
    (res$values[2] * res$vectors[, 2]) / (A %*% res$vectors[, 2]),
    cbind(rep(1 + 0i, nrow(A)))
  )
  expect_equal(
    abs((res$values[3] * res$vectors[, 3]) / (A %*% res$vectors[, 3])),
    cbind(rep(1, nrow(A)))
  )

  f <- function(x, extra = NULL) A %*% x
  res <- arpack(
    f,
    options = list(n = 10, nev = 4, ncv = 9, which = "LM"),
    sym = FALSE
  )
  ## This is needed because they might return a different complex conjugate
  expect_equal(abs(res$values / eigen(A)$values[1:4]), rep(1, 4))
  expect_equal(
    (res$values[1] * res$vectors[, 1]) / (A %*% res$vectors[, 1]),
    cbind(rep(1 + 0i, nrow(A)))
  )
  expect_equal(
    (res$values[2] * res$vectors[, 2]) / (A %*% res$vectors[, 2]),
    cbind(rep(1 + 0i, nrow(A)))
  )
  expect_equal(
    abs((res$values[3] * res$vectors[, 3]) / (A %*% res$vectors[, 3])),
    cbind(rep(1, nrow(A)))
  )
  expect_equal(
    abs((res$values[4] * res$vectors[, 4]) / (A %*% res$vectors[, 4])),
    cbind(rep(1, nrow(A)))
  )
})

####

# TODO: further tests for typically hard cases

test_that("eigen_centrality() defunct scale argument", {
  g <- make_ring(10, directed = FALSE)
  expect_snapshot_igraph_error({
    invisible(eigen_centrality(g, scale = TRUE))
  })
  # For some reason, this produces different outputs on Windows and macOS
  expect_snapshot_igraph_error({
    invisible(eigen_centrality(g, scale = FALSE))
  })
})

test_that("evcent() works without passing on `scale`", {
  igraph_local_seed(42)
  g <- make_star(5, mode = "undirected")
  withr::local_options(lifecycle_verbosity = "quiet")
  expect_equal(evcent(g)$vector, c(1, rep(0.5, 4)))
})

test_that("evcent() warns that `scale` is ignored", {
  g <- make_star(5, mode = "undirected")
  rlang::local_options(lifecycle_verbosity = "warning")
  for (scale in c(FALSE, TRUE)) {
    warnings <- capture_warnings(res <- evcent(g, scale = scale))
    expect_match(warnings, "`scale` argument", all = FALSE)
    expect_equal(res, suppressWarnings(evcent(g)))
  }
})

test_that("arpack() errors well", {
  f <- function(x, extra = NULL) x
  expect_snapshot_igraph_error({
    arpack(f, options = list(nev = 2, ncv = 4), sym = TRUE)
  })
  expect_snapshot_igraph_error({
    arpack(
      f,
      options = list(unknown_thing1 = 2, unknown_thing2 = 4),
      sym = TRUE
    )
  })
})

# ---- ellipsis migration: argument coverage ----------------------------

test_that("betweenness() covers migrated tail args and positional recovery", {
  rlang::local_options(lifecycle_verbosity = "warning")
  ring <- make_ring(5)
  # The weight attribute is a decoy that the explicit `weights` must override.
  E(ring)$weight <- c(100, 1, 1, 1, 1)

  res <- betweenness(
    ring,
    vertices = V(ring)[1:3],
    directed = FALSE,
    weights = rep(1, 5),
    normalized = TRUE,
    cutoff = 2
  )
  # In C5 with unit weights each vertex lies on exactly one geodesic,
  # and normalization divides by (n - 1) * (n - 2) / 2 = 6.
  expect_equal(res, rep(1 / 6, 3))
  # A cutoff of 1 removes all paths that have intermediate vertices.
  expect_equal(
    betweenness(ring, weights = rep(1, 5), cutoff = 1),
    rep(0, 5)
  )

  lifecycle::expect_deprecated(
    res_legacy <- betweenness(ring, V(ring), FALSE)
  )
  expect_identical(res_legacy, betweenness(ring, V(ring), directed = FALSE))
})

test_that("closeness() covers migrated tail args and positional recovery", {
  rlang::local_options(lifecycle_verbosity = "warning")
  path <- make_graph(c(1, 2, 2, 3), directed = TRUE)
  # The weight attribute is a decoy that the explicit `weights` must override.
  E(path)$weight <- c(5, 5)

  res <- closeness(
    path,
    vertices = V(path)[3],
    mode = "in",
    weights = c(1, 1),
    normalized = TRUE,
    cutoff = -1
  )
  # Vertex 3 is reached with distances 1 and 2, so 2 / (1 + 2).
  expect_equal(res, 2 / 3)
  # With a cutoff of 1 only the direct predecessor remains.
  expect_equal(
    closeness(
      path,
      vertices = V(path)[3],
      mode = "in",
      weights = c(1, 1),
      cutoff = 1
    ),
    1
  )

  lifecycle::expect_deprecated(
    res_legacy <- closeness(path, V(path), "in")
  )
  expect_identical(res_legacy, closeness(path, V(path), mode = "in"))
})

test_that("edge_betweenness() covers migrated tail args and positional recovery", {
  rlang::local_options(lifecycle_verbosity = "warning")
  ring <- make_ring(5)
  # The weight attribute is a decoy that the explicit `weights` must override.
  E(ring)$weight <- c(100, 1, 1, 1, 1)

  res <- edge_betweenness(
    ring,
    edges = E(ring)[1:3],
    directed = FALSE,
    weights = rep(1, 5),
    cutoff = -1
  )
  # In C5 with unit weights each edge carries three geodesics.
  expect_equal(res, rep(3, 3))
  # With a cutoff of 1 each edge only carries the path of its endpoints.
  expect_equal(
    edge_betweenness(
      ring,
      edges = E(ring)[1:3],
      weights = rep(1, 5),
      cutoff = 1
    ),
    rep(1, 3)
  )

  lifecycle::expect_deprecated(
    res_legacy <- edge_betweenness(ring, E(ring), FALSE)
  )
  expect_identical(
    res_legacy,
    edge_betweenness(ring, E(ring), directed = FALSE)
  )
})

test_that("harmonic_centrality() covers migrated tail args and positional recovery", {
  rlang::local_options(lifecycle_verbosity = "warning")
  path <- make_graph(c(1, 2, 2, 3), directed = TRUE)
  # The weight attribute is a decoy that the explicit `weights` must override.
  E(path)$weight <- c(5, 5)

  res <- harmonic_centrality(
    path,
    vertices = V(path)[3],
    mode = "in",
    weights = c(1, 1),
    normalized = TRUE,
    cutoff = -1
  )
  # Vertex 3 collects inverse distances 1 + 1/2, normalized by n - 1 = 2.
  expect_equal(res, 0.75)
  # The cutoff drops the two-step path from vertex 1.
  expect_equal(
    harmonic_centrality(
      path,
      vertices = V(path)[3],
      mode = "in",
      weights = c(1, 1),
      normalized = TRUE,
      cutoff = 1
    ),
    0.5
  )

  lifecycle::expect_deprecated(
    res_legacy <- harmonic_centrality(path, V(path), "in")
  )
  expect_identical(res_legacy, harmonic_centrality(path, V(path), mode = "in"))
})

test_that("page_rank() with a reset vector works on the null graph", {
  # igraph/igraph@4936580c0: an empty reset vector failed an assertion and
  # terminated the process.
  g <- make_empty_graph(0, directed = TRUE)
  for (algorithm in c("prpack", "arpack")) {
    res <- page_rank(g, algorithm = algorithm, personalized = numeric())
    expect_length(res$vector, 0)
  }
})

test_that("page_rank() covers migrated tail args and positional recovery", {
  rlang::local_options(lifecycle_verbosity = "warning")
  star <- make_star(10, mode = "undirected")
  # The weight attribute is a decoy that the explicit `weights` must override.
  E(star)$weight <- c(10, rep(1, 8))

  # `algorithm` keeps its default value:
  # non-default values select the legacy ARPACK implementation,
  # and `options` is only consumed by that implementation.
  res <- page_rank(
    star,
    algorithm = "prpack",
    vertices = V(star)[1:5],
    directed = FALSE,
    damping = 0.9,
    personalized = c(1, rep(0, 9)),
    weights = rep(1, 9),
    options = arpack_defaults()
  )
  expect_length(res$vector, 5)
  # All personalization mass sits on the hub, so it dominates the leaves,
  # and the unit weights keep the leaves interchangeable.
  expect_true(res$vector[1] > max(res$vector[-1]))
  expect_equal(sd(res$vector[-1]), 0)
  # PRPACK ignores the ARPACK options, and `vids` merely subsets the result.
  res_full <- page_rank(
    star,
    directed = FALSE,
    damping = 0.9,
    personalized = c(1, rep(0, 9)),
    weights = rep(1, 9)
  )
  expect_equal(res$vector, res_full$vector[1:5])
  expect_equal(sum(res_full$vector), 1)

  lifecycle::expect_deprecated(
    res_legacy <- page_rank(star, "prpack")
  )
  expect_identical(res_legacy, page_rank(star, algorithm = "prpack"))
})

test_that("page_rank(algo = ) is deprecated but still works", {
  rlang::local_options(lifecycle_verbosity = "warning")
  star <- make_star(10, mode = "undirected")
  expect_snapshot_igraph(
    res_legacy <- page_rank(star, algo = "prpack")
  )
  expect_identical(res_legacy, page_rank(star, algorithm = "prpack"))
  # `alg` prefixes both `algo` and `algorithm`, but they are the same argument,
  # so it is recovered rather than rejected as ambiguous.
  lifecycle::expect_deprecated(res_abbrev <- page_rank(star, alg = "prpack"))
  expect_identical(res_abbrev, page_rank(star, algorithm = "prpack"))
  # `d` really is ambiguous (`damping` vs `directed`) and stays an error.
  expect_error(
    page_rank(star, d = 0.5),
    "matches multiple arguments"
  )
})

test_that("strength() covers migrated tail args and positional recovery", {
  rlang::local_options(lifecycle_verbosity = "warning")
  star <- make_star(6, mode = "out")
  star <- add_edges(star, c(2, 2))
  E(star)$weight <- 1:6

  res <- strength(
    star,
    vertices = V(star)[1:3],
    mode = "out",
    loops = FALSE,
    weights = 1:6
  )
  # Only the hub has non-loop out-edges, with weights 1 to 5.
  expect_equal(res, c(15, 0, 0))
  # Counting loops adds the loop weight 6 to vertex 2.
  expect_equal(
    strength(
      star,
      vertices = V(star)[1:3],
      mode = "out",
      loops = TRUE,
      weights = 1:6
    ),
    c(15, 6, 0)
  )

  lifecycle::expect_deprecated(
    res_legacy <- strength(star, V(star), "in")
  )
  expect_identical(res_legacy, strength(star, V(star), mode = "in"))
})

test_that("diversity() covers migrated tail args and positional recovery", {
  rlang::local_options(lifecycle_verbosity = "warning")
  ring <- make_ring(10)

  res <- diversity(ring, weights = 1:10, vertices = V(ring)[1:4])
  # Scaled entropy of the two incident edge weights, e.g. {10, 1} for vertex 1.
  expect_equal(
    res,
    c(0.4394970, 0.9182958, 0.9709506, 0.9852281),
    tolerance = 1e-6
  )

  lifecycle::expect_deprecated(
    res_legacy <- diversity(ring, 1:10)
  )
  expect_identical(res_legacy, diversity(ring, weights = 1:10))
})

test_that("subgraph_centrality() handles `weights`", {
  unweighted <- make_ring(5)
  weighted <- unweighted
  E(weighted)$weight <- 1:5 / 5

  # Unlike in most other functions, the attribute is ignored by default.
  expect_equal(
    subgraph_centrality(weighted),
    subgraph_centrality(unweighted)
  )
  expect_equal(
    subgraph_centrality(weighted, weights = NULL),
    Matrix::diag(Matrix::expm(as_adjacency_matrix(weighted, sparse = FALSE)))
  )
  # An explicit vector overrides the attribute.
  expect_equal(
    subgraph_centrality(weighted, weights = rep(1, 5)),
    subgraph_centrality(unweighted)
  )

  # A weighted loop counts twice on the diagonal, as in as_adjacency_matrix()
  looped <- add_edges(weighted, c(1, 1), attr = list(weight = 0.5))
  A <- as_adjacency_matrix(looped, sparse = FALSE)
  expect_equal(A[1, 1], 1)
  expect_equal(
    subgraph_centrality(looped, weights = NULL, diag = TRUE),
    Matrix::diag(Matrix::expm(A))
  )
})

test_that("subgraph_centrality(), power_centrality() and alpha_centrality() count an undirected loop twice", {
  # A square with a loop at vertex 1
  edges <- c(1, 2, 2, 3, 3, 4, 4, 1, 1, 1)
  ug <- make_graph(edges, directed = FALSE)
  dg <- make_graph(edges, directed = TRUE)

  # The same as for the directed graph, whose A + t(A) has 2 for the loop
  expect_equal(
    subgraph_centrality(ug, diag = TRUE),
    subgraph_centrality(dg, diag = TRUE)
  )

  # As the exponent goes to zero, power centrality becomes degree centrality
  expect_equal(
    power_centrality(ug, loops = TRUE, exponent = 1e-9, normalized = TRUE),
    degree(ug) / sum(degree(ug)),
    tolerance = 1e-6
  )

  A <- as_adjacency_matrix(ug, sparse = FALSE, loops = "twice")
  for (sparse in c(TRUE, FALSE)) {
    expect_equal(
      alpha_centrality(ug, alpha = 0.1, loops = TRUE, sparse = sparse),
      as.vector(solve(diag(4) - 0.1 * t(A), rep(1, 4))),
      ignore_attr = TRUE
    )
  }
})

test_that("power_centrality() and alpha_centrality() drop loops with a weights vector (#3205)", {
  # The loop 1-1 comes first, so the weights vector has one entry per edge,
  # loop included.
  g <- make_graph(c(1, 1, 1, 2, 2, 3, 3, 4, 4, 1), directed = TRUE)
  w <- c(100, 1:4)

  # Without the loop, the loop weight must not matter.
  g_noloop <- delete_edges(g, 1)
  w_noloop <- w[-1]

  for (sparse in c(TRUE, FALSE)) {
    expect_equal(
      alpha_centrality(g, weights = w, alpha = 0.1, sparse = sparse),
      alpha_centrality(
        g_noloop,
        weights = w_noloop,
        alpha = 0.1,
        sparse = sparse
      )
    )
    expect_equal(
      power_centrality(g, weights = w, exponent = 0.1, sparse = sparse),
      power_centrality(
        g_noloop,
        weights = w_noloop,
        exponent = 0.1,
        sparse = sparse
      )
    )
  }

  # With `loops = TRUE`, sparse and dense agree as well.
  expect_equal(
    alpha_centrality(
      g,
      weights = w,
      alpha = 0.001,
      loops = TRUE,
      sparse = TRUE
    ),
    alpha_centrality(
      g,
      weights = w,
      alpha = 0.001,
      loops = TRUE,
      sparse = FALSE
    )
  )
  expect_equal(
    power_centrality(
      g,
      weights = w,
      exponent = 0.001,
      loops = TRUE,
      sparse = TRUE
    ),
    power_centrality(
      g,
      weights = w,
      exponent = 0.001,
      loops = TRUE,
      sparse = FALSE
    )
  )
})

test_that("subgraph_centrality() covers migrated tail args and positional recovery", {
  rlang::local_options(lifecycle_verbosity = "warning")
  # A square with a loop on vertex 1, so that `diag` has a visible effect.
  looped <- make_graph(c(1, 2, 2, 3, 3, 4, 4, 1, 1, 1), directed = FALSE)

  res <- subgraph_centrality(looped, diag = TRUE)
  expect_equal(
    res,
    Matrix::diag(Matrix::expm(as_adjacency_matrix(
      looped,
      sparse = FALSE,
      loops = "twice"
    ))),
    tolerance = 1e-10
  )
  expect_false(isTRUE(all.equal(res, subgraph_centrality(looped))))

  lifecycle::expect_deprecated(
    res_legacy <- subgraph_centrality(looped, TRUE)
  )
  expect_identical(res_legacy, subgraph_centrality(looped, diag = TRUE))
})

test_that("power_centrality() covers migrated tail args and positional recovery", {
  rlang::local_options(lifecycle_verbosity = "warning")
  ring <- make_ring(5)
  # The weight attribute is a decoy that the explicit `weights` must override.
  E(ring)$weight <- c(1.5, 2.5, 3.5, 4.5, 5.5)

  res <- power_centrality(
    ring,
    vertices = V(ring)[1:3],
    loops = FALSE,
    exponent = 0.2,
    normalized = TRUE,
    tol = 1e-10,
    sparse = FALSE,
    weights = rep(1, 5)
  )
  # With unit weights the ring is symmetric and rescaled scores sum to one.
  expect_equal(res, rep(1 / 5, 3))

  # The legacy `rescale` name is recovered as `normalized`.
  lifecycle::expect_deprecated(
    res_legacy <- power_centrality(
      ring,
      vertices = V(ring)[1:3],
      exponent = 0.2,
      rescale = TRUE,
      sparse = FALSE,
      weights = rep(1, 5)
    )
  )
  expect_equal(res_legacy, res)

  # `loops` toggles the adjacency diagonal of a path with a loop on vertex 2.
  looped <- make_graph(c(1, 2, 2, 3, 2, 2), directed = FALSE)
  expect_false(isTRUE(all.equal(
    power_centrality(looped, loops = TRUE, sparse = FALSE),
    power_centrality(looped, loops = FALSE, sparse = FALSE)
  )))

  lifecycle::expect_deprecated(
    res_legacy <- power_centrality(looped, V(looped), TRUE)
  )
  expect_identical(
    res_legacy,
    power_centrality(looped, V(looped), loops = TRUE)
  )
})

test_that("alpha_centrality() covers migrated tail args and positional recovery", {
  rlang::local_options(lifecycle_verbosity = "warning")
  # A small DAG with a loop on vertex 3 and a decoy weight attribute.
  dag <- make_graph(c(1, 3, 2, 3, 3, 4, 4, 5, 3, 3), directed = TRUE)
  E(dag)$weight <- rep(7, 5)

  base <- alpha_centrality(
    dag,
    alpha = 0.5,
    loops = TRUE,
    weights = NA,
    tol = 1e-8,
    sparse = FALSE
  )
  expect_equal(base, c(1, 1, 4, 3, 2.5))
  # The scores are linear in the exogenous input.
  res <- alpha_centrality(
    dag,
    vertices = V(dag)[1:3],
    alpha = 0.5,
    loops = TRUE,
    exo = 2,
    weights = NA,
    tol = 1e-8,
    sparse = FALSE
  )
  expect_equal(res, 2 * base[1:3])
  # Ignoring the loop changes the scores.
  expect_false(isTRUE(all.equal(
    base,
    alpha_centrality(
      dag,
      alpha = 0.5,
      loops = FALSE,
      weights = NA,
      sparse = FALSE
    )
  )))

  lifecycle::expect_deprecated(
    res_legacy <- alpha_centrality(dag, V(dag), 0.75)
  )
  expect_identical(res_legacy, alpha_centrality(dag, V(dag), alpha = 0.75))
})

# ---- vertex selector rename: v/vids/nodes -> vertices -----------------

test_that("closeness(vids = ) is deprecated but still works", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_ring(10)
  expect_snapshot_igraph(
    res_legacy <- closeness(g, vids = 1:3)
  )
  expect_identical(res_legacy, closeness(g, vertices = 1:3))
})

test_that("betweenness(v = ) and strength(vids = ) are deprecated but still work", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_ring(10)

  lifecycle::expect_deprecated(
    res_legacy <- betweenness(g, v = 1:3)
  )
  expect_identical(res_legacy, betweenness(g, vertices = 1:3))

  lifecycle::expect_deprecated(
    res_legacy <- strength(g, vids = 1:3)
  )
  expect_identical(res_legacy, strength(g, vertices = 1:3))
})

test_that("power_centrality(nodes = ) is deprecated but still works", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_ring(10)
  lifecycle::expect_deprecated(
    res_legacy <- power_centrality(g, nodes = 1:3, exponent = 0.2)
  )
  expect_identical(
    res_legacy,
    power_centrality(g, vertices = 1:3, exponent = 0.2)
  )
})

test_that("page_rank(vids = ) is recovered as `vertices`", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_ring(10)
  lifecycle::expect_deprecated(
    res_legacy <- page_rank(g, vids = 1:3)
  )
  expect_identical(res_legacy, page_rank(g, vertices = 1:3))
})

test_that("edge_betweenness(e = ) is deprecated but still works", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_ring(5)
  lifecycle::expect_deprecated(res <- edge_betweenness(g, e = E(g)[1:2]))
  expect_equal(res, edge_betweenness(g, edges = E(g)[1:2]))
})

# ---- C core behaviour pins ----------------------------------------------
# These pin the behaviour of the vendored C core,
# so that the vendor commit that changes it also flips the expectation.

# upstream igraph@fec442e5b: always scales the HITS scores to a maximum of one,
# so the edgeless graph no longer gives NaN; that pin is replaced by the next.

# upstream igraph@bbb078ad5: warns that the scores of an edgeless graph are
# not meaningful, so it no longer runs silently; that pin is replaced by the next.

test_that("hits_scores() on an edgeless graph warns and gives zero", {
  g <- make_empty_graph(3, directed = TRUE)
  expect_warning(res <- hits_scores(g), "no edges")
  expect_identical(res$value, 0)
  expect_identical(res$hub, c(1, 1, 1))
  expect_identical(res$authority, c(1, 1, 1))
})

# upstream igraph@bbb078ad5: warns that the scores of an undirected graph are
# its eigenvector centralities; that pin is replaced by the next.

test_that("hits_scores() on an undirected graph warns of eigenvector centralities", {
  igraph_local_seed(42)
  expect_warning(
    res <- hits_scores(make_ring(3)),
    "same as eigenvector centralities"
  )
  expect_equal(res$value, 4)
})

# upstream igraph@ab42b6f0d: warns when some eigenvector centralities are
# nearly zero, so a disconnected graph no longer runs silently; that pin is
# replaced by the next.

test_that("eigen_centrality() on a disconnected graph warns of zero scores", {
  igraph_local_seed(42)
  g <- make_star(3, mode = "undirected") + make_ring(3)
  expect_warning(res <- eigen_centrality(g), "nearly zero")
  expect_equal(res$vector, c(0, 0, 0, 1, 1, 1))

  # Both rings share the leading eigenvalue 2, so the eigenspace is spanned
  # by the two ring indicators. Which vector of it ARPACK returns follows
  # from the random start vector and differs across seeds and platforms
  # (a seed is not enough: windows-11-arm differs). Check only what holds
  # for every vector of the eigenspace. A vector that is zero on one ring
  # also brings the warning, so it is allowed but not required.
  g <- make_ring(3) + make_ring(4)
  res <- withCallingHandlers(
    eigen_centrality(g),
    warning = function(w) {
      if (grepl("nearly zero", conditionMessage(w))) {
        invokeRestart("muffleWarning")
      }
    }
  )
  expect_equal(res$value, 2)
  expect_equal(max(res$vector), 1)
  expect_gte(min(res$vector), 0)
  expect_equal(res$vector[1:3], rep(res$vector[1], 3))
  expect_equal(res$vector[4:7], rep(res$vector[4], 4))
})

test_that("diversity(vids = ), harmonic_centrality(vids = ) and alpha_centrality(nodes = ) are deprecated but still work", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_ring(10)

  lifecycle::expect_deprecated(
    res_div <- diversity(g, weights = 1:10, vids = 1:3)
  )
  expect_identical(res_div, diversity(g, weights = 1:10, vertices = 1:3))

  lifecycle::expect_deprecated(
    res_harm <- harmonic_centrality(g, vids = 1:3)
  )
  expect_identical(res_harm, harmonic_centrality(g, vertices = 1:3))

  lifecycle::expect_deprecated(
    res_alpha <- alpha_centrality(g, nodes = 1:3)
  )
  expect_identical(res_alpha, alpha_centrality(g, vertices = 1:3))
})

test_that("eigen_centrality() takes `mode`; `directed` maps onto it (#3146)", {
  igraph_local_seed(42)
  g <- make_graph(c(1, 2, 2, 3, 3, 1, 3, 4, 4, 1), directed = TRUE)

  # `directed = TRUE` was `mode = "out"`, `directed = FALSE` was `mode = "all"`.
  lifecycle::expect_deprecated(old_dir <- eigen_centrality(g, directed = TRUE))
  expect_equal(old_dir$vector, eigen_centrality(g, mode = "out")$vector)
  lifecycle::expect_deprecated(
    old_undir <- eigen_centrality(g, directed = FALSE)
  )
  expect_equal(old_undir$vector, eigen_centrality(g, mode = "all")$vector)
  expect_false(isTRUE(all.equal(old_dir$vector, old_undir$vector)))

  # The default keeps `"all"`, and warns for a directed graph only.
  lifecycle::expect_deprecated(def <- eigen_centrality(g))
  expect_equal(def$vector, old_undir$vector)
  expect_no_warning(eigen_centrality(as_undirected(g)))

  expect_snapshot(error = TRUE, {
    eigen_centrality(g, mode = "out", directed = TRUE)
    eigen_centrality(g, directed = NA)
  })
})

test_that("subgraph_centrality() works on the null graph", {
  expect_equal(
    subgraph_centrality(make_empty_graph(0, directed = FALSE)),
    numeric()
  )
})

test_that("alpha_centrality() works on the null graph", {
  g <- make_empty_graph(0, directed = TRUE)
  expect_equal(alpha_centrality(g), numeric())
  expect_equal(alpha_centrality(g, sparse = FALSE), numeric())
})

test_that("community detection functions work", {
  igraph_local_seed(42)

  cluster_algos <- list(
    "cluster_edge_betweenness",
    "cluster_fast_greedy",
    "cluster_label_prop",
    "cluster_leading_eigen",
    "cluster_louvain",
    "cluster_spinglass",
    "cluster_walktrap"
  )
  if (has_glpk()) {
    cluster_algos <- c(cluster_algos, "cluster_optimal")
  }

  karate <- make_graph("Zachary")

  for (algo in cluster_algos) {
    karate_clustering <- do.call(algo, list(karate))

    expect_equal(
      modularity(karate_clustering),
      modularity(karate, membership(karate_clustering))
    )

    karate_comunities <- communities(karate_clustering)
    flat_karate_communities <- unlist(karate_comunities)
    is_vertex_in_several_clusters <- duplicated(flat_karate_communities)
    expect_false(any(is_vertex_in_several_clusters))
    is_cluster_id_valid <- flat_karate_communities <= vcount(karate) &
      flat_karate_communities >= 1
    expect_true(all(is_cluster_id_valid))
    expect_length(karate_clustering, max(membership(karate_clustering)))
  }

  karate_fgreedy <- cluster_fast_greedy(karate)
  m1 <- modularity(karate, cut_at(karate_fgreedy, no = 1))
  expect_equal(m1, 0)

  m2 <- modularity(karate, cut_at(karate_fgreedy, no = 2))
  expect_equal(m2, 0.3717948718)

  m3 <- modularity(karate, cut_at(karate_fgreedy, no = 3))
  expect_equal(m3, 0.3806706114)

  m4 <- modularity(karate, cut_at(karate_fgreedy, no = 4))
  expect_equal(m4, 0.3759861933)

  cr <- crossing(karate_fgreedy, karate)
  expect_equal(
    cr,
    c(
      TRUE, TRUE, TRUE, FALSE, FALSE,
      FALSE, TRUE, TRUE, FALSE, FALSE,
      TRUE, TRUE, TRUE, FALSE, TRUE, TRUE,
      FALSE, FALSE, FALSE, FALSE, FALSE, TRUE,
      FALSE, TRUE, FALSE, FALSE, TRUE, TRUE, TRUE,
      FALSE, TRUE, FALSE, FALSE, FALSE, FALSE,
      FALSE, FALSE, FALSE, FALSE, FALSE, FALSE,
      FALSE, FALSE, FALSE, TRUE, TRUE, FALSE,
      FALSE, FALSE, FALSE, FALSE, FALSE, TRUE,
      FALSE, FALSE, FALSE, FALSE, FALSE, FALSE,
      FALSE, FALSE, FALSE, FALSE, FALSE, FALSE,
      FALSE, FALSE, FALSE, FALSE, FALSE, FALSE,
      FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE
    )
  )
})

test_that("creating communities objects works", {
  igraph_local_seed(42)

  karate <- make_graph("Zachary")

  membership <- sample(1:2, vcount(karate), replace = TRUE)
  mod <- modularity(karate, membership)
  comm <- make_clusters(
    algorithm = "random",
    membership = membership,
    modularity = mod
  )

  expect_equal(membership(comm), membership)
  expect_equal(modularity(comm), mod)
  expect_equal(algorithm(comm), "random")
})

test_that("communities function works", {
  skip_if_no_glpk()
  karate <- make_graph("Zachary")
  karate_optimal <- cluster_optimal(karate)
  karate_coms <- communities(karate_optimal)
  expect_equal(
    karate_coms,
    structure(
      list(
        `1` = c(1L, 2L, 3L, 4L, 8L, 12L, 13L, 14L, 18L, 20L, 22L),
        `2` = c(5L, 6L, 7L, 11L, 17L),
        `3` = c(9L, 10L, 15L, 16L, 19L, 21L, 23L, 27L, 30L, 31L, 33L, 34L),
        `4` = c(24L, 25L, 26L, 28L, 29L, 32L)
      ),
      dim = 4L,
      dimnames = list(c("1", "2", "3", "4"))
    )
  )

  double_ring <- make_ring(5) + make_ring(5)
  V(double_ring)$name <- letters[1:10]
  double_ring_optimal <- cluster_optimal(double_ring)
  double_ring_coms <- communities(double_ring_optimal)
  expect_equal(
    double_ring_coms,
    structure(
      list(
        `1` = letters[1:5],
        `2` = letters[6:10]
      ),
      dim = 2L,
      dimnames = list(c("1", "2"))
    )
  )
})

test_that("cluster_edge_betweenness works", {
  karate <- make_graph("Zachary")
  karate_ebc <- cluster_edge_betweenness(karate)

  expect_equal(
    max(karate_ebc$modularity),
    modularity(karate, karate_ebc$membership)
  )
  expect_equal(
    membership(karate_ebc),
    c(
      1, 1, 2, 1, 3, 3, 3, 1, 4, 5, 3,
      1, 1, 1, 4, 4, 3, 1, 4, 1, 4, 1,
      4, 4, 2, 2, 4, 2, 2, 4, 4, 2, 4, 4
    )
  )
  expect_length(karate_ebc, 5)
  expect_equal(as.numeric(sizes(karate_ebc)), c(10, 6, 5, 12, 1))

  karate_dendro <- as.dendrogram(karate_ebc)
  expect_output(print(karate_dendro), "2 branches.*34 members.*height 33")
  expect_output(
    print(karate_dendro[[1]]),
    "2 branches.*15 members.*height 31"
  )
  expect_output(
    print(karate_dendro[[2]]),
    "2 branches.*19 members.*height 32"
  )
  m2 <- cut_at(karate_ebc, no = 3)
  expect_equal(
    modularity(karate, m2),
    karate_ebc$modularity[length(karate_ebc$modularity) - 2]
  )
})

test_that("cluster_fast_greedy works", {
  igraph_local_seed(42)

  karate <- make_graph("Zachary")
  karate_fc <- cluster_fast_greedy(karate)

  expect_equal(
    modularity(karate, karate_fc$membership),
    max(karate_fc$modularity)
  )
  expect_equal(
    membership(karate_fc),
    c(
      1, 3, 3, 3, 1, 1, 1, 3, 2, 3, 1,
      1, 3, 3, 2, 2, 1, 3, 2, 1, 2, 3,
      2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2
    )
  )
  expect_length(karate_fc, 3)
  expect_equal(as.numeric(sizes(karate_fc)), c(8, 17, 9))

  karate_dendro <- as.dendrogram(karate_fc)
  expect_output(print(karate_dendro), "2 branches.*34 members.*height 33")
  expect_output(print(karate_dendro[[1]]), "2 branches.*17 members.*height 32")
  expect_output(print(karate_dendro[[2]]), "2 branches.*17 members.*height 30")
  m2 <- cut_at(karate_fc, no = 3)
  expect_equal(
    modularity(karate, m2),
    karate_fc$modularity[length(karate_fc$modularity) - 2]
  )
})

test_that("label.propagation.community works", {
  karate <- make_graph("Zachary")
  igraph_local_seed(20231029)
  karate_lpc <- cluster_label_prop(karate)
  expect_equal(karate_lpc$modularity, modularity(karate, karate_lpc$membership))

  expect_in(length(karate_lpc), 1:5)
  expect_in(membership(karate_lpc), seq_along(karate_lpc))
  expect_s3_class(sizes(karate_lpc), "table")
  expect_equal(sum(sizes(karate_lpc)), vcount(karate))
  expect_identical(
    sizes(karate_lpc),
    table(membership(karate_lpc), dnn = "Community sizes")
  )
})

test_that("cluster_leading_eigen works", {
  igraph_local_seed(20230115)

  check_eigen_value <- function(
    membership,
    community,
    value,
    vector,
    multiplier,
    extra
  ) {
    M <- sapply(seq_along(vector), function(x) {
      v <- rep(0, length(vector))
      v[x] <- 1
      multiplier(v)
    })
    ev <- eigen(M)

    expect_equal(ev$values[1], value)
    if (sign(ev$vectors[1, 1]) != sign(vector[1])) {
      ev$vectors <- -ev$vectors
    }
    expect_equal(ev$vectors[, 1], vector)
    FALSE # Continue
  }

  karate <- make_graph("Zachary")
  karate_lc <- cluster_leading_eigen(karate, callback = check_eigen_value)

  expect_equal(karate_lc$modularity, modularity(karate, karate_lc$membership))
  expect_equal(
    membership(karate_lc),
    c(
      1, 3, 3, 3, 1, 1, 1, 3, 2, 2, 1,
      1, 3, 3, 2, 2, 1, 3, 2, 3, 2, 3,
      2, 4, 4, 4, 2, 4, 4, 2, 2, 4, 2, 2
    )
  )
  expect_length(karate_lc, 4)
  expect_equal(
    sizes(karate_lc),
    structure(
      c(7L, 12L, 9L, 6L),
      dim = 4L,
      dimnames = structure(
        list(`Community sizes` = c("1", "2", "3", "4")),
        names = "Community sizes"
      ),
      class = "table"
    )
  )

  ## Check that the modularity matrix is correct

  mod_mat_caller <- function(
    membership,
    community,
    value,
    vector,
    multiplier,
    extra
  ) {
    M <- sapply(seq_along(vector), function(x) {
      v <- rep(0, length(vector))
      v[x] <- 1
      multiplier(v)
    })
    myc <- membership == community
    B <- A[myc, myc] - (deg[myc] %*% t(deg[myc])) / 2 / ec
    BG <- B - diag(rowSums(B))

    expect_equal(M, BG)
    FALSE # Continue
  }

  A <- as_adjacency_matrix(karate, sparse = FALSE)
  ec <- ecount(karate)
  deg <- degree(karate)
  cluster_leading_eigen(karate, callback = mod_mat_caller)
})

test_that("cluster_leading_eigen() callbacks continue the random stream", {
  igraph_local_seed(3)
  draws <- NULL
  cluster_leading_eigen(make_graph("Zachary"), callback = function(...) {
    draws <<- c(draws, runif(1))
    FALSE
  })
  # The engine draws ARPACK's start vector before the first callback, so the
  # callback continues past those draws, as in igraph 2.3.4, instead of
  # repeating them.
  expect_equal(draws[[1]], 0.766, tolerance = 1e-3)
})

test_that("cluster_leading_eigen is deterministic", {
  ## Stress-test. We skip this on R 3.4 and 3.5 because it seems like
  ## the results are not entirely deterministic there.

  skip_if(getRversion() < "3.6")

  igraph_local_seed(42)

  for (i in 1:100) {
    g_rand <- sample_gnm(20, sample(5:40, 1))
    lec1 <- cluster_leading_eigen(g_rand)
    lec2 <- cluster_leading_eigen(g_rand)
    expect_equal(
      membership(lec1),
      membership(lec2)
    )
  }
})

test_that("cut_at works with cluster_leading_eigen partial dendrograms", {
  igraph_local_seed(42)
  g <- make_full_graph(5) %du% make_full_graph(5) %du% make_full_graph(5)
  g <- add_edges(g, c(1, 6, 1, 11, 6, 11))
  lec <- cluster_leading_eigen(g)

  # The algorithm finds 3 communities, with a partial dendrogram (2 merges)
  expect_equal(max(membership(lec)), 3L)
  expect_equal(nrow(lec$merges), 2L)

  # cut_at with no= should return the original 3 communities
  m3 <- cut_at(lec, no = 3)
  expect_equal(length(unique(m3)), 3L)
  expect_equal(m3, membership(lec))

  # cut_at with no=2 should merge 2 of the 3 communities
  m2 <- cut_at(lec, no = 2)
  expect_equal(length(unique(m2)), 2L)

  # cut_at with no=1 should put all vertices in one community
  m1 <- cut_at(lec, no = 1)
  expect_equal(length(unique(m1)), 1L)
  expect_true(all(m1 == m1[1]))

  # cut_at with steps= should work equivalently
  expect_equal(cut_at(lec, steps = 0), cut_at(lec, no = 3))
  expect_equal(cut_at(lec, steps = 1), cut_at(lec, no = 2))
  expect_equal(cut_at(lec, steps = 2), cut_at(lec, no = 1))

  # Asking for too many communities should warn and clamp
  expect_warning(
    m_excess <- cut_at(lec, no = 10),
    "Cannot have that many communities"
  )
  expect_equal(m_excess, membership(lec))

  # Asking for too many steps should warn and clamp
  expect_warning(
    m_excess_steps <- cut_at(lec, steps = 10),
    "Cannot make that many steps"
  )
  expect_equal(m_excess_steps, cut_at(lec, no = 1))

  # Asking for too few communities should warn and clamp to the dendrogram floor
  expect_warning(
    m_too_few <- cut_at(lec, no = 0),
    "Cannot have that few communities"
  )
  expect_equal(m_too_few, cut_at(lec, no = 1))

  # Boundary values (no == n_initial, no == min_communities) must not warn
  expect_no_warning(cut_at(lec, no = 3))
  expect_no_warning(cut_at(lec, no = 1))
  expect_no_warning(cut_at(lec, steps = 0))
  expect_no_warning(cut_at(lec, steps = nrow(lec$merges)))
})

test_that("cut_at handles cluster_leading_eigen with no merges", {
  igraph_local_seed(42)
  # Single-community result: nrow(merges) == 0, so no cuts are possible
  lec <- cluster_leading_eigen(make_full_graph(5))
  expect_equal(max(membership(lec)), 1L)
  expect_equal(nrow(lec$merges), 0L)

  expect_equal(cut_at(lec, no = 1), rep(1, 5))
  expect_equal(cut_at(lec, steps = 0), rep(1, 5))

  # Anything beyond the trivial cut must clamp with a warning
  expect_warning(cut_at(lec, no = 2), "Cannot have that many communities")
  expect_warning(cut_at(lec, steps = 1), "Cannot make that many steps")
})

test_that("cut_at handles cluster_leading_eigen with deeper dendrograms", {
  igraph_local_seed(42)
  # Ring of 6 cliques: leading eigen finds 6 communities with 5 merges,
  # exercising more than the trivial 3->2->1 chain.
  g <- Reduce(`%du%`, replicate(6, make_full_graph(4), simplify = FALSE))
  bridges <- as.vector(rbind(
    seq(1, by = 4, length.out = 6),
    c(seq(5, by = 4, length.out = 5), 1)
  ))
  g <- add_edges(g, bridges)
  lec <- cluster_leading_eigen(g)
  expect_equal(max(membership(lec)), 6L)
  expect_equal(nrow(lec$merges), 5L)

  # Each step should reduce the community count by exactly one
  for (k in seq_len(6)) {
    expect_equal(length(unique(cut_at(lec, no = k))), k)
  }
  for (s in seq(0, 5)) {
    expect_equal(length(unique(cut_at(lec, steps = s))), 6L - s)
    expect_equal(cut_at(lec, steps = s), cut_at(lec, no = 6L - s))
  }
})

test_that("dendrogram converters reject cluster_leading_eigen() results", {
  igraph_local_seed(42)
  # Merges of a leading eigenvector result join communities, not vertices.
  g <- make_graph(c(1, 5, 1, 6, 6, 5, 5, 4, 2, 4, 4, 3, 2, 3), directed = FALSE)
  lec <- cluster_leading_eigen(g)
  expect_equal(as.vector(membership(lec)), c(1, 2, 2, 2, 1, 1))
  expect_true(is_hierarchical(lec))

  expect_snapshot(error = TRUE, as.dendrogram(lec))
  expect_error(as.hclust(lec), "leading eigenvector", class = "rlang_error")
  expect_error(plot_dendrogram(lec), "leading eigenvector")
  skip_if_not_installed("ape")
  expect_error(ape::as.phylo(lec), "leading eigenvector")

  # The supported routes still work and agree with the membership.
  expect_equal(cut_at(lec, no = 2), as.vector(membership(lec)))
  expect_equal(length(unique(cut_at(lec, no = 1))), 1)
})

test_that("dendrogram converters still work for other hierarchical methods", {
  igraph_local_seed(42)
  karate <- make_graph("Zachary")
  fg <- cluster_fast_greedy(karate)
  hc <- as.hclust(fg)
  expect_s3_class(hc, "hclust")
  expect_s3_class(as.dendrogram(fg), "dendrogram")
  # `cutree()` on the hclust agrees with `cut_at()` up to label permutation.
  tab <- table(stats::cutree(hc, 3), cut_at(fg, no = 3))
  expect_equal(sum(tab > 0), 3)

  expect_error(as.dendrogram(cluster_louvain(karate)), "Not a hierarchical")
})

test_that("dendrogram converters work for graphs without edges (#3205)", {
  g <- make_empty_graph(3, directed = FALSE)

  fg <- cluster_fast_greedy(g)
  dend <- as.dendrogram(fg)
  expect_s3_class(dend, "dendrogram")
  expect_equal(attr(dend, "members"), 3)
  hc <- as.hclust(fg)
  expect_s3_class(hc, "hclust")
  expect_equal(nrow(hc$merge), 2)

  wt <- cluster_walktrap(g)
  expect_s3_class(as.dendrogram(wt), "dendrogram")
  expect_equal(nrow(as.hclust(wt)$merge), 2)

  # A single missing merge, between two isolated vertices
  g2 <- make_empty_graph(2, directed = FALSE)
  expect_equal(nrow(as.hclust(cluster_fast_greedy(g2))$merge), 1)
})

test_that("dendrogram converters give a clear error for a single vertex", {
  fg <- cluster_fast_greedy(make_empty_graph(1, directed = FALSE))
  expect_snapshot(error = TRUE, as.dendrogram(fg))
  expect_error(as.hclust(fg), "fewer than two vertices", class = "rlang_error")
})

test_that("cluster_leiden works", {
  igraph_local_seed(42)

  karate <- make_graph("Zachary")
  karate_leiden <- cluster_leiden(karate, resolution = 0.06)

  expect_equal(
    membership(karate_leiden),
    c(
      1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1,
      1, 1, 1, 2, 2, 1, 1, 2, 1, 2, 1,
      2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2
    )
  )
  expect_length(karate_leiden, 2)
  expect_equal(
    sizes(karate_leiden),
    structure(
      c(17L, 17L),
      dim = 2L,
      dimnames = structure(
        list(`Community sizes` = c("1", "2")),
        names = "Community sizes"
      ),
      class = "table"
    )
  )

  karate_leiden_mod <- cluster_leiden(karate, "modularity")

  expect_equal(
    membership(karate_leiden_mod),
    c(
      1, 1, 1, 1, 2, 2, 2, 1, 3, 3, 2, 1, 1,
      1, 3, 3, 2, 1, 3, 1, 3, 1, 3, 4, 4, 4,
      3, 4, 4, 3, 3, 4, 3, 3
    )
  )
  expect_length(karate_leiden_mod, 4)
  expect_equal(
    sizes(karate_leiden_mod),
    structure(
      c(11L, 5L, 12L, 6L),
      dim = 4L,
      dimnames = structure(
        list(`Community sizes` = c("1", "2", "3", "4")),
        names = "Community sizes"
      ),
      class = "table"
    )
  )
})

test_that("cluster_leiden() rejects the defunct resolution_parameter argument", {
  g <- make_graph("Zachary")
  expect_snapshot_igraph_error(
    cluster_leiden(g, "modularity", resolution_parameter = 1.5)
  )
})

test_that("cluster_leiden() rejects a positional resolution_parameter", {
  rlang::local_options(lifecycle_verbosity = "quiet")
  g <- make_graph("Zachary")
  expect_error(
    cluster_leiden(g, "modularity", NULL, 1.5),
    class = "defunctError"
  )
})

test_that("cluster_leiden() recovers legacy abbreviated arguments", {
  rlang::local_options(lifecycle_verbosity = "quiet")
  g <- make_graph("Zachary")
  w <- degree(g)

  # `vert` meant `vertex_weights` before `vertex_in_weights` was added.
  igraph_local_seed(42)
  expected <- cluster_leiden(g, resolution = 0.06, vertex_weights = w)
  igraph_local_seed(42)
  expect_identical(
    membership(cluster_leiden(g, resolution = 0.06, vert = w)),
    membership(expected)
  )

  # `res` meant `resolution_parameter`, which is defunct.
  expect_error(
    cluster_leiden(g, "modularity", res = 1.5),
    class = "defunctError"
  )
})

test_that("cluster_leiden() maximizes directed modularity", {
  igraph_local_seed(42)
  g <- sample_pa(100, m = 2, directed = TRUE)
  E(g)$weight <- sample(1:3, ecount(g), replace = TRUE)

  res <- cluster_leiden(g, "modularity")
  expect_equal(res$quality, modularity(g, membership(res), directed = TRUE))

  # The same objective with explicit out- and in-weights
  igraph_local_seed(42)
  custom <- cluster_leiden(
    g,
    "modularity",
    vertex_weights = strength(g, mode = "out"),
    vertex_in_weights = strength(g, mode = "in")
  )
  igraph_local_seed(42)
  res <- cluster_leiden(g, "modularity")
  expect_equal(membership(custom), membership(res))
  expect_equal(custom$quality, res$quality)
})

test_that("cluster_leiden() takes self-loops into account for modularity", {
  karate <- make_graph("Zachary")
  karate <- add_edges(karate, cbind(1:10, 1:10))
  igraph_local_seed(42)
  res <- cluster_leiden(karate, "modularity")
  expect_equal(res$quality, modularity(karate, membership(res)))
})

test_that("cluster_leiden(weights = NA) ignores the weight attribute", {
  karate <- make_graph("Zachary")
  igraph_local_seed(42)
  unweighted <- cluster_leiden(karate, "modularity")

  E(karate)$weight <- rep(c(1, 10), length.out = ecount(karate))
  igraph_local_seed(42)
  res <- cluster_leiden(karate, "modularity", weights = NA)
  expect_equal(membership(res), membership(unweighted))
  expect_equal(res$quality, unweighted$quality)
})

test_that("cluster_leiden() ignores a weight vertex attribute", {
  karate <- make_graph("Zachary")
  igraph_local_seed(42)
  plain <- cluster_leiden(karate, "CPM", resolution = 0.05)

  V(karate)$weight <- rep(c(1, 100), length.out = vcount(karate))
  igraph_local_seed(42)
  res <- cluster_leiden(karate, "CPM", resolution = 0.05)
  expect_equal(membership(res), membership(plain))

  # Nor as `vertex_in_weights` when only `vertex_weights` is given
  igraph_local_seed(42)
  custom <- cluster_leiden(
    karate,
    "modularity",
    vertex_weights = degree(karate)
  )
  V(karate)$weight <- NULL
  igraph_local_seed(42)
  custom_plain <- cluster_leiden(
    karate,
    "modularity",
    vertex_weights = degree(karate)
  )
  expect_equal(membership(custom), membership(custom_plain))

  foodweb <- make_graph(c(1, 2, 2, 3, 3, 1, 3, 4, 4, 5, 5, 6, 6, 4), directed = TRUE)
  w <- degree(foodweb, mode = "out")
  igraph_local_seed(42)
  directed_plain <- cluster_leiden(foodweb, "modularity", vertex_weights = w)
  V(foodweb)$weight <- 1:6
  igraph_local_seed(42)
  directed_attr <- cluster_leiden(foodweb, "modularity", vertex_weights = w)
  expect_equal(membership(directed_attr), membership(directed_plain))
})

test_that("cluster_leiden() scales the resolution for custom vertex weights with modularity", {
  karate <- make_graph("Zachary")
  igraph_local_seed(42)
  res <- cluster_leiden(karate, "modularity", resolution = 0.8)
  igraph_local_seed(42)
  custom <- cluster_leiden(
    karate,
    "modularity",
    resolution = 0.8,
    vertex_weights = degree(karate)
  )
  expect_equal(membership(custom), membership(res))
  expect_equal(custom$quality, res$quality)
})

test_that("cluster_leiden() with ER equals CPM at the density resolution", {
  karate <- make_graph("Zachary")
  p <- 2 * ecount(karate) / vcount(karate)^2
  igraph_local_seed(42)
  er <- cluster_leiden(karate, "ER", resolution = 0.5)
  igraph_local_seed(42)
  cpm <- cluster_leiden(karate, "CPM", resolution = 0.5 * p)
  expect_equal(membership(er), membership(cpm))
  expect_equal(er$quality, cpm$quality)
})

test_that("cluster_leiden() warns when CPM is used without a resolution", {
  karate <- make_graph("Zachary")
  igraph_local_seed(42)
  expect_snapshot(res <- cluster_leiden(karate))
  expect_no_warning(cluster_leiden(karate, resolution = 1))
  expect_no_warning(cluster_leiden(karate, "modularity"))
})

test_that("cluster_leiden() errors", {
  karate <- make_graph("Zachary")
  E(karate)$weight <- c(-1, rep(1, ecount(karate) - 1))
  expect_snapshot_igraph_error(cluster_leiden(karate, "modularity"))
  expect_snapshot_igraph_error(
    cluster_leiden(karate, "ER", weights = NA, vertex_weights = degree(karate))
  )
  expect_snapshot_igraph_error(
    cluster_leiden(
      karate,
      "CPM",
      resolution = 0.1,
      vertex_in_weights = degree(karate)
    )
  )
  expect_snapshot_igraph_error(
    cluster_leiden(karate, "modularity", vertex_weights = c(NA, 2:34))
  )
  expect_snapshot_igraph_error(
    cluster_leiden(
      karate,
      "modularity",
      weights = c(NA, 2:78),
      vertex_weights = 1:34
    )
  )
})

test_that("cluster_leiden(n_iter = 0) iterates until convergence", {
  karate <- make_graph("Zachary")
  igraph_local_seed(42)
  res <- cluster_leiden(karate, "modularity", n_iter = 0)
  expect_equal(res$quality, modularity(karate, membership(res)))
  # A converged partition does not change in a further iteration
  igraph_local_seed(1)
  again <- cluster_leiden(
    karate,
    "modularity",
    initial_membership = membership(res),
    n_iter = 1
  )
  expect_equal(membership(again), membership(res))
})

test_that("cluster_leiden() reports modularity as its quality", {
  karate <- make_graph("Zachary")
  for (resolution in c(0.5, 1, 2)) {
    igraph_local_seed(42)
    karate_leiden <- cluster_leiden(
      karate,
      "modularity",
      resolution = resolution
    )
    expect_equal(
      karate_leiden$quality,
      modularity(karate, membership(karate_leiden), resolution = resolution)
    )
  }

  triangles <- make_graph(~ 1-2-3-1, 4-5-6-4, 3-4)
  E(triangles)$weight <- c(2, 2, 2, 3, 3, 3, 1)
  igraph_local_seed(42)
  triangles_leiden <- cluster_leiden(triangles, "modularity")
  expect_equal(unname(membership(triangles_leiden)), c(1, 1, 1, 2, 2, 2))
  expect_equal(
    triangles_leiden$quality,
    modularity(triangles, membership(triangles_leiden))
  )
})

test_that("cluster_leiden() resolution controls the number of communities", {
  triangles <- make_graph(~ 1-2-3-1, 4-5-6-4, 3-4)
  E(triangles)$weight <- c(2, 2, 2, 3, 3, 3, 1)

  igraph_local_seed(42)
  low <- cluster_leiden(triangles, "modularity", resolution = 0.01)
  expect_length(low, 1)
  expect_equal(
    low$quality,
    modularity(triangles, membership(low), resolution = 0.01)
  )

  igraph_local_seed(42)
  high <- cluster_leiden(triangles, "modularity", resolution = 50)
  expect_length(high, vcount(triangles))
})

test_that("community_leiden_simple_impl() takes the objective by name", {
  igraph_local_seed(42)

  karate <- make_graph("Zachary")
  for (objective in c("modularity", "cpm", "er")) {
    res <- community_leiden_simple_impl(
      karate,
      objective = objective,
      resolution = 0.06
    )
    expect_length(res$membership, vcount(karate))
  }
  expect_error(community_leiden_simple_impl(
    karate,
    objective = "unknown",
    resolution = 0.06
  ))
})

test_that("modularity_matrix works", {
  karate <- make_graph("zachary")

  karate_fc <- cluster_fast_greedy(karate)

  karate_m1 <- modularity(karate, membership(karate_fc))
  karate_m2 <- modularity(
    karate,
    membership(karate_fc),
    weights = rep(1, ecount(karate))
  )
  expect_equal(karate_m1, karate_m2)

  karate_modmat1 <- modularity_matrix(karate)
  karate_modmat2 <- modularity_matrix(karate, weights = rep(1, ecount(karate)))

  expect_equal(karate_modmat1, karate_modmat2)
})

test_that("modularity_matrix no longer accepts a membership argument for compatibility", {
  karate <- make_graph("zachary")
  expect_snapshot_igraph_error({
    modularity_matrix(karate, membership = rep(1, vcount(karate)))
  })
})

test_that("cluster_louvain works", {
  igraph_local_seed(20231029)

  karate <- make_graph("Zachary")
  karate_mc <- cluster_louvain(karate)

  expect_in(membership(karate_mc), 1:4)
  expect_equal(
    modularity(karate, karate_mc$membership),
    max(karate_mc$modularity)
  )
  expect_in(length(karate_mc), 3:4)
  expect_in(membership(karate_mc), seq_along(karate_mc))
  expect_s3_class(sizes(karate_mc), "table")
  expect_equal(sum(sizes(karate_mc)), vcount(karate))
  expect_identical(
    sizes(karate_mc),
    table(membership(karate_mc), dnn = "Community sizes")
  )
})

test_that("cluster_optimal works", {
  skip_if_no_glpk()

  karate <- make_graph("Zachary")
  karate_optimal <- cluster_optimal(karate)

  expect_equal(
    membership(karate_optimal),
    c(
      1, 1, 1, 1, 2, 2, 2, 1, 3, 3, 2,
      1, 1, 1, 3, 3, 2, 1, 3, 1, 3, 1,
      3, 4, 4, 4, 3, 4, 4, 3, 3, 4, 3, 3
    )
  )
  expect_equal(
    modularity(karate, karate_optimal$membership),
    karate_optimal$modularity
  )
  expect_length(karate_optimal, 4)
  expect_equal(
    sizes(karate_optimal),
    structure(
      c(11L, 5L, 12L, 6L),
      dim = 4L,
      dimnames = structure(
        list(`Community sizes` = c("1", "2", "3", "4")),
        names = "Community sizes"
      ),
      class = "table"
    )
  )
})

test_that("weighted cluster_optimal works", {
  skip_if_no_glpk()
  igraph_local_seed(42, rng_version = "3.5.0")

  graph_full_ring <- make_full_graph(5) + make_ring(5)
  E(graph_full_ring)$weight <- sample(
    1:2,
    ecount(graph_full_ring),
    replace = TRUE
  )

  graph_full_ring_optimal <- cluster_optimal(graph_full_ring)
  expect_equal(modularity(graph_full_ring_optimal), 0.4032)
})

test_that("cluster_walktrap works", {
  igraph_local_seed(42)

  karate <- make_graph("Zachary")
  karate_walktrap <- cluster_walktrap(karate)

  expect_equal(
    modularity(karate, membership(karate_walktrap)),
    modularity(karate_walktrap)
  )
  expect_equal(
    membership(karate_walktrap),
    c(1, 1, 2, 1, 5, 5, 5, 1, 2, 2, 5, 1, 1, 2, 3, 3, 5, 1, 3, 1, 3, 1, 3, 4, 4, 4, 3, 4, 2, 3, 2, 2, 3, 3)
  )
  expect_length(karate_walktrap, 5)
  expect_equal(
    sizes(karate_walktrap),
    structure(
      c(9L, 7L, 9L, 4L, 5L),
      dim = 5L,
      dimnames = structure(
        list(`Community sizes` = c("1", "2", "3", "4", "5")),
        names = "Community sizes"
      ),
      class = "table"
    )
  )

  karate_dendro <- as.dendrogram(karate_walktrap)
  expect_output(print(karate_dendro), "2 branches.*34 members.*height 33")
  expect_output(print(karate_dendro[[1]]), "2 branches.*20 members.*height 31")
  expect_output(print(karate_dendro[[2]]), "2 branches.*14 members.*height 32")
  m2 <- cut_at(karate_walktrap, no = 3)
  expect_equal(
    modularity(karate, m2),
    karate_walktrap$modularity[length(karate_walktrap$modularity) - 2]
  )
})

test_that("split_join_distance works", {
  random_sjd <- unname(split_join_distance(rep(1:2, each = 17), rep(1, 34)))
  expect_equal(random_sjd, c(0, 17))

  karate <- make_graph("Zachary")
  karate_split1 <- make_clusters(karate, rep(1:2, each = 17))
  karate_split2 <- make_clusters(karate, rep(1, 34))
  com_sjd <- unname(split_join_distance(karate_split1, karate_split2))
  expect_equal(com_sjd, c(0, 17))
})

test_that("split_join_distance() accepts character memberships (#3205)", {
  m <- c(1, 1, 2, 2, 3)
  expect_equal(unname(split_join_distance(letters[m], letters[m])), c(0, 0))
  expect_equal(
    split_join_distance(letters[m], rep("x", 5)),
    split_join_distance(m, rep(1, 5))
  )
  expect_equal(
    sum(split_join_distance(letters[m], c("a", "b", "b", "a", "c"))),
    compare(letters[m], c("a", "b", "b", "a", "c"), measure = "split.join")
  )
})

test_that("groups works", {
  g <- make_ring(10) + make_full_graph(5)
  gr <- groups(components(g))

  expect_equal(
    gr,
    structure(
      list(`1` = 1:10, `2` = 11:15),
      dim = 2L,
      dimnames = list(c("1", "2"))
    )
  )

  V(g)$name <- letters[1:15]
  gr <- groups(components(g))

  expect_equal(
    gr,
    structure(
      list(`1` = letters[1:10], `2` = letters[11:15]),
      dim = 2L,
      dimnames = list(c("1", "2"))
    )
  )
})

test_that("voronoi works", {
  res <- voronoi_cells(make_ring(10), c(1, 6))
  expect_equal(res$membership, c(1, 1, 1, 2, 2, 2, 2, 2, 1, 1))
  expect_equal(res$distances, c(0, 1, 2, 2, 1, 0, 1, 2, 2, 1))
})

test_that("voronoi works with weights", {
  res <- voronoi_cells(make_ring(10), c(1, 6), weights = 1:10)
  expect_equal(res$membership, c(1, 1, 1, 1, 2, 2, 2, 2, 1, 1))
  expect_equal(res$distances, c(0, 1, 3, 6, 5, 0, 6, 13, 19, 10))
})

test_that("voronoi_cells() gives NA membership to unreachable vertices", {
  g <- make_graph(c(1, 2, 3, 4), directed = FALSE)
  res <- voronoi_cells(g, 1)
  expect_equal(res$membership, c(1, 1, NA, NA))
  expect_equal(res$distances, c(0, 1, Inf, Inf))
})

test_that("voronoi_cells() rejects arguments in `...` (#3206)", {
  g <- make_ring(6)
  expect_error(
    voronoi_cells(g, c(1, 4), foo = 1),
    class = "rlib_error_dots_nonempty"
  )
  expect_error(
    voronoi_cells(g, c(1, 4), 1:6),
    class = "rlib_error_dots_nonempty"
  )
})

test_that("contract works", {
  igraph_local_seed(42, rng_version = "3.5.0")

  g <- make_ring(10)
  g$name <- "Ring"
  V(g)$name <- letters[1:vcount(g)]
  E(g)$weight <- sample(ecount(g))

  g2 <- contract(g, rep(1:5, each = 2), vertex_attr_combine = toString)

  expect_equal(g2$name, g$name)
  expect_equal(V(g2)$name, c("a, b", "c, d", "e, f", "g, h", "i, j"))
  # A loop counts twice on the diagonal
  expect_equal(
    as_unnamed_dense_matrix(g2[]),
    cbind(
      c(20, 9, 0, 0, 7),
      c(9, 6, 6, 0, 0),
      c(0, 6, 8, 8, 0),
      c(0, 0, 8, 10, 1),
      c(7, 0, 0, 1, 4)
    )
  )
})

test_that("modularity() handles NA weights correctly", {
  igraph_local_seed(42)
  # Create a simple graph for testing
  g <- make_graph("Zachary")

  # Get a community structure for testing
  comm <- cluster_fast_greedy(g)
  membership_vec <- membership(comm)

  # Test that modularity works with regular weights
  gw <- g
  E(gw)$weight <- runif(ecount(gw))
  mod_with_weights <- modularity(gw, membership_vec)
  expect_true(is.numeric(mod_with_weights))
  expect_length(mod_with_weights, 1)

  mod_with_implicit_weights <- modularity(gw, membership_vec, weights = NULL)
  expect_equal(mod_with_implicit_weights, mod_with_weights)

  mod_with_explicit_weights <- modularity(
    g,
    membership_vec,
    weights = E(gw)$weight
  )
  expect_equal(mod_with_explicit_weights, mod_with_weights)

  # Test that modularity works when all weights are NA
  mod_with_all_na <- modularity(g, membership_vec, weights = rep(NA, ecount(g)))
  mod_without_weights <- modularity(g, membership_vec)
  expect_equal(mod_with_all_na, mod_without_weights)

  # Test that modularity works when some weights are NA and some are not
  mixed_weights <- E(g)$weight
  mixed_weights[1:5] <- NA
  mod_with_mixed_na <- modularity(g, membership_vec, weights = mixed_weights)
  expect_true(is.numeric(mod_with_mixed_na))
  expect_length(mod_with_mixed_na, 1)

  # Test edge case: empty weights vector treated as NA
  mod_with_empty <- modularity(gw, membership_vec, weights = numeric(0))
  expect_equal(mod_with_empty, mod_without_weights)
})

test_that("cluster_edge_betweenness() treats weights as strengths", {
  karate <- make_graph("Zachary")
  w <- rep(1:3, length.out = ecount(karate))

  res <- cluster_edge_betweenness(karate, weights = w)
  # The first edge removed has the highest betweenness-to-weight ratio,
  # and its betweenness is reported undivided.
  eb <- edge_betweenness(karate)
  expect_equal(res$removed.edges[[1]], which.max(eb / w))
  expect_equal(res$edge.betweenness[[1]], eb[[which.max(eb / w)]])
  # Modularity is weighted.
  expect_equal(
    max(res$modularity),
    modularity(karate, res$membership, weights = w)
  )

  # The weight attribute is used by default, and NA ignores it.
  E(karate)$weight <- w
  expect_identical(cluster_edge_betweenness(karate), res)
  expect_identical(
    membership(cluster_edge_betweenness(karate, weights = NA)),
    membership(cluster_edge_betweenness(make_graph("Zachary")))
  )
})

test_that("cluster_edge_betweenness() uses lengths for shortest paths", {
  karate <- make_graph("Zachary")
  l <- rep(1:3, length.out = ecount(karate))

  res <- cluster_edge_betweenness(karate, lengths = l)
  eb <- edge_betweenness(karate, weights = l)
  expect_equal(res$removed.edges[[1]], which.max(eb))
  expect_equal(res$edge.betweenness[[1]], max(eb))
  # Without weights, modularity is unweighted.
  expect_equal(max(res$modularity), modularity(karate, res$membership))

  # lengths does not pick up an edge attribute.
  g <- karate
  E(g)$length <- l
  expect_identical(
    cluster_edge_betweenness(g),
    cluster_edge_betweenness(karate)
  )
})

# ---- ellipsis migration: argument coverage ----------------------------

test_that("cluster_edge_betweenness() covers migrated tail args and positional recovery", {
  rlang::local_options(lifecycle_verbosity = "warning")
  karate <- make_graph("Zachary")

  res <- cluster_edge_betweenness(
    karate,
    weights = rep(1, ecount(karate)),
    directed = FALSE
  )
  # Unit weights reproduce the unweighted clustering.
  expect_identical(
    membership(res),
    membership(cluster_edge_betweenness(karate))
  )
  expect_length(res, 5)

  # All optional result components can be switched off.
  bare <- cluster_edge_betweenness(
    karate,
    edge_betweenness = FALSE,
    merges = FALSE,
    bridges = FALSE,
    modularity = FALSE,
    membership = FALSE
  )
  expect_null(bare$edge.betweenness)
  expect_length(bare$merges, 0)
  expect_length(bare$bridges, 0)
  expect_null(bare$modularity)
  expect_length(bare$membership, 0)
  expect_length(bare$removed.edges, ecount(karate))

  w <- rep(1:2, length.out = ecount(karate))
  lifecycle::expect_deprecated(
    res_legacy <- cluster_edge_betweenness(karate, w)
  )
  res_named <- cluster_edge_betweenness(karate, weights = w)
  expect_identical(res_legacy, res_named)
})

test_that("cluster_fast_greedy() covers migrated tail args and positional recovery", {
  rlang::local_options(lifecycle_verbosity = "warning")
  karate <- make_graph("Zachary")

  res <- cluster_fast_greedy(
    karate,
    merges = FALSE,
    modularity = FALSE,
    membership = TRUE,
    weights = rep(1, ecount(karate))
  )
  # Unit weights reproduce the unweighted membership, without dendrogram parts.
  expect_identical(membership(res), membership(cluster_fast_greedy(karate)))
  expect_length(res$merges, 0)
  expect_null(res$modularity)

  lifecycle::expect_deprecated(
    res_legacy <- cluster_fast_greedy(karate, FALSE)
  )
  expect_identical(res_legacy, cluster_fast_greedy(karate, merges = FALSE))
})

test_that("cluster_infomap() covers migrated tail args and positional recovery", {
  rlang::local_options(lifecycle_verbosity = "warning")
  igraph_local_seed(42)
  karate <- make_graph("Zachary")

  res <- cluster_infomap(
    karate,
    weights = rep(1, ecount(karate)),
    vertex_weights = rep(1, vcount(karate)),
    n_trials = 3,
    modularity = FALSE
  )
  # The stochastic result is still a valid partition of all vertices.
  expect_s3_class(res, "communities")
  expect_length(membership(res), vcount(karate))
  expect_in(membership(res), seq_len(max(membership(res))))
  expect_null(res$modularity)

  ew <- rep(1, ecount(karate))
  set.seed(1)
  lifecycle::expect_deprecated(
    res_legacy <- cluster_infomap(karate, ew)
  )
  set.seed(1)
  expect_identical(res_legacy, cluster_infomap(karate, weights = ew))

  # The legacy `e.weights` and `v.weights` names are recovered.
  set.seed(1)
  lifecycle::expect_deprecated(
    res_enamed <- cluster_infomap(karate, e.weights = ew)
  )
  expect_identical(res_enamed, res_legacy)
  set.seed(1)
  lifecycle::expect_deprecated(
    res_vnamed <- cluster_infomap(karate, v.weights = rep(1, vcount(karate)))
  )
  set.seed(1)
  expect_identical(
    res_vnamed,
    cluster_infomap(karate, vertex_weights = rep(1, vcount(karate)))
  )
})

test_that("cluster_louvain() covers migrated tail args and positional recovery", {
  rlang::local_options(lifecycle_verbosity = "warning")
  igraph_local_seed(42)
  karate <- make_graph("Zachary")

  res <- cluster_louvain(
    karate,
    weights = rep(1, ecount(karate)),
    resolution = 0.01
  )
  # A tiny resolution merges everything into a single community.
  expect_equal(max(membership(res)), 1)
  expect_length(membership(res), vcount(karate))

  w <- rep(1:2, length.out = ecount(karate))
  set.seed(1)
  lifecycle::expect_deprecated(
    res_legacy <- cluster_louvain(karate, w)
  )
  set.seed(1)
  expect_identical(res_legacy, cluster_louvain(karate, weights = w))
})

test_that("cluster_optimal() covers migrated tail args and positional recovery", {
  skip_if_no_glpk()
  rlang::local_options(lifecycle_verbosity = "warning")
  karate <- make_graph("Zachary")

  # Uniformly scaled weights leave partition and modularity unchanged.
  res <- cluster_optimal(karate, weights = rep(2, ecount(karate)))
  ref <- cluster_optimal(karate)
  expect_identical(membership(res), membership(ref))
  expect_identical(res$modularity, ref$modularity)

  w <- rep(1:2, length.out = ecount(karate))
  lifecycle::expect_deprecated(
    res_legacy <- cluster_optimal(karate, w)
  )
  expect_identical(res_legacy, cluster_optimal(karate, weights = w))
})

test_that("cluster_spinglass() covers migrated tail args and positional recovery", {
  rlang::local_options(lifecycle_verbosity = "warning")
  igraph_local_seed(42)
  karate <- make_graph("Zachary")

  res <- cluster_spinglass(
    karate,
    weights = rep(1, ecount(karate)),
    spins = 10,
    parupdate = TRUE,
    start_temp = 0.8,
    stop_temp = 0.05,
    cool_fact = 0.95,
    update_rule = "random",
    gamma = 1.2,
    algorithm = "orig"
  )
  # The stochastic result is still a valid partition of all vertices.
  expect_s3_class(res, "communities")
  expect_length(membership(res), vcount(karate))
  expect_in(membership(res), seq_len(max(membership(res))))

  # The negative-weight implementation accepts its own gamma.
  res_neg <- cluster_spinglass(
    karate,
    spins = 5,
    algorithm = "neg",
    gamma_minus = 0.5
  )
  expect_s3_class(res_neg, "communities")
  expect_length(membership(res_neg), vcount(karate))

  # Restricting to a single vertex returns that vertex's community.
  res_vertex <- cluster_spinglass(
    karate,
    vertex = 1,
    spins = 10,
    update_rule = "config",
    gamma = 1
  )
  expect_true(1 %in% res_vertex$community)
  expect_gte(res_vertex$cohesion, 0)

  w <- rep(1, ecount(karate))
  set.seed(1)
  lifecycle::expect_deprecated(
    res_legacy <- cluster_spinglass(karate, w)
  )
  set.seed(1)
  expect_identical(res_legacy, cluster_spinglass(karate, weights = w))
})

test_that("cluster_spinglass() returns the optimized value as `quality`", {
  igraph_local_seed(42)
  karate <- make_graph("Zachary")

  res <- cluster_spinglass(karate, gamma = 2)
  expect_equal(
    res$quality,
    modularity(karate, membership(res), resolution = 2)
  )
  expect_identical(modularity(res), res$quality)
})

test_that("cluster_spinglass() ignores edge directions with the original implementation", {
  igraph_local_seed(42)
  directed <- as_directed(make_graph("Zachary"), mode = "acyclic")
  # A mutual pair, which the undirected graph has as two parallel edges.
  directed <- add_edges(directed, c(2, 1))
  E(directed)$weight <- seq_len(ecount(directed))
  undirected <- graph_from_edgelist(as_edgelist(directed), directed = FALSE)
  E(undirected)$weight <- E(directed)$weight

  set.seed(1)
  res_directed <- cluster_spinglass(directed)
  set.seed(1)
  res_undirected <- cluster_spinglass(undirected)
  expect_identical(res_directed, res_undirected)

  expect_identical(
    cluster_spinglass(directed, vertex = 1),
    cluster_spinglass(undirected, vertex = 1)
  )
  expect_identical(
    cluster_spinglass(directed, vertex = V(directed)[1]),
    cluster_spinglass(undirected, vertex = 1)
  )
})

test_that("cluster_spinglass() sums the weights of a mutual pair with `vertex`", {
  # Two triangles joined by the edge 3-4; 1 -> 2 and 2 -> 1 have weights 1 and 2.
  g <- make_graph(
    c(1, 2, 2, 1, 2, 3, 3, 1, 4, 5, 5, 6, 6, 4, 3, 4),
    directed = TRUE
  )
  E(g)$weight <- c(1, 2, 1, 1, 1, 1, 1, 1)

  res <- cluster_spinglass(g, vertex = 1)
  expect_identical(sort(res$community), c(1, 2, 3))
  expect_identical(res$inner.links, 5)
  expect_identical(res$outer.links, 1)
})

test_that("cluster_spinglass() requires a single `vertex`", {
  expect_error(
    cluster_spinglass(make_graph("Zachary"), vertex = 1:2),
    "exactly one vertex"
  )
})

test_that("cluster_spinglass() takes directed graphs into account with the neg implementation", {
  igraph_local_seed(42)
  directed <- as_directed(make_graph("Zachary"), mode = "acyclic")

  res <- cluster_spinglass(directed, algorithm = "neg")
  expect_s3_class(res, "communities")
  expect_length(membership(res), vcount(directed))
})

test_that("cluster_spinglass() rejects self-loops", {
  g <- make_graph(c(1, 2, 2, 3, 3, 1, 1, 1), directed = FALSE)

  expect_error(cluster_spinglass(g), "self-loops")
  expect_error(cluster_spinglass(g, vertex = 1), "self-loops")
})

test_that("cluster_spinglass() accepts disconnected graphs", {
  igraph_local_seed(42)
  g <- make_full_graph(4) %du% make_full_graph(4)

  res <- cluster_spinglass(g)
  expect_length(membership(res), vcount(g))
  expect_identical(
    sort(cluster_spinglass(g, vertex = 5)$community),
    c(5, 6, 7, 8)
  )
})

test_that("cluster_spinglass() treats the `random` update rule as `simple`", {
  igraph_local_seed(42)
  karate <- make_graph("Zachary")

  set.seed(1)
  res_random <- cluster_spinglass(karate, update_rule = "random")
  set.seed(1)
  res_simple <- cluster_spinglass(karate, update_rule = "simple")
  expect_identical(res_random, res_simple)

  expect_error(
    cluster_spinglass(karate, update_rule = "random", algorithm = "neg"),
    "configuration model"
  )
  expect_error(
    cluster_spinglass(karate, vertex = 1, update_rule = "random"),
    "configuration model"
  )
})

test_that("cluster_spinglass() returns a community that contains `vertex`", {
  karate <- make_graph("Zachary")
  V(karate)$name <- paste0("v", seq_len(vcount(karate)))

  for (v in c(1, 17, 34)) {
    res <- cluster_spinglass(karate, vertex = v)
    expect_named(
      res,
      c("community", "cohesion", "adhesion", "inner.links", "outer.links"),
      ignore.order = TRUE
    )
    expect_true(v %in% res$community)
  }
  expect_identical(
    cluster_spinglass(karate, vertex = "v17"),
    cluster_spinglass(karate, vertex = 17)
  )
})

test_that("cluster_walktrap() covers migrated tail args and positional recovery", {
  rlang::local_options(lifecycle_verbosity = "warning")
  karate <- make_graph("Zachary")

  res <- cluster_walktrap(
    karate,
    weights = rep(1, ecount(karate)),
    steps = 6
  )
  # Longer walks merge the karate club into three communities.
  expect_length(res, 3)
  expect_length(membership(res), vcount(karate))

  # All optional result components can be switched off.
  bare <- cluster_walktrap(
    karate,
    merges = FALSE,
    modularity = FALSE,
    membership = FALSE
  )
  expect_null(bare$merges)
  expect_null(bare$modularity)
  expect_null(bare$membership)

  w <- rep(1:2, length.out = ecount(karate))
  lifecycle::expect_deprecated(
    res_legacy <- cluster_walktrap(karate, w)
  )
  expect_identical(res_legacy, cluster_walktrap(karate, weights = w))
})

test_that("make_clusters() covers migrated tail args and positional recovery", {
  rlang::local_options(lifecycle_verbosity = "warning")
  karate <- make_graph("Zachary")
  memb <- rep(1:2, each = 17)
  mrg <- matrix(c(1, 2), ncol = 2)

  res <- make_clusters(
    karate,
    membership = memb,
    algorithm = "custom",
    merges = mrg,
    modularity = FALSE
  )
  expect_s3_class(res, "communities")
  expect_equal(membership(res), memb, ignore_attr = "class")
  expect_identical(algorithm(res), "custom")
  expect_identical(res$merges, mrg)
  expect_null(res$modularity)

  lifecycle::expect_deprecated(
    res_legacy <- make_clusters(karate, memb, "custom")
  )
  expect_identical(
    res_legacy,
    make_clusters(karate, memb, algorithm = "custom")
  )
})

test_that("modularity_matrix() covers migrated tail args and positional recovery", {
  rlang::local_options(lifecycle_verbosity = "warning")
  karate <- make_graph("Zachary")

  base <- modularity_matrix(karate)
  res <- modularity_matrix(
    karate,
    weights = rep(1, ecount(karate)),
    resolution = 2,
    directed = FALSE
  )
  # B(res) = A - res * K, so doubling the resolution gives 2 * B(1) - A.
  A <- as_adjacency_matrix(karate, sparse = FALSE)
  expect_equal(res, 2 * base - A)

  # The head argument `membership` is hard-deprecated,
  # so the legacy positional call first warns about recovering `weights`
  # and then fails on the supplied membership.
  expect_snapshot_igraph_error({
    modularity_matrix(karate, rep(1, vcount(karate)), rep(1, ecount(karate)))
  })
})

test_that("cluster_leiden(n_iterations = ) is deprecated but still works", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_graph("Zachary")
  igraph_local_seed(42)
  lifecycle::expect_deprecated(
    res <- cluster_leiden(g, "modularity", n_iterations = 3)
  )
  igraph_local_seed(42)
  expect_equal(
    membership(res),
    membership(cluster_leiden(g, "modularity", n_iter = 3))
  )
})

test_that("snake_case renames in the community functions recover the legacy dotted names", {
  g <- make_graph("Zachary")
  cases <- list(
    list(cluster_spinglass, list(g), "start.temp", "start_temp", 2),
    list(cluster_spinglass, list(g), "stop.temp", "stop_temp", 0.05),
    list(cluster_spinglass, list(g), "cool.fact", "cool_fact", 0.9),
    list(cluster_spinglass, list(g), "update.rule", "update_rule", "simple"),
    list(
      cluster_spinglass,
      list(g, algorithm = "neg"),
      "gamma.minus",
      "gamma_minus",
      0.5
    ),
    list(
      cluster_fluid_communities,
      list(g),
      "no.of.communities",
      "n_communities",
      2
    ),
    list(
      cluster_edge_betweenness,
      list(g),
      "edge.betweenness",
      "edge_betweenness",
      FALSE
    ),
    list(cluster_infomap, list(g), "nb.trials", "n_trials", 2)
  )
  for (case in cases) {
    expect_legacy_arg(case[[1]], case[[2]], case[[3]], case[[4]], case[[5]])
  }
})

test_that("cluster_spinglass(implementation = ) and compare(method = ) are renamed", {
  g <- make_graph("Zachary")
  expect_legacy_arg(
    cluster_spinglass,
    list(g),
    "implementation",
    "algorithm",
    "neg"
  )
  c1 <- cluster_louvain(g)
  c2 <- cluster_walktrap(g)
  expect_legacy_arg(compare, list(c1, c2), "method", "measure", "rand")
  expect_equal(compare(c1, c2, "nmi"), compare(c1, c2, measure = "nmi"))
})

test_that("cluster_infomap() code length on the karate graph", {
  # Pins the vendored Infomap implementation: Infomap 2.8.0 since
  # upstream igraph@d28b4d39f, which gives a shorter code length.
  igraph_local_seed(42)
  karate <- make_graph("Zachary")
  res <- cluster_infomap(karate, n_trials = 1)
  expect_equal(code_len(res), 4.382363, tolerance = 1e-6)
})

test_that("community functions ignore the `weight` attribute with `weights = NA`", {
  # The weights strongly favor groups that cut across the two cliques.
  unweighted <- make_full_graph(4) %du% make_full_graph(4)
  unweighted <- add_edges(unweighted, c(1, 5, 2, 6))
  weighted <- unweighted
  E(weighted)$weight <- 1
  E(weighted)[c(1, 5) %--% c(1, 5)]$weight <- 100
  E(weighted)[c(2, 6) %--% c(2, 6)]$weight <- 100

  expect_ignores_weight <- function(fun) {
    set.seed(42)
    expected <- fun(unweighted)
    set.seed(42)
    ignored <- fun(weighted, weights = NA)
    set.seed(42)
    used <- fun(weighted)
    expect_equal(ignored, expected)
    expect_false(isTRUE(all.equal(used, expected)))
  }
  modularity_of <- function(cluster) {
    function(...) modularity(cluster(...))
  }

  expect_ignores_weight(modularity_of(cluster_louvain))
  expect_ignores_weight(modularity_of(cluster_leading_eigen))
  expect_ignores_weight(modularity_matrix)

  skip_if_no_glpk()
  expect_ignores_weight(modularity_of(cluster_optimal))
})

test_that("membership() of a result without membership picks the best level", {
  karate <- make_graph("Zachary")

  wt <- cluster_walktrap(karate)
  wt_nomemb <- cluster_walktrap(karate, membership = FALSE)
  expect_null(wt_nomemb$membership)
  expect_equal(membership(wt_nomemb), membership(wt))

  fg <- cluster_fast_greedy(karate)
  fg_nomemb <- cluster_fast_greedy(karate, membership = FALSE)
  expect_null(fg_nomemb$membership)
  expect_equal(membership(fg_nomemb), membership(fg))

  eb <- cluster_edge_betweenness(karate)
  eb_nomemb <- cluster_edge_betweenness(karate, membership = FALSE)
  expect_null(eb_nomemb$membership)
  # Same partition; the C core numbers the communities differently.
  canonical <- function(x) match(x, unique(x))
  expect_equal(
    canonical(membership(eb_nomemb)),
    canonical(membership(eb))
  )
})

test_that("cluster_edge_betweenness() leaves skipped components NULL", {
  karate <- make_graph("Zachary")
  eb <- cluster_edge_betweenness(
    karate,
    merges = FALSE,
    bridges = FALSE,
    membership = FALSE
  )
  expect_null(eb$merges)
  expect_null(eb$bridges)
  expect_null(eb$membership)
})

test_that("cluster_fast_greedy() finds a single community in a triangle", {
  triangle <- make_ring(3)

  fg <- cluster_fast_greedy(triangle)
  expect_equal(as.vector(membership(fg)), c(1, 1, 1))
  expect_equal(modularity(fg), 0)

  fg_nomemb <- cluster_fast_greedy(triangle, membership = FALSE)
  expect_equal(membership(fg_nomemb), membership(fg))
})

test_that("cluster_fast_greedy() with all-zero weights has NaN modularity", {
  g <- make_ring(5)

  fg <- cluster_fast_greedy(g, weights = rep(0, ecount(g)))
  expect_true(all(is.nan(fg$modularity)))
  expect_equal(as.vector(membership(fg)), 1:5)

  fg_nomemb <- cluster_fast_greedy(
    g,
    weights = rep(0, ecount(g)),
    membership = FALSE
  )
  expect_equal(membership(fg_nomemb), membership(fg))
})

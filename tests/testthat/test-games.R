test_that("sample_degseq() works -- 'configuration' generator", {
  igraph_local_seed(42)
  degrees <- rep(2, 100)
  undirected_graph <- sample_degseq(degrees, algorithm = "configuration")
  expect_equal(degree(undirected_graph), degrees)

  directed_graph <- sample_degseq(1:10, 10:1)
  expect_equal(degree(directed_graph, mode = "out"), 1:10)
  expect_equal(degree(directed_graph, mode = "in"), 10:1)
})

test_that("sample_degseq() works -- sample_gnp()", {
  igraph_local_seed(42)
  erdos_renyi <- sample_gnp(1000, 1 / 1000)
  new_graph <- sample_degseq(degree(erdos_renyi), algorithm = "configuration")
  expect_equal(degree(new_graph), degree(erdos_renyi))

  directed_erdos_renyi <- sample_gnp(1000, 2 / 1000, directed = TRUE)
  new_directed_graph <- sample_degseq(
    degree(directed_erdos_renyi, mode = "out"),
    degree(directed_erdos_renyi, mode = "in"),
    algorithm = "configuration"
  )
  expect_equal(
    degree(new_directed_graph, mode = "out"),
    degree(directed_erdos_renyi, mode = "out")
  )
  expect_equal(
    degree(new_directed_graph, mode = "in"),
    degree(directed_erdos_renyi, mode = "in")
  )
})

test_that("sample_degseq() works -- 'configuration' generator, connected", {
  igraph_local_seed(42)
  original_graph <- largest_component(sample_gnp(1000, 2 / 1000))

  simple_graph <- sample_degseq(
    degree(original_graph),
    algorithm = "configuration"
  )
  expect_equal(degree(simple_graph), degree(original_graph))

  vl_graph <- sample_degseq(degree(simple_graph), algorithm = "vl")
  expect_equal(degree(vl_graph), degree(original_graph))
  expect_true(is_connected(vl_graph))
  expect_true(is_simple(vl_graph))
})

test_that("sample_degseq() works -- vl generator", {
  igraph_local_seed(42)
  degrees <- rep(2, 100)
  vl_graph <- sample_degseq(degrees, algorithm = "vl")
  expect_equal(degree(vl_graph), degrees)
  expect_true(is_simple(vl_graph))
})

test_that("sample_degseq() works -- exponential degree ok", {
  igraph_local_seed(1)
  exponential_degrees <- sample(
    1:100,
    100,
    replace = TRUE,
    prob = exp(-0.5 * (1:100))
  )
  exp_vl_graph <- sample_degseq(exponential_degrees, algorithm = "vl")
  expect_equal(degree(exp_vl_graph), exponential_degrees)
})

test_that("sample_degseq() works -- exponential degree error", {
  igraph_local_seed(11)
  exponential_degrees <- sample(
    1:100,
    100,
    replace = TRUE,
    prob = exp(-0.5 * (1:100))
  )
  expect_snapshot_igraph_error({
    sample_degseq(exponential_degrees, algorithm = "vl")
  })
})

test_that("sample_degseq() works -- Power-law degree ok", {
  igraph_local_seed(3)
  powerlaw_degrees <- sample(1:100, 100, replace = TRUE, prob = (1:100)^-2)
  powerlaw_vl_graph <- sample_degseq(powerlaw_degrees, algorithm = "vl")
  expect_equal(degree(powerlaw_vl_graph), powerlaw_degrees)
})

test_that("sample_degseq() works -- Power-law degree error", {
  igraph_local_seed(7)
  powerlaw_degrees <- sample(1:100, 100, replace = TRUE, prob = (1:100)^-2)

  expect_snapshot_igraph_error({
    sample_degseq(powerlaw_degrees, algorithm = "vl")
  })
})

test_that("sample_degseq() works -- fast.heur.simple", {
  igraph_local_seed(42)
  g <- sample_gnp(1000, 1 / 1000)

  simple_nm_graph <- sample_degseq(
    degree(g, mode = "out"),
    degree(g, mode = "in"),
    algorithm = "fast.heur.simple"
  )
  expect_equal(degree(simple_nm_graph, mode = "out"), degree(g, mode = "out"))
  expect_equal(degree(simple_nm_graph, mode = "in"), degree(g, mode = "in"))
})

test_that("sample_degseq() works -- configuration.simple", {
  igraph_local_seed(42)
  g <- sample_gnp(1000, 1 / 1000)
  simple_nmu_graph <- sample_degseq(
    degree(g, mode = "out"),
    degree(g, mode = "in"),
    algorithm = "configuration.simple"
  )
  expect_equal(degree(simple_nmu_graph, mode = "out"), degree(g, mode = "out"))
  expect_equal(degree(simple_nmu_graph, mode = "in"), degree(g, mode = "in"))
})

test_that("sample_degseq() works -- edge.switching.simple directed", {
  igraph_local_seed(42)
  g <- sample_gnp(1000, 1 / 1000, directed = TRUE)
  simple_switch_graph <- sample_degseq(
    degree(g, mode = "out"),
    degree(g, mode = "in"),
    algorithm = "edge.switching.simple"
  )
  expect_equal(
    degree(simple_switch_graph, mode = "out"),
    degree(g, mode = "out")
  )
  expect_equal(degree(simple_switch_graph, mode = "in"), degree(g, mode = "in"))
})

test_that("sample_degseq() works -- edge.switching.simple undirected", {
  igraph_local_seed(42)
  g <- sample_gnp(1000, 1 / 1000, directed = FALSE)
  simple_switch_graph <- sample_degseq(
    degree(g, mode = "all"),
    algorithm = "edge.switching.simple"
  )
  expect_equal(
    degree(simple_switch_graph, mode = "all"),
    degree(g, mode = "all")
  )
})

test_that("sample_degseq supports the sample_(...) syntax", {
  igraph_local_seed(42)
  degs <- rep(4, 20)
  g1 <- sample_(degseq(degs))
  g2 <- sample_(degseq(degs))

  expect_equal(degree(g1), degs)
  expect_equal(degree(g2), degs)

  expect_not_identical_graphs(g1, g2)
})

test_that("sample_degseq works() -- old method names", {
  withr::local_options("lifecycle_verbosity" = "warning")

  expect_error(
    sample_degseq(c(1, 1, 2, 2, 2), algorithm = "simple"),
    "must be"
  )

  expect_error(
    sample_degseq(c(1, 1, 2, 2, 2), algorithm = "simple.no.multiple"),
    "must be"
  )

  expect_error(
    sample_degseq(c(1, 1, 2, 2, 2), algorithm = "simple.no.multiple.uniform"),
    "must be"
  )
})

test_that("chung_lu() and sample_chung_lu() reject unknown arguments (#2790)", {
  expect_error(
    sample_chung_lu(c(2, 2, 2), foo = 1),
    class = "rlib_error_dots_nonempty"
  )
  expect_error(
    chung_lu(c(2, 2, 2), foo = 1),
    class = "rlib_error_dots_nonempty"
  )
})

test_that("sample_chung_lu works", {
  igraph_local_seed(42)
  chung_lu_small <- sample_chung_lu(c(3, 3, 2, 2, 1, 1))
  expect_false(any_multiple(chung_lu_small))

  chung_lu_no_loop_1 <- sample_chung_lu(
    c(3, 3, 2, 2, 1, 1),
    loops = FALSE,
    variant = "original"
  )
  expect_true(is_simple(chung_lu_no_loop_1))

  chung_lu_no_loop_2 <- sample_chung_lu(
    c(3, 3, 2, 2, 1, 1),
    loops = FALSE,
    variant = "maxent"
  )
  expect_true(is_simple(chung_lu_no_loop_2))

  chung_lu_no_loop_3 <- sample_chung_lu(
    c(3, 3, 2, 2, 1, 1),
    loops = FALSE,
    variant = "nr"
  )
  expect_true(is_simple(chung_lu_no_loop_3))
})

test_that("sample_forestfire() works -- sparse", {
  igraph_local_seed(20231029)
  N <- 5000
  xv <- log(2:N)

  forest_fire <- sample_forestfire(N, fw_prob = 0.35, bw_factor = 0.2 / 0.35)
  yv1 <- log(cumsum(degree(forest_fire, mode = "out"))[-1])

  expect_equal(coef(lm(yv1 ~ xv))[[2]], 1.04, tolerance = 0.05)
})

test_that("sample_forestfire() works -- densifying", {
  igraph_local_seed(20231029)

  N <- 5000
  xv <- log(2:N)

  forest_fire <- sample_forestfire(N, fw_prob = 0.37, bw_factor = 0.32 / 0.37)
  yv2 <- log(cumsum(degree(forest_fire, mode = "out"))[-1])

  expect_equal(coef(lm(yv2 ~ xv))[[2]], 1.21, tolerance = 0.05)
})

test_that("sample_forestfire() works -- dense", {
  igraph_local_seed(20231029)

  N <- 5000
  xv <- log(2:N)

  forest_fire <- sample_forestfire(N, fw_prob = 0.38, bw_factor = 0.38 / 0.37)
  yv3 <- log(cumsum(degree(forest_fire, mode = "out"))[-1])

  expect_equal(coef(lm(yv3 ~ xv))[[2]], 1.9, tolerance = 0.05)
})

test_that("Generating stochastic block models works", {
  igraph_local_seed(42)
  pm <- matrix(1, nrow = 2, ncol = 2)
  bs <- c(4, 6)
  sbm_small <- sample_sbm(
    10,
    pref_matrix = pm,
    block_sizes = bs,
    directed = FALSE,
    loops = FALSE
  )
  expect_isomorphic(
    sbm_small,
    make_full_graph(10, directed = FALSE, loops = FALSE)
  )

  sbm_small_loops <- sample_sbm(
    10,
    pref_matrix = pm,
    block_sizes = bs,
    directed = FALSE,
    loops = TRUE
  )
  full_graph_loops <- make_full_graph(10, directed = FALSE, loops = TRUE)
  expect_equal(
    sbm_small_loops[sparse = FALSE],
    full_graph_loops[sparse = FALSE]
  )

  sbm_small_directed <- sample_sbm(
    10,
    pref_matrix = pm,
    block_sizes = bs,
    directed = TRUE,
    loops = FALSE
  )
  full_graph_directed <- make_full_graph(10, directed = TRUE, loops = FALSE)
  expect_equal(
    sbm_small_directed[sparse = FALSE],
    full_graph_directed[sparse = FALSE]
  )

  sbm_small_all <- sample_sbm(
    10,
    pref_matrix = pm,
    block_sizes = bs,
    directed = TRUE,
    loops = TRUE
  )
  full_graph_all <- make_full_graph(10, directed = TRUE, loops = TRUE)
  expect_equal(sbm_small_all[sparse = FALSE], full_graph_all[sparse = FALSE])
})

test_that("sample_sbm() takes the number of vertices from the block sizes", {
  pm <- matrix(1, nrow = 2, ncol = 2)
  bs <- c(4, 6)
  g <- sample_sbm(pref_matrix = pm, block_sizes = bs)
  expect_vcount(g, 10)
  expect_identical_graphs(g, sample_sbm(10, pref_matrix = pm, block_sizes = bs))
  expect_identical_graphs(
    sample_(sbm(pref_matrix = pm, block_sizes = bs)),
    g
  )
})

test_that("sample_sbm() rejects a number of vertices that differs from the block sizes", {
  pm <- matrix(1, nrow = 2, ncol = 2)
  expect_snapshot(error = TRUE, {
    sample_sbm(9, pref_matrix = pm, block_sizes = c(4, 6))
  })
})

test_that("sample_smallworld works", {
  igraph_local_seed(42)
  for (i in 1:50) {
    p <- runif(1)
    d <- sample(1:3, 1)
    nei <- sample(2:5, 1)
    g <- sample_smallworld(d, 10, nei, p, loops = FALSE)
    expect_false(any(which_loop(g)))
  }
})

test_that("sample_pa() works", {
  igraph_local_seed(20240209)

  g_pa <- sample_pa(100, m = 2, directed = TRUE)
  expect_ecount(g_pa, 197)
  expect_vcount(g_pa, 100)
  expect_true(is_simple(g_pa))

  g_pa2 <- sample_pa(
    100,
    m = 2,
    algorithm = "psumtree-multiple",
    directed = TRUE
  )
  expect_ecount(g_pa2, 198)
  expect_vcount(g_pa2, 100)
  expect_false(is_simple(g_pa2))

  g_pa3 <- sample_pa(100, m = 2, algorithm = "bag", directed = TRUE)
  expect_ecount(g_pa3, 198)
  expect_vcount(g_pa3, 100)
  expect_false(is_simple(g_pa3))

  g_pa4 <- sample_pa(3, out_seq = 0:2, directed = FALSE)
  expect_equal(degree(g_pa4), rep(2, 3))

  g_pa5 <- sample_pa(3, out_dist = rep(2, 1000), directed = FALSE)
  expect_equal(degree(g_pa5), rep(2, 3))
})

test_that("sample_pa can start from a graph", {
  igraph_local_seed(20231029)

  g_pa1 <- sample_pa(
    10,
    m = 1,
    algorithm = "bag",
    start_graph = make_empty_graph(5, directed = TRUE),
    directed = TRUE
  )
  expect_ecount(g_pa1, 5)
  expect_vcount(g_pa1, 10)

  is_degree_zero <- (degree(g_pa1, mode = "all") == 0)
  expect_true(sum(is_degree_zero) %in% 0:4)
  #  2    3    4    5    6    7    8   10
  # 25  302 1820 2563 3350 1093  816   31
  is_degree_one <- (degree(g_pa1, mode = "all") == 1)
  expect_true(sum(is_degree_one) %in% c(2:8, 10L))
  #   0    1    2    3    4
  # 879 2271 5289 1532   29
  is_degree_two_or_three <- (degree(g_pa1, mode = "all") %in% 2:3)
  expect_true(sum(is_degree_two_or_three) %in% 0:4)

  g_pa2 <- sample_pa(
    10,
    m = 1,
    algorithm = "bag",
    start_graph = make_star(10, mode = "in"),
    directed = TRUE
  )
  expect_isomorphic(g_pa2, make_star(10, mode = "in"))

  g_pa3 <- sample_pa(
    10,
    m = 3,
    algorithm = "psumtree-multiple",
    start_graph = make_empty_graph(5, directed = TRUE),
    directed = TRUE
  )
  expect_equal(degree(g_pa3, mode = "out"), c(0, 0, 0, 0, 0, 3, 3, 3, 3, 3))

  g_pa4 <- sample_pa(
    10,
    m = 3,
    algorithm = "psumtree-multiple",
    start_graph = make_star(5, mode = "in"),
    directed = TRUE
  )
  expect_equal(degree(g_pa4, mode = "out"), c(0, 1, 1, 1, 1, 3, 3, 3, 3, 3))
  expect_isomorphic(induced_subgraph(g_pa4, 1:5), make_star(5, mode = "in"))

  g_pa5 <- sample_pa(
    10,
    m = 3,
    algorithm = "psumtree-multiple",
    start_graph = make_star(10, mode = "in"),
    directed = TRUE
  )
  expect_isomorphic(g_pa5, make_star(10, mode = "in"))

  g_pa6 <- sample_pa(
    10,
    m = 3,
    start_graph = make_empty_graph(5, directed = TRUE),
    directed = TRUE
  )
  expect_equal(degree(g_pa6, mode = "out"), c(0, 0, 0, 0, 0, 3, 3, 3, 3, 3))

  g_pa7 <- sample_pa(
    10,
    m = 3,
    start_graph = make_star(5, mode = "in"),
    directed = TRUE
  )
  expect_equal(degree(g_pa7, mode = "out"), c(0, 1, 1, 1, 1, 3, 3, 3, 3, 3))
  expect_isomorphic(induced_subgraph(g_pa7, 1:5), make_star(5, mode = "in"))

  g_pa8 <- sample_pa(
    10,
    m = 3,
    start_graph = make_star(10, mode = "in"),
    directed = TRUE
  )
  expect_isomorphic(g_pa8, make_star(10, mode = "in"))
})

test_that("sample_bipartite works -- undirected gnp", {
  igraph_local_seed(42)

  g_rand_bip <- sample_bipartite_gnp(10, 5, p = 0.1)
  expect_equal(g_rand_bip$name, "Bipartite Gnp random graph")
  expect_vcount(g_rand_bip, 15)
  expect_ecount(g_rand_bip, 7)
  expect_true(bipartite_mapping(g_rand_bip)$res)
  expect_false(is_directed(g_rand_bip))
})

test_that("sample_bipartite works -- directed gnp", {
  igraph_local_seed(42)

  g_rand_bip_dir <- sample_bipartite_gnp(10, 5, p = 0.1, directed = TRUE)
  expect_vcount(g_rand_bip_dir, 15)
  expect_ecount(g_rand_bip_dir, 7)
  expect_true(bipartite_mapping(g_rand_bip_dir)$res)
  expect_true(is_directed(g_rand_bip_dir))
  expect_output(print_all(g_rand_bip_dir), "5->12")

  g_rand_bip_in <- sample_bipartite_gnp(
    10,
    5,
    p = 0.1,
    directed = TRUE,
    mode = "in"
  )
  expect_output(print_all(g_rand_bip_in), "15->10")
})

test_that("sample_bipartite works -- undirected gnm", {
  igraph_local_seed(42)
  g_rand_bip_gnm <- sample_bipartite_gnm(10, 5, m = 8)
  expect_vcount(g_rand_bip_gnm, 15)
  expect_ecount(g_rand_bip_gnm, 8)
  expect_true(bipartite_mapping(g_rand_bip_gnm)$res)
  expect_false(is_directed(g_rand_bip_gnm))
})
test_that("sample_bipartite works -- directed gnm", {
  igraph_local_seed(42)
  g_rand_bip_gnm_dir <- sample_bipartite_gnm(10, 5, m = 8, directed = TRUE)
  expect_vcount(g_rand_bip_gnm_dir, 15)
  expect_ecount(g_rand_bip_gnm_dir, 8)
  expect_true(bipartite_mapping(g_rand_bip_gnm_dir)$res)
  expect_true(is_directed(g_rand_bip_gnm_dir))
  expect_output(print_all(g_rand_bip_gnm_dir), "5->12")

  g_rand_bip_gnm_in <- sample_bipartite_gnm(
    10,
    5,
    m = 8,
    directed = TRUE,
    mode = "in"
  )
  expect_vcount(g_rand_bip_gnm_in, 15)
  expect_ecount(g_rand_bip_gnm_in, 8)
  expect_true(bipartite_mapping(g_rand_bip_gnm_in)$res)
  expect_true(is_directed(g_rand_bip_gnm_in))
  expect_output(print_all(g_rand_bip_gnm_in), "12->8")

  g_rand_bip_full <- sample_bipartite_gnp(
    10,
    5,
    p = 0.9999,
    directed = TRUE,
    mode = "all"
  )
  expect_ecount(g_rand_bip_full, 100)

  g_rand_bip_edges <- sample_bipartite_gnm(
    10,
    5,
    m = 99,
    directed = TRUE,
    mode = "all"
  )
  expect_ecount(g_rand_bip_edges, 99)
})


test_that("sample_correlated_gnp works", {
  igraph_local_seed(42)

  gnp_graph <- sample_gnp(10, 0.1)
  cor_gnp_graph_1 <- sample_correlated_gnp(
    gnp_graph,
    corr = 1,
    p = gnp_graph$p,
    permutation = NULL
  )
  expect_equal(gnp_graph[], cor_gnp_graph_1[])

  cor_gnp_graph_0 <- sample_correlated_gnp(
    gnp_graph,
    corr = 0,
    p = gnp_graph$p,
    permutation = NULL
  )
  graph_cor_1 <- cor(as.vector(gnp_graph[]), as.vector(cor_gnp_graph_0[]))
  expect_true(abs(graph_cor_1) < 0.3)

  cor_gnp_no_p_1 <- sample_correlated_gnp(gnp_graph, corr = 1)
  expect_equal(gnp_graph[], cor_gnp_no_p_1[])

  cor_gnp_no_p_0 <- sample_correlated_gnp(gnp_graph, corr = 0)
  graph_cor_2 <- cor(as.vector(gnp_graph[]), as.vector(cor_gnp_no_p_0[]))
  expect_true(abs(graph_cor_2) < 0.3)
})


test_that("sample_correlated_gnp works even for non-ER graphs", {
  igraph_local_seed(42)

  grg_graph <- sample_grg(100, 0.2)
  cor_gnp_graph_1 <- sample_correlated_gnp(grg_graph, corr = 1)
  expect_equal(grg_graph[], cor_gnp_graph_1[])

  cor_gnp_graph_0 <- sample_correlated_gnp(grg_graph, corr = 0)
  graph_cor <- cor(as.vector(grg_graph[]), as.vector(cor_gnp_graph_0[]))
  expect_true(abs(graph_cor) < 0.3)
})

test_that("sample_correlated_gnp_pair works", {
  igraph_local_seed(42)

  cor_gnp_pair <- sample_correlated_gnp_pair(
    10,
    corr = 0.95,
    p = 0.1,
    permutation = NULL
  )
  expect_true(abs(ecount(cor_gnp_pair[[1]]) - ecount(cor_gnp_pair[[2]])) < 3)
})

## Some corner cases

test_that("sample_correlated_gnp corner cases work", {
  igraph_local_seed(42)

  is_full <- function(g) {
    g_full <- make_full_graph(vcount(g), directed = is_directed(g))
    isomorphic(g, g_full)
  }

  gnp_graph <- sample_gnp(10, 0.3)
  cor_gnp_full <- sample_correlated_gnp(
    gnp_graph,
    corr = 0.000001,
    p = 0.99999999
  )
  expect_true(is_full(cor_gnp_full))

  cor_gnp_empty <- sample_correlated_gnp(
    gnp_graph,
    corr = 0.000001,
    p = 0.0000001
  )
  expect_ecount(cor_gnp_empty, 0)
  expect_vcount(cor_gnp_empty, 10)

  gnp_graph_directed <- sample_gnp(10, 0.3, directed = TRUE)
  cor_gnp_directed <- sample_correlated_gnp(
    gnp_graph_directed,
    corr = 0.000001,
    p = 0.99999999
  )
  expect_true(is_full(cor_gnp_directed))

  cor_gnp_directed_empty <- sample_correlated_gnp(
    gnp_graph_directed,
    corr = 0.000001,
    p = 0.0000001
  )
  expect_ecount(cor_gnp_directed_empty, 0)
  expect_vcount(cor_gnp_directed_empty, 10)
})

test_that("permutation works for sample_correlated_gnp", {
  igraph_local_seed(42)

  gnp_graph <- sample_gnp(10, 0.3)
  perm <- sample(vcount(gnp_graph))
  cor_gnp_graph <- sample_correlated_gnp(
    gnp_graph,
    corr = 0.99999,
    p = 0.3,
    permutation = perm
  )
  gnp_graph <- permute(gnp_graph, perm)
  expect_equal(gnp_graph[], cor_gnp_graph[])

  perm <- sample(vcount(gnp_graph))
  cor_gnp_graph <- sample_correlated_gnp(
    gnp_graph,
    corr = 1,
    p = 0.3,
    permutation = perm
  )
  gnp_graph <- permute(gnp_graph, perm)
  expect_equal(gnp_graph[], cor_gnp_graph[])
})

test_that("sample_correlated_gnp() accepts integer-valued double permutations", {
  igraph_local_seed(42)

  gnp_graph <- sample_gnp(10, 0.3)
  perm <- sample(vcount(gnp_graph))

  cor_gnp_graph <- sample_correlated_gnp(
    gnp_graph,
    corr = 1,
    p = 0.3,
    permutation = as.numeric(perm)
  )
  expect_equal(cor_gnp_graph[], permute(gnp_graph, perm)[])

  cor_gnp_pair <- sample_correlated_gnp_pair(
    10,
    corr = 1,
    p = 0.3,
    permutation = as.numeric(perm)
  )
  expect_equal(cor_gnp_pair[[2]][], permute(cor_gnp_pair[[1]], perm)[])
})

test_that("sample_correlated_gnp() validates the permutation", {
  gnp_graph <- make_ring(4)

  expect_snapshot_igraph_error(
    sample_correlated_gnp(gnp_graph, corr = 0.5, permutation = c(1, 2, 3))
  )
  expect_snapshot_igraph_error(
    sample_correlated_gnp(gnp_graph, corr = 0.5, permutation = c(NA, 2, 3, 4))
  )
  expect_snapshot_igraph_error(
    sample_correlated_gnp(gnp_graph, corr = 0.5, permutation = c(1.5, 2, 3, 4))
  )
  expect_snapshot_igraph_error(
    sample_correlated_gnp(gnp_graph, corr = 0.5, permutation = c(1, 2, 3, 5))
  )
  expect_snapshot_igraph_error(
    sample_correlated_gnp(gnp_graph, corr = 0.5, permutation = c(1, 1, 2, 3))
  )
})

test_that("sample_correlated_gnp_pair() validates the permutation", {
  expect_snapshot_igraph_error(
    sample_correlated_gnp_pair(4, corr = 0.5, p = 0.5, permutation = "1")
  )
  expect_snapshot_igraph_error(
    sample_correlated_gnp_pair(4, corr = 0.5, p = 0.5, permutation = 1:5)
  )
  expect_snapshot_igraph_error(
    sample_correlated_gnp_pair(
      4,
      corr = 0.5,
      p = 0.5,
      permutation = c(0, 1, 2, 3)
    )
  )
  expect_snapshot_igraph_error(
    sample_correlated_gnp_pair(
      4,
      corr = 0.5,
      p = 0.5,
      permutation = c(4, 4, 4, 1)
    )
  )
})

test_that("HSBM works", {
  igraph_local_seed(42)

  C <- matrix(c(
    1, 1 / 2, 0,
    1 / 2, 0, 1 / 2,
    0, 1 / 2, 1 / 2
  ), nrow = 3)

  g_hsbm1 <- sample_hierarchical_sbm(
    100,
    10,
    rho = c(3, 3, 4) / 10,
    C = C,
    p = 0
  )
  expect_ecount(g_hsbm1, 172)
  expect_vcount(g_hsbm1, 100)
  expect_false(is_directed(g_hsbm1))

  igraph_local_seed(42)

  g_hsbm2 <- sample_hierarchical_sbm(
    100,
    10,
    rho = c(3, 3, 4) / 10,
    C = C,
    p = 1
  )
  expect_ecount(g_hsbm2, ecount(g_hsbm1) + 10 * 9 * (90 + 10) / 2)
  expect_vcount(g_hsbm2, 100)
  expect_true(is_simple(g_hsbm2))

  igraph_local_seed(42)

  g_hsbm3 <- sample_hierarchical_sbm(
    100,
    10,
    rho = c(3, 3, 4) / 10,
    C = C,
    p = 1e-15
  )
  expect_ecount(g_hsbm3, ecount(g_hsbm1))
  expect_vcount(g_hsbm3, 100)
  expect_true(is_simple(g_hsbm3))

  igraph_local_seed(42)

  g_hsbm4 <- sample_hierarchical_sbm(
    100,
    10,
    rho = c(3, 3, 4) / 10,
    C = C,
    p = 1 - 1e-15
  )
  expect_ecount(g_hsbm4, ecount(g_hsbm2))
  expect_vcount(g_hsbm4, 100)
  expect_true(is_simple(g_hsbm4))
})

test_that("HSBM with 1 cluster per block works", {
  res <- Matrix::Matrix(0, nrow = 10, ncol = 10, doDiag = FALSE)
  res[6:10, 1:5] <- res[1:5, 6:10] <- 1
  g_hsbm <- sample_hierarchical_sbm(10, 5, rho = 1, C = matrix(0), p = 1)
  expect_equal(g_hsbm[], res)
})

test_that("HSBM with list arguments works", {
  blocks <- 5
  C <- matrix(c(
    1, 1 / 2, 0,
    1 / 2, 0, 1 / 2,
    0, 1 / 2, 1 / 2
  ), nrow = 3)
  vertices_per_block <- 10
  rho <- c(3, 3, 4) / 10

  igraph_local_seed(42)
  g_hsbm1 <- sample_hierarchical_sbm(
    blocks * vertices_per_block,
    vertices_per_block,
    rho = rho,
    C = C,
    p = 0
  )

  igraph_local_seed(42)
  g_hsbm2 <- sample_hierarchical_sbm(
    blocks * vertices_per_block,
    rep(vertices_per_block, blocks),
    rho = rho,
    C = C,
    p = 0
  )
  expect_equal(g_hsbm1[], g_hsbm2[])

  igraph_local_seed(42)
  g_hsbm3 <- sample_hierarchical_sbm(
    blocks * vertices_per_block,
    vertices_per_block,
    rho = replicate(blocks, rho, simplify = FALSE),
    C = C,
    p = 0
  )
  expect_equal(g_hsbm1[], g_hsbm3[])

  igraph_local_seed(42)
  g_hsbm4 <- sample_hierarchical_sbm(
    blocks * vertices_per_block,
    vertices_per_block,
    rho = rho,
    C = replicate(blocks, C, simplify = FALSE),
    p = 0
  )

  expect_equal(g_hsbm1[], g_hsbm4[])

  expect_error(
    sample_hierarchical_sbm(
      blocks * vertices_per_block,
      rep(vertices_per_block, blocks),
      rho = list(rho, rho),
      C = C,
      p = 0
    )
  )

  ###

  n <- function(x) x / sum(x)

  rho1 <- n(c(1, 2))
  C1 <- matrix(0, nrow = 2, ncol = 2)
  rho2 <- n(c(3, 3, 4))
  C2 <- matrix(0, nrow = 3, ncol = 3)
  rho3 <- 1
  C3 <- matrix(0)
  rho4 <- n(c(2, 1))
  C4 <- matrix(0, nrow = 2, ncol = 2)

  g_hsbm5 <- sample_hierarchical_sbm(
    21,
    m = c(3, 10, 5, 3),
    rho = list(rho1, rho2, rho3, rho4),
    C = list(C1, C2, C3, C4),
    p = 1
  )
  expect_true(is_simple(g_hsbm5))

  igraph_local_seed(42)
  g_hsbm6 <- sample_hierarchical_sbm(
    21,
    m = c(3, 10, 5, 3),
    rho = list(rho1, rho2, rho3, rho4),
    C = list(C1, C2, C3, C4),
    p = 1 - 1e-10
  )
  expect_equal(g_hsbm5[], g_hsbm6[])

  rho1 <- n(c(1, 2))
  C1 <- matrix(1, nrow = 2, ncol = 2)
  rho2 <- n(c(3, 3, 4))
  C2 <- matrix(1, nrow = 3, ncol = 3)
  rho3 <- 1
  C3 <- matrix(1)
  rho4 <- n(c(2, 1))
  C4 <- matrix(1, nrow = 2, ncol = 2)
  g_hsbm7 <- sample_hierarchical_sbm(
    21,
    m = c(3, 10, 5, 3),
    rho = list(rho1, rho2, rho3, rho4),
    C = list(C1, C2, C3, C4),
    p = 0
  )
  expect_true(is_simple(g_hsbm7))

  g_hsbm8 <- sample_hierarchical_sbm(
    21,
    m = c(3, 10, 5, 3),
    rho = list(rho1, rho2, rho3, rho4),
    C = list(C1, C2, C3, C4),
    p = 1
  )
  expect_equal(g_hsbm5[] + g_hsbm7[], g_hsbm8[])
})

test_that("Dot product rng works", {
  igraph_local_seed(42)
  vecs <- cbind(
    c(0, 1, 1, 1, 0) / 3,
    c(0, 1, 1, 0, 1) / 3,
    c(1, 1, 1, 1, 0) / 4,
    c(0, 1, 1, 1, 0)
  )

  g <- sample_dot_product(vecs)
  g0 <- graph_from_literal(1:2:3 - 4)
  expect_equal(as.matrix(g[]), as.matrix(g0[]), ignore_attr = TRUE)

  vecs <- replicate(5, rep(1 / 2, 4))
  g <- sample_dot_product(vecs)
  expect_equal(g[], make_full_graph(5)[], ignore_attr = TRUE)

  g2 <- sample_dot_product(vecs, directed = TRUE)
  expect_equal(g2[], make_full_graph(5, directed = TRUE)[], ignore_attr = TRUE)

  vecs <- replicate(100, rep(sqrt(1 / 8), 4))
  g <- sample_dot_product(vecs)
  expect_ecount(g, 2451)

  g2 <- sample_dot_product(vecs, directed = TRUE)
  expect_ecount(g2, 4941)
})

test_that("sample_dot_product generates edges with correct probabilities", {
  igraph_local_seed(42)
  latent_features <- cbind(
    c(0, 1, 1, 1, 0) / 3,
    c(0, 1, 1, 0, 1) / 3,
    c(1, 1, 1, 1, 0) / 4,
    c(0, 1, 1, 1, 0)
  )
  expected_probs <- t(latent_features) %*% latent_features
  diag(expected_probs) <- 0
  num_graphs <- 1000
  edge_counts <- matrix(0, nrow = 4, ncol = 4)

  for (i in seq_len(num_graphs)) {
    g <- sample_dot_product(latent_features)
    adj_matrix <- as_adjacency_matrix(g, sparse = FALSE)
    edge_counts <- edge_counts + adj_matrix
  }
  empirical_probs <- edge_counts / num_graphs
  diag(empirical_probs) <- 0
  tolerance <- 0.05
  expect_true(all(abs(empirical_probs - expected_probs) < tolerance))
})

test_that("Dot product rng gives warnings", {
  igraph_local_seed(42)
  vecs <- cbind(c(1, 1, 1) / 3, -c(1, 1, 1) / 3)
  expect_warning(
    g <- sample_dot_product(vecs),
    "Negative connection probability in dot-product graph"
  )

  vecs <- cbind(c(1, 1, 1), c(1, 1, 1))
  expect_warning(
    g <- sample_dot_product(vecs),
    paste0("Greater than 1 connection probability ", "in dot-product graph")
  )
})

# ---- ellipsis migration: argument coverage ----------------------------

test_that("sample_pa() covers tail args by name and recovers positional calls", {
  igraph_local_seed(42)
  g_pa <- sample_pa(
    30,
    power = 1,
    m = 2,
    out_pref = TRUE,
    zero_appeal = 3,
    directed = TRUE
  )
  expect_vcount(g_pa, 30)
  expect_ecount(g_pa, 57)
  expect_true(is_simple(g_pa))

  # The first tail argument of the old signature is out.dist.
  igraph_local_seed(1)
  lifecycle::expect_deprecated(
    g_legacy <- sample_pa(8, 1, NULL, rep(1, 3), directed = TRUE)
  )
  igraph_local_seed(1)
  expect_identical_graphs(
    g_legacy,
    sample_pa(8, 1, NULL, out_dist = rep(1, 3), directed = TRUE)
  )
})

test_that("pa() spec twin matches sample_pa()", {
  igraph_local_seed(42)
  g_direct <- sample_pa(
    20,
    power = 1.2,
    m = 2,
    out_dist = NULL,
    out_seq = NULL,
    out_pref = TRUE,
    zero_appeal = 2,
    directed = TRUE,
    algorithm = "psumtree-multiple",
    start_graph = make_empty_graph(5, directed = TRUE)
  )
  igraph_local_seed(42)
  g_spec <- sample_(pa(
    20,
    power = 1.2,
    m = 2,
    out_dist = NULL,
    out_seq = NULL,
    out_pref = TRUE,
    zero_appeal = 2,
    directed = TRUE,
    algorithm = "psumtree-multiple",
    start_graph = make_empty_graph(5, directed = TRUE)
  ))
  expect_identical_graphs(g_spec, g_direct)

  lifecycle::expect_deprecated(
    spec_legacy <- pa(8, 1, NULL, rep(1, 3), directed = TRUE)
  )
  igraph_local_seed(1)
  g_legacy <- sample_(spec_legacy)
  igraph_local_seed(1)
  g_named <- sample_(pa(8, 1, NULL, out_dist = rep(1, 3), directed = TRUE))
  expect_identical_graphs(g_legacy, g_named)
})

test_that("sample_gnp() covers loops by name and recovers positional calls", {
  # p = 1 makes the result deterministic.
  g_full <- sample_gnp(15, 1, directed = TRUE, loops = TRUE)
  expect_vcount(g_full, 15)
  expect_ecount(g_full, 225)
  expect_equal(sum(which_loop(g_full)), 15)

  lifecycle::expect_deprecated(g_legacy <- sample_gnp(10, 1, TRUE))
  expect_true(is_directed(g_legacy))
  expect_identical_graphs(g_legacy, sample_gnp(10, 1, directed = TRUE))
})

test_that("gnp() spec twin matches sample_gnp()", {
  g_direct <- sample_gnp(12, 1, directed = TRUE, loops = TRUE)
  g_spec <- sample_(gnp(12, 1, directed = TRUE, loops = TRUE))
  expect_identical_graphs(g_spec, g_direct)

  lifecycle::expect_deprecated(spec_legacy <- gnp(10, 1, TRUE))
  expect_identical_graphs(
    sample_(spec_legacy),
    sample_(gnp(10, 1, directed = TRUE))
  )
})

test_that("sample_gnm() covers tail args by name and recovers positional calls", {
  igraph_local_seed(42)
  g_gnm <- sample_gnm(8, 12, directed = TRUE, loops = TRUE)
  expect_vcount(g_gnm, 8)
  expect_ecount(g_gnm, 12)
  expect_true(is_directed(g_gnm))

  igraph_local_seed(1)
  lifecycle::expect_deprecated(g_legacy <- sample_gnm(8, 5, TRUE))
  igraph_local_seed(1)
  expect_identical_graphs(g_legacy, sample_gnm(8, 5, directed = TRUE))
})

test_that("gnm() spec twin matches sample_gnm()", {
  igraph_local_seed(42)
  g_direct <- sample_gnm(8, 12, directed = TRUE, loops = TRUE)
  igraph_local_seed(42)
  g_spec <- sample_(gnm(8, 12, directed = TRUE, loops = TRUE))
  expect_identical_graphs(g_spec, g_direct)

  lifecycle::expect_deprecated(spec_legacy <- gnm(8, 5, TRUE))
  igraph_local_seed(1)
  g_legacy <- sample_(spec_legacy)
  igraph_local_seed(1)
  g_named <- sample_(gnm(8, 5, directed = TRUE))
  expect_identical_graphs(g_legacy, g_named)
})

test_that("sample_degseq() recovers positional method", {
  igraph_local_seed(42)
  lifecycle::expect_deprecated(
    g_legacy <- sample_degseq(rep(2, 10), NULL, "vl")
  )
  igraph_local_seed(42)
  expect_identical_graphs(g_legacy, sample_degseq(rep(2, 10), algorithm = "vl"))
})

test_that("sample_pa_age() covers tail args by name and recovers positional calls", {
  igraph_local_seed(42)
  g_page <- sample_pa_age(
    40,
    pa_exp = 1,
    aging_exp = -0.5,
    m = 2,
    aging_bin = 50,
    out_pref = TRUE,
    directed = FALSE,
    zero_deg_appeal = 2,
    zero_age_appeal = 1,
    deg_coef = 1.5,
    age_coef = 1.5
  )
  expect_vcount(g_page, 40)
  expect_ecount(g_page, 78)
  expect_false(is_directed(g_page))

  # out_seq and out_dist decide the out-degrees, so m is not needed.
  g_seq <- sample_pa_age(10, 1, -1, out_seq = c(0, rep(2, 9)), directed = TRUE)
  expect_vcount(g_seq, 10)
  expect_equal(degree(g_seq, mode = "out"), c(0, rep(2, 9)))
  expect_snapshot(
    sample_pa_age(10, 1, -1, out_seq = rep(1, 9)),
    error = TRUE
  )
  expect_warning(
    g_dist <- sample_pa_age(
      10,
      1,
      -1,
      m = 1,
      out_dist = c(0, 1),
      directed = TRUE
    ),
    "will be ignored"
  )
  expect_equal(degree(g_dist, mode = "out"), c(0, rep(1, 9)))

  igraph_local_seed(1)
  lifecycle::expect_deprecated(
    g_legacy <- sample_pa_age(20, 1, -1, 1, 200, directed = TRUE)
  )
  igraph_local_seed(1)
  expect_identical_graphs(
    g_legacy,
    sample_pa_age(20, 1, -1, 1, aging_bin = 200, directed = TRUE)
  )
})

test_that("pa_age() spec twin matches sample_pa_age()", {
  igraph_local_seed(42)
  g_direct <- sample_pa_age(
    30,
    pa_exp = 1,
    aging_exp = -0.5,
    m = 2,
    aging_bin = 50,
    out_dist = NULL,
    out_seq = NULL,
    out_pref = TRUE,
    directed = FALSE,
    zero_deg_appeal = 2,
    zero_age_appeal = 1,
    deg_coef = 1.5,
    age_coef = 1.5
  )
  igraph_local_seed(42)
  g_spec <- sample_(pa_age(
    30,
    pa_exp = 1,
    aging_exp = -0.5,
    m = 2,
    aging_bin = 50,
    out_dist = NULL,
    out_seq = NULL,
    out_pref = TRUE,
    directed = FALSE,
    zero_deg_appeal = 2,
    zero_age_appeal = 1,
    deg_coef = 1.5,
    age_coef = 1.5
  ))
  expect_identical_graphs(g_spec, g_direct)

  lifecycle::expect_deprecated(
    spec_legacy <- pa_age(20, 1, -1, 1, 200, directed = TRUE)
  )
  igraph_local_seed(1)
  g_legacy <- sample_(spec_legacy)
  igraph_local_seed(1)
  g_named <- sample_(pa_age(20, 1, -1, 1, aging_bin = 200, directed = TRUE))
  expect_identical_graphs(g_legacy, g_named)
})

test_that("sample_pa_age() warns about arguments ignored with `time_window`", {
  local_igraph_options(add.params = TRUE)

  igraph_local_seed(42)
  expect_no_warning(
    g_default <- sample_pa_age(
      30,
      pa_exp = 1,
      aging_exp = -0.5,
      m = 2,
      zero_age_appeal = 0,
      deg_coef = 1,
      age_coef = 1,
      time_window = 10,
      directed = TRUE
    )
  )
  expect_ecount(g_default, 58)

  igraph_local_seed(42)
  expect_snapshot(
    g_ignored <- sample_pa_age(
      30,
      pa_exp = 1,
      aging_exp = -0.5,
      m = 2,
      zero_age_appeal = 1,
      deg_coef = 2,
      age_coef = 3,
      time_window = 10,
      directed = TRUE
    )
  )
  # The recorded parameters are the ones in effect, not the ignored ones.
  expect_identical_graphs(g_ignored, g_default)

  igraph_local_seed(42)
  expect_warning(
    g_spec <- sample_(
      pa_age(
        30,
        1,
        -0.5,
        m = 2,
        deg_coef = 2,
        time_window = 10,
        directed = TRUE
      )
    ),
    "`deg_coef` is ignored"
  )
  expect_identical_graphs(g_spec, g_default)

  # An `NA` is reported by its argument name, not by its value
  expect_warning(
    sample_pa_age(
      20,
      1,
      -1,
      zero_age_appeal = NA,
      time_window = 3,
      directed = TRUE
    ),
    "`zero_age_appeal` is ignored"
  )
})

test_that("sample_traits_callaway() covers tail args by name and recovers positional calls", {
  igraph_local_seed(42)
  res <- sample_traits_callaway(
    30,
    2,
    edge_per_step = 2,
    type_dist = c(1, 0),
    pref_matrix = matrix(1, 2, 2),
    directed = TRUE
  )
  expect_vcount(res, 30)
  expect_ecount(res, 58)
  expect_true(is_directed(res))
  # type.dist = c(1, 0) forces every vertex into the first type.
  expect_true(all(V(res)$type == 1))

  igraph_local_seed(1)
  lifecycle::expect_deprecated(res_legacy <- sample_traits_callaway(30, 2, 2))
  igraph_local_seed(1)
  res_named <- sample_traits_callaway(30, 2, edge_per_step = 2)
  expect_identical_graphs(res_legacy, res_named)
  expect_identical(V(res_legacy)$type, V(res_named)$type)
})

test_that("traits_callaway() spec twin matches sample_traits_callaway()", {
  igraph_local_seed(42)
  res_direct <- sample_traits_callaway(
    30,
    2,
    edge_per_step = 2,
    type_dist = c(1, 0),
    pref_matrix = matrix(1, 2, 2),
    directed = TRUE
  )
  igraph_local_seed(42)
  res_spec <- sample_(traits_callaway(
    30,
    2,
    edge_per_step = 2,
    type_dist = c(1, 0),
    pref_matrix = matrix(1, 2, 2),
    directed = TRUE
  ))
  expect_identical_graphs(res_spec, res_direct)
  expect_identical(V(res_spec)$type, V(res_direct)$type)

  lifecycle::expect_deprecated(spec_legacy <- traits_callaway(30, 2, 2))
  igraph_local_seed(1)
  res_legacy <- sample_(spec_legacy)
  igraph_local_seed(1)
  res_named <- sample_(traits_callaway(30, 2, edge_per_step = 2))
  expect_identical_graphs(res_legacy, res_named)
})

test_that("sample_traits() covers tail args by name and recovers positional calls", {
  igraph_local_seed(42)
  res <- sample_traits(
    30,
    2,
    k = 2,
    type_dist = c(1, 0),
    pref_matrix = matrix(1, 2, 2),
    directed = TRUE
  )
  expect_vcount(res, 30)
  expect_ecount(res, 56)
  expect_true(is_directed(res))
  # type.dist = c(1, 0) forces every vertex into the first type.
  expect_true(all(V(res)$type == 1))

  igraph_local_seed(1)
  lifecycle::expect_deprecated(res_legacy <- sample_traits(30, 2, 2, c(1, 0)))
  igraph_local_seed(1)
  res_named <- sample_traits(30, 2, 2, type_dist = c(1, 0))
  expect_identical_graphs(res_legacy, res_named)
  expect_identical(V(res_legacy)$type, V(res_named)$type)
})

test_that("traits() spec twin matches sample_traits()", {
  igraph_local_seed(42)
  res_direct <- sample_traits(
    30,
    2,
    k = 2,
    type_dist = c(1, 0),
    pref_matrix = matrix(1, 2, 2),
    directed = TRUE
  )
  igraph_local_seed(42)
  res_spec <- sample_(traits(
    30,
    2,
    k = 2,
    type_dist = c(1, 0),
    pref_matrix = matrix(1, 2, 2),
    directed = TRUE
  ))
  expect_identical_graphs(res_spec, res_direct)
  expect_identical(V(res_spec)$type, V(res_direct)$type)

  lifecycle::expect_deprecated(spec_legacy <- traits(30, 2, 2, c(1, 0)))
  igraph_local_seed(1)
  res_legacy <- sample_(spec_legacy)
  igraph_local_seed(1)
  res_named <- sample_(traits(30, 2, 2, type_dist = c(1, 0)))
  expect_identical_graphs(res_legacy, res_named)
})

test_that("sample_grg() covers tail args by name and recovers positional calls", {
  igraph_local_seed(42)
  g_grg <- sample_grg(30, 0.2, torus = TRUE, coords = TRUE)
  expect_vcount(g_grg, 30)
  expect_false(is_directed(g_grg))
  # coords = TRUE stores the vertex positions.
  expect_length(V(g_grg)$x, 30)
  expect_length(V(g_grg)$y, 30)
  expect_true(all(V(g_grg)$x >= 0 & V(g_grg)$x <= 1))

  igraph_local_seed(1)
  lifecycle::expect_deprecated(g_legacy <- sample_grg(30, 0.2, TRUE))
  igraph_local_seed(1)
  expect_identical_graphs(g_legacy, sample_grg(30, 0.2, torus = TRUE))
})

test_that("sample_grg() validates its scalar arguments", {
  expect_error(sample_grg(NA, 0.1), "received NA")
  expect_error(sample_grg(2.7, 0.1), "not representable as an integer")
  expect_error(sample_grg(5, 0.1, torus = NA), "received NA")
  expect_error(sample_grg(5, 0.1, coords = NA), "coords")
  expect_error(sample_grg(5, NA_real_), "radius")

  igraph_local_seed(42)
  g <- sample_grg(10, 0.3)
  expect_vcount(g, 10)
  expect_null(V(g)$x)
})

test_that("grg() spec twin matches sample_grg()", {
  igraph_local_seed(42)
  g_direct <- sample_grg(30, 0.2, torus = TRUE, coords = TRUE)
  igraph_local_seed(42)
  g_spec <- sample_(grg(30, 0.2, torus = TRUE, coords = TRUE))
  expect_identical_graphs(g_spec, g_direct)

  lifecycle::expect_deprecated(spec_legacy <- grg(30, 0.2, TRUE))
  igraph_local_seed(1)
  g_legacy <- sample_(spec_legacy)
  igraph_local_seed(1)
  g_named <- sample_(grg(30, 0.2, torus = TRUE))
  expect_identical_graphs(g_legacy, g_named)
})

test_that("sample_pref() covers tail args by name and recovers positional calls", {
  igraph_local_seed(42)
  g_pref <- sample_pref(
    20,
    2,
    type_dist = c(5, 15),
    fixed_sizes = TRUE,
    pref_matrix = diag(2),
    directed = TRUE,
    loops = FALSE
  )
  expect_vcount(g_pref, 20)
  expect_true(is_directed(g_pref))
  # fixed.sizes = TRUE uses type.dist as exact group sizes.
  expect_equal(as.vector(table(V(g_pref)$type)), c(5, 15))
  # The diagonal preference matrix only allows edges within a type.
  edge_ends <- as_edgelist(g_pref, names = FALSE)
  expect_true(
    all(V(g_pref)$type[edge_ends[, 1]] == V(g_pref)$type[edge_ends[, 2]])
  )

  igraph_local_seed(1)
  lifecycle::expect_deprecated(g_legacy <- sample_pref(20, 2, c(1, 3)))
  igraph_local_seed(1)
  expect_identical_graphs(g_legacy, sample_pref(20, 2, type_dist = c(1, 3)))
})

test_that("pref() spec twin matches sample_pref()", {
  igraph_local_seed(42)
  g_direct <- sample_pref(
    20,
    2,
    type_dist = c(5, 15),
    fixed_sizes = TRUE,
    pref_matrix = diag(2),
    directed = TRUE,
    loops = FALSE
  )
  igraph_local_seed(42)
  g_spec <- sample_(pref(
    20,
    2,
    type_dist = c(5, 15),
    fixed_sizes = TRUE,
    pref_matrix = diag(2),
    directed = TRUE,
    loops = FALSE
  ))
  expect_identical_graphs(g_spec, g_direct)

  lifecycle::expect_deprecated(spec_legacy <- pref(20, 2, c(1, 3)))
  igraph_local_seed(1)
  g_legacy <- sample_(spec_legacy)
  igraph_local_seed(1)
  g_named <- sample_(pref(20, 2, type_dist = c(1, 3)))
  expect_identical_graphs(g_legacy, g_named)
})

test_that("sample_pref(fixed_sizes = TRUE) splits vertices evenly by default", {
  igraph_local_seed(42)

  g <- sample_pref(10, 3, fixed_sizes = TRUE)
  sizes <- as.vector(table(factor(V(g)$type, levels = 1:3)))
  expect_equal(sum(sizes), 10)
  expect_lte(max(sizes) - min(sizes), 1)

  g_spec <- sample_(pref(10, 3, fixed_sizes = TRUE))
  sizes_spec <- as.vector(table(factor(V(g_spec)$type, levels = 1:3)))
  expect_equal(sizes_spec, sizes)

  g_explicit <- sample_pref(9, 3, fixed_sizes = TRUE, type_dist = c(2, 3, 4))
  expect_equal(as.vector(table(V(g_explicit)$type)), c(2, 3, 4))
})

test_that("sample_asym_pref() covers tail args by name and recovers positional calls", {
  igraph_local_seed(42)
  type_dist_matrix <- matrix(c(0, 1, 0, 0), 2, 2)
  g_asym <- sample_asym_pref(
    20,
    2,
    type_dist_matrix = type_dist_matrix,
    pref_matrix = matrix(1, 2, 2),
    loops = TRUE
  )
  expect_vcount(g_asym, 20)
  expect_true(is_directed(g_asym))
  # The type distribution concentrates on out-type 2 / in-type 1.
  expect_true(all(V(g_asym)$outtype == 2))
  expect_true(all(V(g_asym)$intype == 1))

  igraph_local_seed(1)
  lifecycle::expect_deprecated(
    g_legacy <- sample_asym_pref(20, 2, type_dist_matrix)
  )
  igraph_local_seed(1)
  expect_identical_graphs(
    g_legacy,
    sample_asym_pref(20, 2, type_dist_matrix = type_dist_matrix)
  )
})

test_that("asym_pref() spec twin matches sample_asym_pref()", {
  type_dist_matrix <- matrix(c(0, 1, 0, 0), 2, 2)
  igraph_local_seed(42)
  g_direct <- sample_asym_pref(
    20,
    2,
    type_dist_matrix = type_dist_matrix,
    pref_matrix = matrix(1, 2, 2),
    loops = TRUE
  )
  igraph_local_seed(42)
  g_spec <- sample_(asym_pref(
    20,
    2,
    type_dist_matrix = type_dist_matrix,
    pref_matrix = matrix(1, 2, 2),
    loops = TRUE
  ))
  expect_identical_graphs(g_spec, g_direct)

  lifecycle::expect_deprecated(
    spec_legacy <- asym_pref(20, 2, type_dist_matrix)
  )
  igraph_local_seed(1)
  g_legacy <- sample_(spec_legacy)
  igraph_local_seed(1)
  g_named <- sample_(asym_pref(20, 2, type_dist_matrix = type_dist_matrix))
  expect_identical_graphs(g_legacy, g_named)
})

test_that("sample_smallworld() covers tail args by name and recovers positional calls", {
  igraph_local_seed(42)
  g_sw <- sample_smallworld(1, 20, 2, 1, loops = TRUE, multiple = TRUE)
  expect_vcount(g_sw, 20)
  expect_ecount(g_sw, 40)
  expect_false(is_directed(g_sw))

  # With p = 0 no rewiring happens, so the result is deterministic.
  lifecycle::expect_deprecated(g_legacy <- sample_smallworld(1, 10, 1, 0, TRUE))
  expect_identical_graphs(
    g_legacy,
    sample_smallworld(1, 10, 1, 0, loops = TRUE)
  )
})

test_that("smallworld() spec twin matches sample_smallworld()", {
  igraph_local_seed(42)
  g_direct <- sample_smallworld(1, 20, 2, 1, loops = TRUE, multiple = TRUE)
  igraph_local_seed(42)
  g_spec <- sample_(smallworld(1, 20, 2, 1, loops = TRUE, multiple = TRUE))
  expect_identical_graphs(g_spec, g_direct)

  lifecycle::expect_deprecated(spec_legacy <- smallworld(1, 10, 1, 0, TRUE))
  expect_identical_graphs(
    sample_(spec_legacy),
    sample_(smallworld(1, 10, 1, 0, loops = TRUE))
  )
})

test_that("sample_last_cit() covers tail args by name and recovers positional calls", {
  igraph_local_seed(42)
  g_lc <- sample_last_cit(
    20,
    edges = 2,
    agebins = 5,
    pref = rep(1, 6),
    directed = FALSE
  )
  expect_vcount(g_lc, 20)
  expect_ecount(g_lc, 38)
  expect_false(is_directed(g_lc))

  # pref is passed too: recovering only agebins positionally currently fails
  # because the generated shim forces pref's default before agebins is
  # recovered, freezing it at the length computed from the default agebins.
  igraph_local_seed(1)
  lifecycle::expect_deprecated(
    g_legacy <- sample_last_cit(20, 2, 5, rep(1, 6))
  )
  igraph_local_seed(1)
  expect_identical_graphs(
    g_legacy,
    sample_last_cit(20, 2, agebins = 5, pref = rep(1, 6))
  )
})

test_that("last_cit() spec twin matches sample_last_cit()", {
  igraph_local_seed(42)
  g_direct <- sample_last_cit(
    20,
    edges = 2,
    agebins = 5,
    pref = rep(1, 6),
    directed = FALSE
  )
  igraph_local_seed(42)
  g_spec <- sample_(last_cit(
    20,
    edges = 2,
    agebins = 5,
    pref = rep(1, 6),
    directed = FALSE
  ))
  expect_identical_graphs(g_spec, g_direct)

  # pref is passed too, see the sample_last_cit() recovery test.
  lifecycle::expect_deprecated(spec_legacy <- last_cit(20, 2, 5, rep(1, 6)))
  igraph_local_seed(1)
  g_legacy <- sample_(spec_legacy)
  igraph_local_seed(1)
  g_named <- sample_(last_cit(20, 2, agebins = 5, pref = rep(1, 6)))
  expect_identical_graphs(g_legacy, g_named)
})

test_that("sample_cit_types() covers tail args by name and recovers positional calls", {
  # Vertex types are 1-based at the R level.
  vertex_types <- rep(1:2, 10)
  igraph_local_seed(42)
  g_ct <- sample_cit_types(
    20,
    edges = 2,
    types = vertex_types,
    pref = c(1, 0),
    attr = FALSE
  )
  expect_vcount(g_ct, 20)
  expect_ecount(g_ct, 38)
  # attr = FALSE skips the type vertex attribute.
  expect_length(vertex_attr_names(g_ct), 0)
  # pref = c(1, 0) means only type-1 vertices can be cited.
  edge_ends <- as_edgelist(g_ct, names = FALSE)
  expect_true(all(vertex_types[edge_ends[, 2]] == 1))

  igraph_local_seed(42)
  g_ct2 <- sample_cit_types(
    20,
    edges = 2,
    types = vertex_types,
    pref = c(1, 0),
    directed = FALSE,
    attr = TRUE
  )
  expect_false(is_directed(g_ct2))
  expect_identical(V(g_ct2)$type, vertex_types)

  igraph_local_seed(1)
  lifecycle::expect_deprecated(
    g_legacy <- sample_cit_types(20, 2, vertex_types, c(1, 0))
  )
  igraph_local_seed(1)
  expect_identical_graphs(
    g_legacy,
    sample_cit_types(20, 2, vertex_types, pref = c(1, 0))
  )
})

test_that("cit_types() spec twin matches sample_cit_types()", {
  vertex_types <- rep(1:2, 10)
  igraph_local_seed(42)
  g_direct <- sample_cit_types(
    20,
    edges = 2,
    types = vertex_types,
    pref = c(1, 0),
    directed = FALSE,
    attr = TRUE
  )
  igraph_local_seed(42)
  g_spec <- sample_(cit_types(
    20,
    edges = 2,
    types = vertex_types,
    pref = c(1, 0),
    directed = FALSE,
    attr = TRUE
  ))
  expect_identical_graphs(g_spec, g_direct)

  lifecycle::expect_deprecated(
    spec_legacy <- cit_types(20, 2, vertex_types, c(1, 0))
  )
  igraph_local_seed(1)
  g_legacy <- sample_(spec_legacy)
  igraph_local_seed(1)
  g_named <- sample_(cit_types(20, 2, vertex_types, pref = c(1, 0)))
  expect_identical_graphs(g_legacy, g_named)
})

test_that("sample_cit_cit_types() covers tail args by name and recovers positional calls", {
  # Vertex types are 1-based at the R level.
  vertex_types <- rep(1:2, 10)
  # Both types only cite type-1 vertices.
  pref_matrix <- cbind(c(1, 1), c(0, 0))
  igraph_local_seed(42)
  g_cct <- sample_cit_cit_types(
    20,
    edges = 2,
    types = vertex_types,
    pref = pref_matrix,
    attr = FALSE
  )
  expect_vcount(g_cct, 20)
  expect_ecount(g_cct, 38)
  expect_length(vertex_attr_names(g_cct), 0)
  edge_ends <- as_edgelist(g_cct, names = FALSE)
  expect_true(all(vertex_types[edge_ends[, 2]] == 1))

  igraph_local_seed(42)
  g_cct2 <- sample_cit_cit_types(
    20,
    edges = 2,
    types = vertex_types,
    pref = pref_matrix,
    directed = FALSE,
    attr = TRUE
  )
  expect_false(is_directed(g_cct2))
  expect_identical(V(g_cct2)$type, vertex_types)

  igraph_local_seed(1)
  lifecycle::expect_deprecated(
    g_legacy <- sample_cit_cit_types(20, 2, vertex_types, pref_matrix)
  )
  igraph_local_seed(1)
  expect_identical_graphs(
    g_legacy,
    sample_cit_cit_types(20, 2, vertex_types, pref = pref_matrix)
  )
})

test_that("cit_cit_types() spec twin matches sample_cit_cit_types()", {
  vertex_types <- rep(1:2, 10)
  pref_matrix <- cbind(c(1, 1), c(0, 0))
  igraph_local_seed(42)
  g_direct <- sample_cit_cit_types(
    20,
    edges = 2,
    types = vertex_types,
    pref = pref_matrix,
    directed = FALSE,
    attr = TRUE
  )
  igraph_local_seed(42)
  g_spec <- sample_(cit_cit_types(
    20,
    edges = 2,
    types = vertex_types,
    pref = pref_matrix,
    directed = FALSE,
    attr = TRUE
  ))
  expect_identical_graphs(g_spec, g_direct)

  lifecycle::expect_deprecated(
    spec_legacy <- cit_cit_types(20, 2, vertex_types, pref_matrix)
  )
  igraph_local_seed(1)
  g_legacy <- sample_(spec_legacy)
  igraph_local_seed(1)
  g_named <- sample_(cit_cit_types(20, 2, vertex_types, pref = pref_matrix))
  expect_identical_graphs(g_legacy, g_named)
})

test_that("citation type games work with their default types and pref", {
  igraph_local_seed(42)
  g <- sample_cit_types(10)
  expect_vcount(g, 10)
  expect_ecount(g, 9)
  expect_identical(V(g)$type, rep(1, 10))

  g <- sample_cit_cit_types(10)
  expect_vcount(g, 10)
  expect_ecount(g, 9)
  expect_identical(V(g)$type, rep(1, 10))

  expect_vcount(sample_(cit_types(10)), 10)
  expect_vcount(sample_(cit_cit_types(10)), 10)

  # The default pref is sized by the number of types, not by n
  vertex_types <- rep(1:2, 5)
  g <- sample_cit_types(10, types = vertex_types)
  expect_vcount(g, 10)
  expect_identical(V(g)$type, vertex_types)
  expect_vcount(sample_cit_cit_types(10, types = vertex_types), 10)
  expect_vcount(sample_(cit_types(10, types = vertex_types)), 10)
  expect_vcount(sample_(cit_cit_types(10, types = vertex_types)), 10)

  # Without vertices, the defaults give an empty graph
  expect_vcount(sample_cit_types(0), 0)
  expect_vcount(sample_cit_cit_types(0), 0)
})

test_that("citation type games reject types below one, NA or fractional types", {
  bad_types <- list(
    zero = c(1, 0, 1, 1, 1, 1),
    negative = c(2, -5, 1, -100000, 1, 1),
    na = c(1, NA, 1, 1, 1, 1),
    fractional = c(1, 1.5, 1, 1, 1, 1)
  )
  for (types in bad_types) {
    expect_error(
      sample_cit_types(6, types = types),
      "must be positive whole numbers"
    )
    expect_error(
      sample_cit_types(6, types = types, pref = c(1, 1)),
      "must be positive whole numbers"
    )
    expect_error(
      sample_cit_cit_types(6, types = types),
      "must be positive whole numbers"
    )
    expect_error(
      sample_cit_cit_types(6, types = types, pref = matrix(1, 2, 2)),
      "must be positive whole numbers"
    )
    expect_error(
      sample_(cit_types(6, types = types, pref = c(1, 1))),
      "must be positive whole numbers"
    )
    expect_error(
      sample_(cit_cit_types(6, types = types, pref = matrix(1, 2, 2))),
      "must be positive whole numbers"
    )
  }
})

test_that("sample_cit_cit_types() takes 1-based types with a matching pref matrix", {
  vertex_types <- rep(1:2, 10)
  # Rows are the citing type, columns the cited type:
  # vertices of both types cite only type-1 vertices.
  pref <- rbind(c(1, 0), c(1, 0))
  igraph_local_seed(42)
  g <- sample_cit_cit_types(20, types = vertex_types, pref = pref)
  expect_vcount(g, 20)
  expect_ecount(g, 19)
  # The first vertex has type 1, so every vertex after it can cite a type-1 one
  edge_ends <- as_edgelist(g, names = FALSE)
  expect_true(all(vertex_types[edge_ends[, 2]] == 1))
})

test_that("sample_sbm() recovers positional tail args", {
  # The all-ones preference matrix makes the result deterministic.
  pref_matrix <- matrix(1, 2, 2)
  lifecycle::expect_deprecated(
    g_legacy <- sample_sbm(10, pref_matrix, c(4, 6), TRUE)
  )
  expect_true(is_directed(g_legacy))
  expect_identical_graphs(
    g_legacy,
    sample_sbm(10, pref_matrix, c(4, 6), directed = TRUE)
  )
})

test_that("sbm() spec twin matches sample_sbm()", {
  pref_matrix <- matrix(1, 2, 2)
  g_direct <- sample_sbm(
    10,
    pref_matrix = pref_matrix,
    block_sizes = c(4, 6),
    directed = TRUE,
    loops = TRUE
  )
  g_spec <- sample_(sbm(
    10,
    pref_matrix = pref_matrix,
    block_sizes = c(4, 6),
    directed = TRUE,
    loops = TRUE
  ))
  expect_identical_graphs(g_spec, g_direct)

  lifecycle::expect_deprecated(
    spec_legacy <- sbm(10, pref_matrix, c(4, 6), TRUE)
  )
  expect_identical_graphs(
    sample_(spec_legacy),
    sample_(sbm(10, pref_matrix, c(4, 6), directed = TRUE))
  )
})

test_that("sample_dot_product() recovers positional directed", {
  # Unit dot products make the result a deterministic full graph.
  unit_vecs <- replicate(4, rep(1 / 2, 4))
  lifecycle::expect_deprecated(g_legacy <- sample_dot_product(unit_vecs, TRUE))
  expect_true(is_directed(g_legacy))
  expect_identical_graphs(
    g_legacy,
    sample_dot_product(unit_vecs, directed = TRUE)
  )
})

test_that("dot_product() spec twin matches sample_dot_product()", {
  unit_vecs <- replicate(4, rep(1 / 2, 4))
  g_direct <- sample_dot_product(unit_vecs, directed = TRUE)
  g_spec <- sample_(dot_product(unit_vecs, directed = TRUE))
  expect_identical_graphs(g_spec, g_direct)

  lifecycle::expect_deprecated(spec_legacy <- dot_product(unit_vecs, TRUE))
  expect_identical_graphs(
    sample_(spec_legacy),
    sample_(dot_product(unit_vecs, directed = TRUE))
  )
})

test_that("sample_k_regular() covers tail args by name and recovers positional calls", {
  igraph_local_seed(42)
  g_kr <- sample_k_regular(10, 3, directed = TRUE, multiple = TRUE)
  expect_vcount(g_kr, 10)
  expect_ecount(g_kr, 30)
  expect_true(is_directed(g_kr))
  expect_true(all(degree(g_kr, mode = "out") == 3))
  expect_true(all(degree(g_kr, mode = "in") == 3))

  igraph_local_seed(1)
  lifecycle::expect_deprecated(g_legacy <- sample_k_regular(10, 2, TRUE))
  igraph_local_seed(1)
  expect_identical_graphs(g_legacy, sample_k_regular(10, 2, directed = TRUE))
})

test_that("sample_fitness() covers tail args by name and recovers positional calls", {
  igraph_local_seed(42)
  g_fit <- sample_fitness(
    30,
    fitness_out = (10:1)^-2,
    fitness_in = (1:10)^-2,
    loops = TRUE,
    multiple = TRUE
  )
  expect_vcount(g_fit, 10)
  expect_ecount(g_fit, 30)
  expect_true(is_directed(g_fit))

  igraph_local_seed(1)
  lifecycle::expect_deprecated(
    g_legacy <- sample_fitness(20, rep(1, 10), NULL, TRUE)
  )
  igraph_local_seed(1)
  expect_identical_graphs(
    g_legacy,
    sample_fitness(20, rep(1, 10), loops = TRUE)
  )
})

test_that("sample_fitness_pl() covers tail args by name and recovers positional calls", {
  igraph_local_seed(42)
  g_fpl <- sample_fitness_pl(
    50,
    100,
    exponent_out = 2.5,
    exponent_in = 2.2,
    loops = TRUE,
    multiple = TRUE,
    finite_size_correction = FALSE
  )
  expect_vcount(g_fpl, 50)
  expect_ecount(g_fpl, 100)
  expect_true(is_directed(g_fpl))

  igraph_local_seed(1)
  lifecycle::expect_deprecated(
    g_legacy <- sample_fitness_pl(50, 100, 2.5, -1, TRUE)
  )
  igraph_local_seed(1)
  expect_identical_graphs(
    g_legacy,
    sample_fitness_pl(50, 100, 2.5, -1, loops = TRUE)
  )
})

test_that("sample_forestfire() covers tail args by name and recovers positional calls", {
  igraph_local_seed(42)
  fire <- sample_forestfire(
    30,
    fw_prob = 0.2,
    bw_factor = 0.5,
    ambs = 2,
    directed = FALSE
  )
  expect_vcount(fire, 30)
  expect_ecount(fire, 75)
  expect_false(is_directed(fire))

  igraph_local_seed(1)
  lifecycle::expect_deprecated(fire_legacy <- sample_forestfire(30, 0.2, 0.5))
  igraph_local_seed(1)
  expect_identical_graphs(
    fire_legacy,
    sample_forestfire(30, 0.2, bw_factor = 0.5)
  )
})

test_that("sample_correlated_gnp() recovers positional p", {
  igraph_local_seed(42)
  base_graph <- sample_gnp(10, 0.3)
  igraph_local_seed(1)
  lifecycle::expect_deprecated(
    g_legacy <- sample_correlated_gnp(base_graph, 0.8, 0.3)
  )
  igraph_local_seed(1)
  expect_identical_graphs(
    g_legacy,
    sample_correlated_gnp(base_graph, 0.8, p = 0.3)
  )
})

# ---- nodes -> n rename ------------------------------------------------

test_that("sample_grg(nodes = ) is deprecated but still works", {
  rlang::local_options(lifecycle_verbosity = "warning")
  igraph_local_seed(42)
  expected <- sample_grg(n = 10, radius = 1)
  igraph_local_seed(42)
  expect_snapshot_igraph(
    g <- sample_grg(nodes = 10, radius = 1)
  )
  expect_identical_graphs(g, expected)
})

test_that("sample_grg() rejects `n` supplied both directly and as `nodes`", {
  rlang::local_options(lifecycle_verbosity = "warning")
  expect_snapshot(
    sample_grg(n = 10, radius = 1, nodes = 10),
    error = TRUE
  )
})

test_that("sample_grg(nodes = ) keeps the old order for positional values", {
  # A call naming `nodes` was written against the old signature
  # sample_grg(nodes, radius, torus, coords): a positional value fills the
  # next old slot, not `n`.
  rlang::local_options(lifecycle_verbosity = "warning")
  igraph_local_seed(1)
  expected <- sample_grg(10, 0.5, torus = TRUE)
  igraph_local_seed(1)
  expect_snapshot_igraph(g <- sample_grg(nodes = 10, 0.5, TRUE))
  expect_identical_graphs(g, expected)
})

test_that("sample_pref(nodes = ) and sample_forestfire(nodes = ) are deprecated but still work", {
  igraph_local_seed(1)
  lifecycle::expect_deprecated(
    g_pref_legacy <- sample_pref(nodes = 20, types = 2)
  )
  igraph_local_seed(1)
  expect_identical_graphs(g_pref_legacy, sample_pref(n = 20, types = 2))

  igraph_local_seed(1)
  lifecycle::expect_deprecated(
    g_fire_legacy <- sample_forestfire(nodes = 30, fw_prob = 0.2)
  )
  igraph_local_seed(1)
  expect_identical_graphs(
    g_fire_legacy,
    sample_forestfire(n = 30, fw_prob = 0.2)
  )
})

test_that("snake_case renames in the games recover the legacy dotted names", {
  pm <- matrix(c(0.5, 0.1, 0.1, 0.5), 2)
  sample_spec <- function(spec) function(...) sample_(spec(...))
  # `directed` goes outside the dots: forwarded through `...`, a named tail
  # argument next to a head rename is misread as positional by the generated
  # recovery block.
  sample_spec_directed <- function(spec) {
    function(...) sample_(spec(..., directed = TRUE))
  }
  cases <- list(
    list(
      sample_asym_pref,
      list(10, 2),
      "type.dist.matrix",
      "type_dist_matrix",
      matrix(1, 2, 2)
    ),
    list(sample_asym_pref, list(10, 2), "pref.matrix", "pref_matrix", pm),
    list(sample_spec(asym_pref), list(10, 2), "pref.matrix", "pref_matrix", pm),
    list(
      sample_chung_lu,
      list(c(2, 2, 2, 2)),
      "in.weights",
      "in_weights",
      c(2, 2, 2, 2)
    ),
    list(sample_chung_lu, list(), "out.weights", "out_weights", c(2, 2, 2, 2)),
    list(
      sample_spec(chung_lu),
      list(),
      "out.weights",
      "out_weights",
      c(2, 2, 2, 2)
    ),
    list(
      sample_spec(chung_lu),
      list(c(2, 2, 2, 2)),
      "in.weights",
      "in_weights",
      c(2, 2, 2, 2)
    ),
    list(
      sample_pa,
      list(10, directed = TRUE),
      "out.seq",
      "out_seq",
      rep(1, 10)
    ),
    list(sample_pa, list(10, directed = TRUE), "out.pref", "out_pref", TRUE),
    list(sample_pa, list(10, directed = TRUE), "zero.appeal", "zero_appeal", 2),
    list(
      sample_pa,
      list(10, directed = TRUE),
      "start.graph",
      "start_graph",
      make_ring(3, directed = TRUE)
    ),
    list(sample_pa, list(10, directed = TRUE), "out.dist", "out_dist", c(0, 1)),
    list(
      sample_spec(pa),
      list(10, directed = TRUE),
      "zero.appeal",
      "zero_appeal",
      2
    ),
    list(
      sample_pa_age,
      list(20, 1, 0, directed = TRUE),
      "aging.bin",
      "aging_bin",
      10
    ),
    list(
      sample_pa_age,
      list(20, 1, 0, directed = TRUE),
      "out.pref",
      "out_pref",
      TRUE
    ),
    list(
      sample_pa_age,
      list(20, 1, 0, directed = TRUE),
      "zero.deg.appeal",
      "zero_deg_appeal",
      2
    ),
    list(
      sample_pa_age,
      list(20, 1, 0, directed = TRUE),
      "zero.age.appeal",
      "zero_age_appeal",
      1
    ),
    list(
      sample_pa_age,
      list(20, 1, 0, directed = TRUE),
      "deg.coef",
      "deg_coef",
      2
    ),
    list(
      sample_pa_age,
      list(20, 1, 0, directed = TRUE),
      "age.coef",
      "age_coef",
      2
    ),
    list(
      sample_pa_age,
      list(20, 1, 0, directed = TRUE),
      "time.window",
      "time_window",
      5
    ),
    list(
      sample_pa_age,
      list(20, aging_exp = 0, directed = TRUE),
      "pa.exp",
      "pa_exp",
      1
    ),
    list(
      sample_pa_age,
      list(20, pa_exp = 1, directed = TRUE),
      "aging.exp",
      "aging_exp",
      0
    ),
    list(
      sample_spec(pa_age),
      list(20, 1, 0, directed = TRUE),
      "aging.bin",
      "aging_bin",
      10
    ),
    list(
      sample_spec_directed(pa_age),
      list(20, aging_exp = 0),
      "pa.exp",
      "pa_exp",
      1
    ),
    list(
      sample_spec_directed(pa_age),
      list(20, pa_exp = 1),
      "aging.exp",
      "aging_exp",
      0
    ),
    list(sample_pref, list(20, 2), "pref.matrix", "pref_matrix", pm),
    list(sample_pref, list(20, 2), "type.dist", "type_dist", c(1, 3)),
    list(
      sample_pref,
      list(20, 2, type_dist = c(10, 10)),
      "fixed.sizes",
      "fixed_sizes",
      TRUE
    ),
    list(sample_spec(pref), list(20, 2), "pref.matrix", "pref_matrix", pm),
    list(
      sample_sbm,
      list(20, block_sizes = c(10, 10)),
      "pref.matrix",
      "pref_matrix",
      pm
    ),
    list(sample_sbm, list(20, pm), "block.sizes", "block_sizes", c(10, 10)),
    list(
      sample_spec(sbm),
      list(20, pm),
      "block.sizes",
      "block_sizes",
      c(10, 10)
    ),
    list(
      sample_spec(sbm),
      list(20, block_sizes = c(10, 10)),
      "pref.matrix",
      "pref_matrix",
      pm
    ),
    list(sample_traits, list(20, 2, 2), "type.dist", "type_dist", c(1, 3)),
    list(sample_traits, list(20, 2, 2), "pref.matrix", "pref_matrix", pm),
    list(sample_spec(traits), list(20, 2, 2), "pref.matrix", "pref_matrix", pm),
    list(
      sample_traits_callaway,
      list(20, 2),
      "edge.per.step",
      "edge_per_step",
      2
    ),
    list(
      sample_traits_callaway,
      list(20, 2),
      "type.dist",
      "type_dist",
      c(1, 3)
    ),
    list(sample_traits_callaway, list(20, 2), "pref.matrix", "pref_matrix", pm),
    list(
      sample_spec(traits_callaway),
      list(20, 2),
      "pref.matrix",
      "pref_matrix",
      pm
    ),
    list(
      sample_correlated_gnp,
      list(corr = 0.5),
      "old.graph",
      "old_graph",
      make_ring(10)
    ),
    list(sample_degseq, list(), "out.deg", "out_deg", c(2, 2, 2, 2)),
    list(sample_degseq, list(c(1, 1, 1, 1)), "in.deg", "in_deg", c(1, 1, 1, 1)),
    list(sample_fitness, list(fitness_out = 4:1), "no.of.edges", "n_edges", 3),
    list(sample_fitness, list(3), "fitness.out", "fitness_out", 4:1),
    list(sample_fitness, list(3, 4:1), "fitness.in", "fitness_in", 1:4),
    list(
      sample_fitness_pl,
      list(n_edges = 15, exponent_out = 2.5),
      "no.of.nodes",
      "n",
      20
    ),
    list(
      sample_fitness_pl,
      list(20, exponent_out = 2.5),
      "no.of.edges",
      "n_edges",
      15
    ),
    list(sample_fitness_pl, list(20, 15), "exponent.out", "exponent_out", 2.5),
    list(
      sample_fitness_pl,
      list(20, 15, 2.5),
      "exponent.in",
      "exponent_in",
      2.5
    ),
    list(
      sample_fitness_pl,
      list(20, 15, 2.5),
      "finite.size.correction",
      "finite_size_correction",
      FALSE
    ),
    list(
      sample_forestfire,
      list(20, bw_factor = 0.3),
      "fw.prob",
      "fw_prob",
      0.3
    ),
    list(sample_forestfire, list(20, 0.3), "bw.factor", "bw_factor", 0.3),
    list(
      sample_islands,
      list(islands_size = 5, islands_pin = 0.5, n_inter = 1),
      "islands.n",
      "n_islands",
      3
    ),
    list(
      sample_islands,
      list(3, islands_pin = 0.5, n_inter = 1),
      "islands.size",
      "islands_size",
      5
    ),
    list(
      sample_islands,
      list(3, 5, n_inter = 1),
      "islands.pin",
      "islands_pin",
      0.5
    ),
    list(sample_islands, list(3, 5, 0.5), "n.inter", "n_inter", 1),
    list(sample_k_regular, list(k = 2), "no.of.nodes", "n", 10)
  )
  for (case in cases) {
    expect_legacy_arg(case[[1]], case[[2]], case[[3]], case[[4]], case[[5]])
  }
})

test_that("sample_degseq(method = ) is renamed to `algorithm`", {
  expect_legacy_arg(
    sample_degseq,
    list(rep(2, 10)),
    "method",
    "algorithm",
    "vl"
  )
  expect_legacy_arg(
    function(...) sample_(degseq(...)),
    list(rep(2, 10)),
    "method",
    "algorithm",
    "vl"
  )
})

test_that("the remaining generators and spec twins accept `nodes = ` with a deprecation", {
  rlang::local_options(lifecycle_verbosity = "warning")

  graph_cases <- list(
    list(
      quote(sample_asym_pref(nodes = 20, types = 2)),
      quote(sample_asym_pref(n = 20, types = 2))
    ),
    list(
      quote(sample_(grg(nodes = 20, radius = 0.3))),
      quote(sample_(grg(n = 20, radius = 0.3)))
    ),
    list(
      quote(sample_(pref(nodes = 20, types = 2))),
      quote(sample_(pref(n = 20, types = 2)))
    ),
    list(
      quote(sample_(asym_pref(nodes = 20, types = 2))),
      quote(sample_(asym_pref(n = 20, types = 2)))
    )
  )
  for (case in graph_cases) {
    lifecycle::expect_deprecated(
      g_legacy <- igraph_with_seed(1, eval(case[[1]]))
    )
    expect_identical_graphs(g_legacy, igraph_with_seed(1, eval(case[[2]])))
  }

  # The traits generators store the vertex types as a vertex attribute.
  list_cases <- list(
    list(
      quote(sample_traits(nodes = 20, types = 2, k = 2)),
      quote(sample_traits(n = 20, types = 2, k = 2))
    ),
    list(
      quote(sample_(traits(nodes = 20, types = 2, k = 2))),
      quote(sample_(traits(n = 20, types = 2, k = 2)))
    ),
    list(
      quote(sample_traits_callaway(nodes = 20, types = 2)),
      quote(sample_traits_callaway(n = 20, types = 2))
    ),
    list(
      quote(sample_(traits_callaway(nodes = 20, types = 2))),
      quote(sample_(traits_callaway(n = 20, types = 2)))
    )
  )
  for (case in list_cases) {
    lifecycle::expect_deprecated(
      res_legacy <- igraph_with_seed(1, eval(case[[1]]))
    )
    res <- igraph_with_seed(1, eval(case[[2]]))
    expect_identical_graphs(res_legacy, res)
    expect_identical(V(res_legacy)$type, V(res)$type)
  }
})

test_that("sample_islands() random stream for a fixed seed", {
  # Pins the random numbers the C core draws for this generator.
  # upstream igraph@0f194d1de: RNG_BEGIN()/RNG_END() are gone, and the nested
  # pair inside this call no longer replays numbers it already drew.
  igraph_local_seed(42)
  g <- sample_islands(2, 3, 0.5, 1)
  expect_equal(
    as_edgelist(g),
    rbind(c(1, 3), c(2, 3), c(2, 6), c(4, 5))
  )
})

test_that("sample_pa() rejects a start_graph that is not a graph", {
  expect_snapshot(sample_pa(10, start_graph = 1), error = TRUE)
})

test_that("sample_last_cit() resolves `agebins` and `pref` defaults (#1676)", {
  igraph_local_seed(42)

  # Defaults work for small graphs: one age bin.
  g_small <- sample_last_cit(100)
  expect_vcount(g_small, 100)
  expect_equal(g_small$agebins, 1)

  # `agebins` follows the length of `pref`.
  g_pref <- sample_last_cit(100, pref = (1:4)^-3)
  expect_equal(g_pref$agebins, 3)

  # Results are unchanged where the old default `n / 7100` was valid.
  expect_equal(sample_last_cit(14200)$agebins, 2)

  # The spec twin resolves the same way.
  expect_vcount(sample_(last_cit(100)), 100)
})

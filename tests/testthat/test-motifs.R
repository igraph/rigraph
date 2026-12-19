test_that("count_motifs works", {
  igraph_local_seed(123)

  gnp <- sample_gnp(10000, 4 / 10000, directed = TRUE)

  mno <- count_motifs(gnp)

  mno0 <- count_motifs(gnp, cut_prob = c(1 / 3, 0, 0))
  mno1 <- count_motifs(gnp, cut_prob = c(0, 0, 1 / 3))
  mno2 <- count_motifs(gnp, cut_prob = c(0, 1 / 3, 0))
  expect_equal(
    c(mno0 / mno, mno1 / mno, mno2 / mno),
    c(0.674541153079009, 0.666138135417257, 0.665968250372803)
  )

  mno3 <- count_motifs(gnp, cut_prob = c(0, 1 / 3, 1 / 3))
  mno4 <- count_motifs(gnp, cut_prob = c(1 / 3, 0, 1 / 3))
  mno5 <- count_motifs(gnp, cut_prob = c(1 / 3, 1 / 3, 0))
  expect_equal(
    c(mno3 / mno, mno4 / mno, mno5 / mno),
    c(0.441707407617142, 0.445633639755617, 0.440527650363994)
  )
})

test_that("motifs works", {
  igraph_local_seed(123)
  gnp <- sample_gnp(10000, 4 / 10000, directed = TRUE)

  m <- motifs(gnp)

  m0 <- motifs(gnp, cut_prob = c(1 / 3, 0, 0))
  m1 <- motifs(gnp, cut_prob = c(0, 1 / 3, 0))
  m2 <- motifs(gnp, cut_prob = c(0, 0, 1 / 3))
  expect_equal(
    m0 / m,
    c(
      NA,
      NA,
      0.672381747145621,
      NA,
      0.674984795380304,
      0.63265306122449,
      0.675738567381627,
      0.698630136986301,
      NaN,
      0.784615384615385,
      NaN,
      0.608695652173913,
      NaN,
      NaN,
      NaN,
      NaN
    )
  )
  expect_equal(
    m1 / m,
    c(
      NA,
      NA,
      0.66650229488298,
      NA,
      0.666263300123518,
      0.63265306122449,
      0.66845406717928,
      0.671232876712329,
      NaN,
      0.6,
      NaN,
      0.695652173913043,
      NaN,
      NaN,
      NaN,
      NaN
    )
  )
  expect_equal(
    m2 / m,
    c(
      NA,
      NA,
      0.663265435142687,
      NA,
      0.667442050021631,
      0.653061224489796,
      0.666278834479968,
      0.657534246575342,
      NaN,
      0.661538461538462,
      NaN,
      0.652173913043478,
      NaN,
      NaN,
      NaN,
      NaN
    )
  )

  m3 <- motifs(gnp, cut_prob = c(0, 1 / 3, 1 / 3))
  m4 <- motifs(gnp, cut_prob = c(1 / 3, 1 / 3, 0))
  m5 <- motifs(gnp, cut_prob = c(1 / 3, 1 / 3, 0))
  expect_equal(
    m3 / m,
    c(
      NA,
      NA,
      0.439062322193984,
      NA,
      0.441742794264253,
      0.408163265306122,
      0.44431657223796,
      0.438356164383562,
      NaN,
      0.415384615384615,
      NaN,
      0.478260869565217,
      NaN,
      NaN,
      NaN,
      NaN
    )
  )

  expect_equal(
    m4 / m,
    c(NA, NA, 0.439770385262173, NA, 0.441040560282398, 0.224489795918367, 0.438752023472278, 0.534246575342466, NaN, 0.430769230769231, NaN, 0.391304347826087, NaN, NaN, NaN, NaN)
  )

  expect_equal(
    m5 / m,
    c(NA, NA, 0.444436015122204, NA, 0.445736750036052, 0.489795918367347, 0.445353601780656, 0.575342465753425, NaN, 0.415384615384615, NaN, 0.347826086956522, NaN, NaN, NaN, NaN)
  )
})

test_that("sample_motifs works", {
  igraph_local_seed(20041103)

  g <- make_graph(~ A - B - C - A - D - E - F - D - C - F)
  n <- vcount(g)

  motif_count <- sample_motifs(g)
  expect_true(0 <= motif_count && motif_count <= n * (n - 1) * (n - 2) / 6)

  motif_count_letters <- sample_motifs(g, sample = c("C", "D", "E", "F"))
  expect_true(
    0 <= motif_count_letters && motif_count_letters <= n * (n - 1) * (n - 2) / 6
  )

  motif_count_all <- sample_motifs(g, sample = V(g))
  expect_true(
    0 <= motif_count_all && motif_count_all <= n * (n - 1) * (n - 2) / 6
  )
})

test_that("dyad_census works", {
  g1 <- make_ring(10)
  expect_warning(dc1 <- dyad_census(g1), "directed")
  expect_equal(dc1, list(mut = 10, asym = 0, null = 35))

  g2 <- make_ring(10, directed = TRUE, mutual = TRUE)
  dc2 <- dyad_census(g2)
  expect_equal(dc2, list(mut = 10, asym = 0, null = 35))

  g3 <- make_ring(10, directed = TRUE, mutual = FALSE)
  dc3 <- dyad_census(g3)
  expect_equal(dc3, list(mut = 0, asym = 10, null = 35))
})

test_that("dyad_census works with celegansneural", {
  ce <- simplify(read_graph(gzfile("celegansneural.gml.gz"), format = "gml"))
  dc <- dyad_census(ce)

  expect_equal(dc, list(mut = 197, asym = 1951, null = 41808))
  expect_equal(sum(which_mutual(ce)), dc$mut * 2)
  expect_equal(
    ecount(as_undirected(ce, mode = "collapse")) - dc$mut,
    dc$asym
  )
  expect_equal(sum(unlist(dc)), vcount(ce) * (vcount(ce) - 1) / 2)
})

test_that("motifs with callback works", {
  igraph_local_seed(123)

  g <- make_graph(~ A - B - C - A - D - E - F - D - C - F)

  # Count motifs using callback
  count <- 0
  isoclasses <- integer(0)

  motifs(g, 3, callback = function(vids, isoclass) {
    count <<- count + 1
    isoclasses <<- c(isoclasses, isoclass)
    FALSE # continue search
  })

  expect_true(count > 0)
  expect_true(all(isoclasses >= 1))
  expect_true(all(isoclasses <= 16)) # max isoclass for size 3
})

test_that("motifs with callback can stop early", {
  igraph_local_seed(123)

  g <- make_graph(~ A - B - C - A - D - E - F - D - C - F)

  # Stop after finding 3 motifs
  count <- 0

  motifs(g, 3, callback = function(vids, isoclass) {
    count <<- count + 1
    if (count >= 3) {
      TRUE # stop after 3 motifs
    } else {
      FALSE # continue
    }
  })

  expect_equal(count, 3)
})


test_that("motifs with callback receives correct arguments", {
  igraph_local_seed(123)

  g <- make_graph(~ A - B - C - A)

  # Check argument types
  motifs(g, 3, callback = function(vids, isoclass) {
    expect_type(vids, "integer")
    expect_length(vids, 3)
    expect_type(isoclass, "integer")
    expect_length(isoclass, 1)
    TRUE # stop after first motif
  })
})

test_that("motifs with callback handles errors in callback", {
  igraph_local_seed(123)

  g <- make_graph(~ A - B - C - A - D - E - F - D - C - F)

  # Callback that throws an error
  expect_error(
    motifs(g, 3, callback = function(vids, isoclass) {
      stop("Intentional error in callback")
    }),
    "Error in R callback function"
  )
})

test_that("motifs with callback output matches expected", {
  igraph_local_seed(42)

  g <- make_graph(~ A - B - C - A - D - E - F - D - C - F)

  # Collect motif information
  motif_data <- list()
  motifs(g, 3, callback = function(vids, isoclass) {
    motif_data[[length(motif_data) + 1]] <<- list(
      vids = vids,
      isoclass = isoclass
    )
    FALSE # Continue
  })

  # Snapshot test for motif structure
  expect_snapshot({
    cat("Number of motifs found:", length(motif_data), "\n")
    motif_data[1:2]
  })
})

test_that("motifs with callback respects cut.prob", {
  igraph_local_seed(123)

  g <- make_graph(~ A - B - C - A - D - E - F - D - C - F)

  count_no_cut <- 0
  motifs(g, 3, callback = function(vids, isoclass) {
    count_no_cut <<- count_no_cut + 1
    FALSE # continue
  })

  # An all-zero cut probability vector visits every motif.
  count_zero_cut <- 0
  motifs(g, 3, cut.prob = c(0, 0, 0), callback = function(vids, isoclass) {
    count_zero_cut <<- count_zero_cut + 1
    FALSE # continue
  })
  expect_identical(count_zero_cut, count_no_cut)

  # Positive cut probabilities can only reduce the number of visits.
  count_with_cut <- 0
  motifs(g, 3, cut.prob = c(0.5, 0, 0), callback = function(vids, isoclass) {
    count_with_cut <<- count_with_cut + 1
    FALSE # continue
  })
  expect_lte(count_with_cut, count_no_cut)
})

test_that("motifs_randesu_callback_closure_impl agrees with motifs()", {
  g <- make_graph(~ A - B - C - A - D - E - F - D - C - F)

  # Call the generated impl directly with the full argument set.
  # With an all-zero cut probability vector the search is exhaustive,
  # so the result is deterministic.
  impl_isoclasses <- integer(0)
  res <- motifs_randesu_callback_closure_impl(
    graph = g,
    size = 3,
    cut_prob = c(0, 0, 0),
    callback = function(vids, isoclass) {
      impl_isoclasses <<- c(impl_isoclasses, isoclass)
      FALSE # continue
    }
  )
  expect_null(res)

  # The callback visits every connected triple.
  expect_length(impl_isoclasses, count_motifs(g, 3))

  # The isomorphism-class tallies agree with the counts from motifs().
  counts <- motifs(g, 3)
  tallies <- tabulate(impl_isoclasses, nbins = length(counts))
  expect_identical(tallies, c(0L, 0L, 8L, 4L))
  expect_identical(tallies[!is.na(counts)], as.integer(counts[!is.na(counts)]))

  # The exported wrapper reports the same motifs in the same order.
  wrapper_isoclasses <- integer(0)
  motifs(g, 3, cut.prob = c(0, 0, 0), callback = function(vids, isoclass) {
    wrapper_isoclasses <<- c(wrapper_isoclasses, isoclass)
    FALSE # continue
  })
  expect_identical(wrapper_isoclasses, impl_isoclasses)
})

# ---- ellipsis migration: argument coverage ----------------------------

test_that("motifs() recovers legacy positional arguments", {
  # `cut.prob` and `callback` are exercised by name above.
  g <- make_graph(~ A - B - C - A - D - E - F - D - C - F)

  # An all-zero cut probability vector matches the default of no cuts.
  lifecycle::expect_deprecated(
    res <- motifs(g, 3, rep(0, 3))
  )
  expect_identical(res, motifs(g, 3, cut_prob = rep(0, 3)))
  expect_identical(res, motifs(g, 3))
})

test_that("count_motifs() recovers legacy positional arguments", {
  # `cut.prob` is exercised by name above.
  g <- make_graph(~ A - B - C - A - D - E - F - D - C - F)

  # Cutting the search with probability one at every level
  # deterministically drops all motifs.
  lifecycle::expect_deprecated(
    res <- count_motifs(g, 3, c(1, 1, 1))
  )
  expect_identical(res, count_motifs(g, 3, cut_prob = c(1, 1, 1)))
  expect_equal(res, 0)
  expect_equal(count_motifs(g, size = 3), 12)
})

test_that("sample_motifs() covers cut.prob and sample.size", {
  # `sample` is exercised by name above.
  g <- make_graph(~ A - B - C - A - D - E - F - D - C - F)

  # Starting the search from every vertex makes the estimate exact.
  igraph_with_seed(42, {
    res <- sample_motifs(
      g,
      size = 3,
      cut_prob = rep(0, 3),
      sample_size = vcount(g)
    )
  })
  expect_equal(res, count_motifs(g, size = 3))

  # Legacy positional `cut.prob` and `sample.size` are recovered
  # with a deprecation warning.
  igraph_with_seed(42, {
    lifecycle::expect_deprecated(
      res_legacy <- sample_motifs(g, 3, rep(0, 3), vcount(g))
    )
  })
  expect_identical(res_legacy, res)
})

test_that("snake_case renames in the motif functions recover the legacy dotted names", {
  g <- make_graph("Zachary")
  expect_legacy_arg(motifs, list(g, 3), "cut.prob", "cut_prob", c(0, 0, 0.5))
  expect_legacy_arg(
    count_motifs,
    list(g, 3),
    "cut.prob",
    "cut_prob",
    c(0, 0, 0.5)
  )
  expect_legacy_arg(
    sample_motifs,
    list(g, 3),
    "cut.prob",
    "cut_prob",
    c(0, 0, 0.5)
  )
  expect_legacy_arg(sample_motifs, list(g, 3), "sample.size", "sample_size", 5)
})

test_that("count_motifs() and sample_motifs() check the length of cut_prob", {
  g <- make_ring(5)
  expect_snapshot(count_motifs(g, 3, cut_prob = c(0, 0)), error = TRUE)
  expect_snapshot(sample_motifs(g, 3, cut_prob = c(0, 0)), error = TRUE)
})

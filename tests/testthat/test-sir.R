test_that("SIR works", {
  igraph_local_seed(20231029)

  g <- sample_gnm(50, 50)
  res <- sir(g, beta = 5, gamma = 1, n_sim = 10)
  expect_length(res, 10)

  expect_length(unique(lengths(res[[1]])), 1)
  expect_true(all(diff(res[[1]]$times) > 0))
  expect_true(all(res[[1]]$NS >= 0))
  expect_true(all(res[[1]]$NI >= 0))
  expect_true(all(res[[1]]$NR >= 0))
  expect_true(all(diff(res[[1]]$NS) <= 0))
  expect_true(all(diff(res[[1]]$NR) >= 0))
  expect_true(all(res[[1]]$NS + res[[1]]$NI + res[[1]]$NR == 50))

  expect_length(unique(lengths(res[[2]])), 1)
  expect_true(all(diff(res[[2]]$times) > 0))
  expect_true(all(res[[2]]$NS >= 0))
  expect_true(all(res[[2]]$NI >= 0))
  expect_true(all(res[[2]]$NR >= 0))
  expect_true(all(diff(res[[2]]$NS) <= 0))
  expect_true(all(diff(res[[2]]$NR) >= 0))
  expect_true(all(res[[2]]$NS + res[[2]]$NI + res[[2]]$NR == 50))

  expect_length(unique(lengths(res[[3]])), 1)
  expect_true(all(diff(res[[3]]$times) > 0))
  expect_true(all(res[[3]]$NS >= 0))
  expect_true(all(res[[3]]$NI >= 0))
  expect_true(all(res[[3]]$NR >= 0))
  expect_true(all(diff(res[[3]]$NS) <= 0))
  expect_true(all(diff(res[[3]]$NR) >= 0))
  expect_true(all(res[[3]]$NS + res[[3]]$NI + res[[3]]$NR == 50))

  expect_length(unique(lengths(res[[4]])), 1)
  expect_true(all(diff(res[[4]]$times) > 0))
  expect_true(all(res[[4]]$NS >= 0))
  expect_true(all(res[[4]]$NI >= 0))
  expect_true(all(res[[4]]$NR >= 0))
  expect_true(all(diff(res[[4]]$NS) <= 0))
  expect_true(all(diff(res[[4]]$NR) >= 0))
  expect_true(all(res[[4]]$NS + res[[4]]$NI + res[[4]]$NR == 50))

  expect_length(unique(lengths(res[[5]])), 1)
  expect_true(all(diff(res[[5]]$times) > 0))
  expect_true(all(res[[5]]$NS >= 0))
  expect_true(all(res[[5]]$NI >= 0))
  expect_true(all(res[[5]]$NR >= 0))
  expect_true(all(diff(res[[5]]$NS) <= 0))
  expect_true(all(diff(res[[5]]$NR) >= 0))
  expect_true(all(res[[5]]$NS + res[[5]]$NI + res[[5]]$NR == 50))

  expect_length(unique(lengths(res[[6]])), 1)
  expect_true(all(diff(res[[6]]$times) > 0))
  expect_true(all(res[[6]]$NS >= 0))
  expect_true(all(res[[6]]$NI >= 0))
  expect_true(all(res[[6]]$NR >= 0))
  expect_true(all(diff(res[[6]]$NS) <= 0))
  expect_true(all(diff(res[[6]]$NR) >= 0))
  expect_true(all(res[[6]]$NS + res[[6]]$NI + res[[6]]$NR == 50))

  expect_length(unique(lengths(res[[7]])), 1)
  expect_true(all(diff(res[[7]]$times) > 0))
  expect_true(all(res[[7]]$NS >= 0))
  expect_true(all(res[[7]]$NI >= 0))
  expect_true(all(res[[7]]$NR >= 0))
  expect_true(all(diff(res[[7]]$NS) <= 0))
  expect_true(all(diff(res[[7]]$NR) >= 0))
  expect_true(all(res[[7]]$NS + res[[7]]$NI + res[[7]]$NR == 50))

  expect_length(unique(lengths(res[[8]])), 1)
  expect_true(all(diff(res[[8]]$times) > 0))
  expect_true(all(res[[8]]$NS >= 0))
  expect_true(all(res[[8]]$NI >= 0))
  expect_true(all(res[[8]]$NR >= 0))
  expect_true(all(diff(res[[8]]$NS) <= 0))
  expect_true(all(diff(res[[8]]$NR) >= 0))
  expect_true(all(res[[8]]$NS + res[[8]]$NI + res[[8]]$NR == 50))

  expect_length(unique(lengths(res[[9]])), 1)
  expect_true(all(diff(res[[9]]$times) > 0))
  expect_true(all(res[[9]]$NS >= 0))
  expect_true(all(res[[9]]$NI >= 0))
  expect_true(all(res[[9]]$NR >= 0))
  expect_true(all(diff(res[[9]]$NS) <= 0))
  expect_true(all(diff(res[[9]]$NR) >= 0))
  expect_true(all(res[[9]]$NS + res[[9]]$NI + res[[9]]$NR == 50))

  expect_length(unique(lengths(res[[10]])), 1)
  expect_true(all(diff(res[[10]]$times) > 0))
  expect_true(all(res[[10]]$NS >= 0))
  expect_true(all(res[[10]]$NI >= 0))
  expect_true(all(res[[10]]$NR >= 0))
  expect_true(all(diff(res[[10]]$NS) <= 0))
  expect_true(all(diff(res[[10]]$NR) >= 0))
  expect_true(all(res[[10]]$NS + res[[10]]$NI + res[[10]]$NR == 50))
})

# ---- ellipsis migration: argument coverage ----------------------------------

test_that("sir() covers `no.sim` and the `beta` infection rate", {
  igraph_local_seed(1)
  g <- sample_gnm(60, 120)
  # `no.sim` is the sole tail argument and fixes the number of runs.
  # `beta = 0` means no susceptible is ever infected, so every run ends with
  # just the single seed individual recovered and everyone else susceptible.
  res <- sir(g, beta = 0, gamma = 1, n_sim = 15)
  expect_s3_class(res, "sir")
  expect_length(res, 15)
  final_nr <- vapply(res, function(s) s$NR[length(s$NR)], double(1))
  final_ns <- vapply(res, function(s) s$NS[length(s$NS)], double(1))
  expect_true(all(final_nr == 1))
  expect_true(all(final_ns == vcount(g) - 1))
})

test_that("sir() recovers a legacy positional `no.sim`", {
  g <- sample_gnm(50, 50)
  igraph_local_seed(20231029)
  lifecycle::expect_deprecated(
    res_positional <- sir(g, 5, 1, 20)
  )
  igraph_local_seed(20231029)
  res_named <- sir(g, 5, 1, n_sim = 20)
  expect_identical(res_positional, res_named)
})

# ---- ellipsis migration: argument coverage ----------------------------------
# `time_bins()` lives in R/epi.R and dispatches through the `sir` method, so the
# migrated signature is exercised via `time_bins.sir()`.

test_that("time_bins() covers the `middle` tail argument", {
  igraph_local_seed(42)
  res <- sir(sample_gnm(50, 50), beta = 5, gamma = 1, n_sim = 20)
  middles <- time_bins(res, middle = TRUE)
  boundaries <- time_bins(res, middle = FALSE)
  # Middles are the midpoints between consecutive boundaries: one fewer value,
  # each lying strictly inside its bin.
  expect_length(middles, length(boundaries) - 1L)
  expect_true(all(
    middles > boundaries[-length(boundaries)] & middles < boundaries[-1]
  ))
})

test_that("time_bins() recovers a legacy positional `middle`", {
  igraph_local_seed(42)
  res <- sir(sample_gnm(50, 50), beta = 5, gamma = 1, n_sim = 20)
  lifecycle::expect_deprecated(
    boundaries <- time_bins(res, FALSE)
  )
  expect_identical(boundaries, time_bins(res, middle = FALSE))
})

test_that("sir(no.sim = ) is renamed to `n_sim`", {
  g <- make_ring(10)
  expect_legacy_arg(sir, list(g, beta = 1, gamma = 1), "no.sim", "n_sim", 2)
})

test_that("sir summaries work when the epidemic dies out at once", {
  igraph_local_seed(1)
  res <- sir(make_ring(10), beta = 0, gamma = 1, n_sim = 5)

  expect_length(time_bins(res, middle = FALSE), 2)
  med <- median(res)
  expect_named(med, c("NS", "NI", "NR"))
  expect_equal(as.vector(med$NS), 9)
  expect_length(quantile(res, "NI", prob = 0.5), 1)

  pdf(NULL)
  on.exit(dev.off(), add = TRUE)
  expect_no_error(plot(res))
})

test_that("time_bins() handles simulations whose events share one time", {
  res <- structure(
    list(list(times = 0, NS = 9, NI = 1, NR = 0)),
    class = "sir"
  )
  expect_equal(time_bins(res, middle = FALSE), c(-0.5, 0.5))
  expect_equal(time_bins(res), 0)
  expect_equal(as.vector(median(res)$NI), 1)
})

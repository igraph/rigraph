test_that("convex_hull works", {
  xy <- cbind(
    c(0, 1, 2, 3, 4, 0, 1, 2, 3, 1, 2),
    c(0, 0, 0, 0, 0, 1, 1, 1, 1, 2, 2)
  )
  vp <- convex_hull(xy)
  expect_equal(vp$resverts, c(1, 6, 10, 11, 5))
  expect_equal(vp$rescoords, xy[vp$resverts, ])
})

test_that("convex_hull uses 1-based indexing, #613", {
  igraph_local_seed(45)
  n <- 10
  xy <- cbind(runif(n), runif(n))
  vp <- convex_hull(xy)
  expect_equal(vp$resverts, c(8, 10, 7, 2, 1))
})

test_that("can create graphs when igraph is not attached", {
  # The subprocess is handed the package name, so that a flavor checks itself
  # rather than whichever `igraph` the library holds.
  g <- callr::r(
    function(pkg) asNamespace(pkg)$make_ring(3, directed = TRUE),
    list(pkg = get_package_name())
  )
  g2 <- make_ring(3, directed = TRUE)
  expect_identical(
    unclass(g)[-igraph_t_idx_env],
    unclass(g2)[-igraph_t_idx_env]
  )
})

test_that("running_mean works", {
  expect_equal(running_mean(1:10, 2), 2:10 - 0.5)
  expect_snapshot_igraph_error(
    running_mean(1:3, 4)
  )
})

test_that("R help contains guarantee on number of RNG bits", {
  skip_on_cran()

  # utils:::.getHelpFile
  get_help_file <- get(".getHelpFile", envir = asNamespace("utils"))
  text <- capture.output(tools::Rd2txt(get_help_file(help("Random"))))

  expect_true(any(grepl(
    "all give at least 30 varying bits",
    text,
    fixed = TRUE
  )))
})

test_that("serialization works", {
  g <- make_ring(3, directed = TRUE)
  gs <- unserialize(serialize(g, NULL))

  expect_identical(
    unclass(g)[-igraph_t_idx_env],
    unclass(gs)[-igraph_t_idx_env]
  )

  expect_snapshot({
    g
    gs
  })
})

test_that("restoring the native pointer of a corrupted graph errors cleanly, #829", {
  # Modify one field of the R representation and drop the native pointer,
  # so the next C call rebuilds the graph from the modified fields.
  corrupt_graph <- function(idx, value) {
    gx <- unclass(make_ring(3))
    if (!is.null(idx)) {
      gx[[idx]] <- value
    }
    env <- as.environment(as.list(gx[[igraph_t_idx_env]], all.names = TRUE))
    env$igraph <- NULL
    gx[[igraph_t_idx_env]] <- env
    structure(gx, class = "igraph")
  }

  # Intact fields restore fine.
  expect_equal(degree(corrupt_graph(NULL)), c(2, 2, 2))

  for (value in list(c(NaN, 1, 0), c(1e30, 1, 0), c(0.5, 1, 0), "a")) {
    expect_error(
      degree(corrupt_graph(igraph_t_idx_from, value)),
      "not representable as an integer|Expected numeric or integer vector"
    )
    expect_error(
      degree(corrupt_graph(igraph_t_idx_to, value)),
      "not representable as an integer|Expected numeric or integer vector"
    )
  }

  # Out-of-range vertex IDs are rejected by igraph_add_edges().
  for (value in list(c(1e12, 1, 0), c(-5, 1, 0), c(2^32 + 1, 1, 0))) {
    expect_error(
      degree(corrupt_graph(igraph_t_idx_from, value)),
      "Invalid vertex ID|Out-of-range vertex IDs"
    )
  }

  expect_error(
    degree(corrupt_graph(igraph_t_idx_to, c(1, 2))),
    "differ in length"
  )
  for (value in list(NaN, -1, 2.5, 1e30, c(3, 3), "3")) {
    expect_error(
      degree(corrupt_graph(igraph_t_idx_n, value)),
      "number of vertices must be a non-negative integer"
    )
  }
  for (value in list(NA, c(TRUE, FALSE), 1)) {
    expect_error(
      degree(corrupt_graph(igraph_t_idx_directed, value)),
      "directedness must be TRUE or FALSE"
    )
  }
})

# The old-format `karate_oldstyle` fixture (and its `karate_oldstyle_names`)
# used below live in helper-test-functions.R.

test_that("VS/ES require explicit conversion", {
  expect_snapshot_igraph_error({
    V(karate_oldstyle)
  })
})

test_that("VS/ES work with old data type", {
  karate2 <- upgrade_graph(karate_oldstyle)
  vs2 <- V(karate2)

  expect_length(vs2, 34)
  expect_equal(vs2$name, karate_oldstyle_names)
})

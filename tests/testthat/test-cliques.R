test_that("cliques() works", {
  igraph_local_seed(42)

  is_clique <- function(graph, vids) {
    s <- induced_subgraph(graph, vids)
    ecount(s) == vcount(s) * (vcount(s) - 1) / 2
  }

  gnp <- sample_gnp(100, 0.3)
  expect_equal(clique_num(gnp), 6)

  cl <- sapply(cliques(gnp, min = 6), is_clique, graph = gnp)
  lcl <- sapply(largest_cliques(gnp), is_clique, graph = gnp)
  expect_equal(cl, lcl)
  expect_equal(cl, rep(TRUE, 17))
  expect_equal(lcl, rep(TRUE, 17))

  ## To have a bit less maximal cliques, about 100-200 usually
  gnp100 <- sample_gnp(100, 0.03)
  expect_true(all(sapply(max_cliques(gnp100), is_clique, graph = gnp100)))
})

test_that("clique_size_counts() works", {
  g <- make_full_graph(5) %du% make_full_graph(3)

  expect_equal(clique_size_counts(g), c(8, 13, 11, 5, 1))
  expect_equal(clique_size_counts(g, min = 3), c(0, 0, 11, 5, 1))
  expect_equal(clique_size_counts(g, max = 4), c(8, 13, 11, 5))
  expect_equal(clique_size_counts(g, min = 2, max = 4), c(0, 13, 11, 5))

  expect_equal(clique_size_counts(g, maximal = TRUE), c(0, 0, 1, 0, 1))
  expect_equal(clique_size_counts(g, min = 3, maximal = TRUE), c(0, 0, 1, 0, 1))
  expect_equal(clique_size_counts(g, max = 4, maximal = TRUE), c(0, 0, 1))
  expect_equal(
    clique_size_counts(g, min = 2, max = 4, maximal = TRUE),
    c(0, 0, 1)
  )
})

test_that("weighted_cliques works", {
  g <- make_graph(~ A - B - C - A - D - E - F - G - H - D - F - H - E - G - D)
  weights <- c(5, 5, 5, 3, 3, 3, 3, 2)

  is_clique_weight <- function(graph, vids, min_weight) {
    s <- induced_subgraph(graph, vids)
    ecount(s) == vcount(s) * (vcount(s) - 1) / 2 &&
      sum(V(s)$weight) >= min_weight
  }

  expect_equal(
    lapply(largest_weighted_cliques(g, vertex_weights = weights), as.numeric),
    list(c(1, 2, 3))
  )

  V(g)$weight <- weights
  cl <- sapply(
    weighted_cliques(g, min_weight = 9),
    is_clique_weight,
    graph = g,
    min_weight = 9
  )
  expect_equal(cl, rep(TRUE, 14))

  karate <- make_graph("zachary")
  weights <- rep(1, vcount(karate))
  weights[c(1, 2, 3, 4, 14)] <- 3
  expect_equal(weighted_clique_num(karate, vertex_weights = weights), 15)

  V(karate)$weight <- weights * 2
  expect_equal(weighted_clique_num(karate), 30)
})

test_that("max_cliques() work", {
  igraph_local_seed(42)
  gnp <- sample_gnm(1000, 1000)
  full10 <- make_full_graph(10)
  for (i in 1:10) {
    gnp <- permute(gnp, sample(vcount(gnp)))
    gnp <- gnp %u% full10
  }
  gnp <- simplify(gnp)

  mysort <- function(x) {
    xl <- lengths(x)
    x <- lapply(x, sort)
    xc <- sapply(x, paste, collapse = "-")
    x[order(xl, xc)]
  }

  bk4 <- function(graph, min = 0, max = Inf) {
    Gamma <- function(v) {
      neighbors(graph, v)
    }

    bkpivot <- function(PX, R) {
      P <- if (PX$PE >= PX$PS) {
        PX$PX[PX$PS:PX$PE]
      } else {
        numeric()
      }
      X <- if (PX$XE >= PX$XS) {
        PX$PX[PX$XS:PX$XE]
      } else {
        numeric()
      }
      if (length(P) == 0 && length(X) == 0) {
        if (length(R) >= min && length(R) <= max) {
          list(R)
        } else {
          list()
        }
      } else if (length(P) != 0) {
        psize <- sapply(c(P, X), function(u) {
          length(intersect(P, Gamma(u)))
        })
        u <- c(P, X)[which.max(psize)]

        pres <- list()
        for (v in setdiff(P, Gamma(u))) {
          p0 <- if (PX$PS > 1) {
            PX$PX[1:(PX$PS - 1)]
          } else {
            numeric()
          }
          p1 <- setdiff(P, Gamma(v))
          p2 <- intersect(P, Gamma(v))
          x1 <- intersect(X, Gamma(v))
          x2 <- setdiff(X, Gamma(v))
          x0 <- if (PX$XE < length(PX$PX)) {
            PX$PX[(PX$XE + 1):length(PX$PX)]
          } else {
            numeric()
          }

          newPX <- list(
            PX = c(p0, p1, p2, x1, x2, x0),
            PS = length(p0) + length(p1) + 1,
            PE = length(p0) + length(p1) + length(p2),
            XS = length(p0) + length(p1) + length(p2) + 1,
            XE = length(p0) + length(p1) + length(p2) + length(x1)
          )

          pres <- c(pres, bkpivot(newPX, c(R, v)))

          vpos <- which(PX$PX == v)
          tmp <- PX$PX[PX$PE]
          PX$PX[PX$PE] <- v
          PX$PX[vpos] <- tmp
          PX$PE <- PX$PE - 1
          PX$XS <- PX$XS - 1
          P <- if (PX$PE >= PX$PS) {
            PX$PX[PX$PS:PX$PE]
          } else {
            numeric()
          }
          X <- if (PX$XE >= PX$XS) {
            PX$PX[PX$XS:PX$XE]
          } else {
            numeric()
          }
          if (anyDuplicated(PX$PX) > 0) {
            cli::cli_abort("foo2")
          }
        }
        pres
      }
    }

    res <- list()
    cord <- order(coreness(graph))
    for (v in seq_along(cord)) {
      if (v != length(cord)) {
        P <- intersect(Gamma(cord[v]), cord[(v + 1):length(cord)])
      } else {
        P <- numeric()
      }
      if (v != 1) {
        X <- intersect(Gamma(cord[v]), cord[1:(v - 1)])
      } else {
        X <- numeric()
      }
      PX <- list(
        PX = c(P, X),
        PS = 1,
        PE = length(P),
        XS = length(P) + 1,
        XE = length(P) + length(X)
      )
      res <- c(res, bkpivot(PX, cord[v]))
    }
    lapply(res, as.integer)
  }

  cl1 <- mysort(bk4(gnp, min = 3))
  cl2 <- mysort(unvs(max_cliques(gnp, min = 3)))

  expect_identical(cl1, cl2)
})

test_that("max_cliques() work for subsets", {
  igraph_local_seed(42)
  gnp <- sample_gnp(100, 0.5)

  mysort <- function(x) {
    xl <- lengths(x)
    x <- lapply(x, sort)
    xc <- sapply(x, paste, collapse = "-")
    x[order(xl, xc)]
  }

  cl1 <- mysort(unvs(max_cliques(gnp, min = 8)))

  c1 <- unvs(max_cliques(gnp, min = 8, subset = 1:13))
  c2 <- unvs(max_cliques(gnp, min = 8, subset = 14:100))
  cl2 <- mysort(c(c1, c2))

  expect_identical(cl1, cl2)
})

test_that("max_cliques() uses the correct subset when writing to a file", {
  g <- make_ring(5, circular = FALSE)
  V(g)$name <- letters[1:5]

  file <- withr::local_tempfile()
  # Vertex IDs in the file are zero-based.
  max_cliques(g, subset = 1, file = file)
  expect_setequal(scan(file, quiet = TRUE), c(0, 1))
  max_cliques(g, subset = "b", file = file)
  expect_setequal(scan(file, quiet = TRUE), c(1, 2))
  # Used to be out of range
  expect_no_error(max_cliques(g, subset = 5, file = file))
})

test_that("max_cliques() and count_max_cliques() signal C warnings themselves", {
  g <- make_ring(5, directed = TRUE)
  file <- withr::local_tempfile()

  expect_warning(max_cliques(g), "Edge directions are ignored")
  expect_warning(max_cliques(g, file = file), "Edge directions are ignored")
  expect_warning(count_max_cliques(g), "Edge directions are ignored")
})

test_that("count_max_cliques works", {
  igraph_local_seed(42)
  gnp <- sample_gnp(100, 0.5)

  cl1 <- count_max_cliques(gnp, min = 8)

  c1 <- count_max_cliques(gnp, min = 8, subset = 1:13)
  c2 <- count_max_cliques(gnp, min = 8, subset = 14:100)
  cl2 <- c1 + c2

  expect_identical(cl1, cl2)
})

test_that("ivs() works", {
  igraph_local_seed(42)
  gnp <- sample_gnp(50, 0.8)
  ivs <- ivs(gnp, min = ivs_size(gnp))
  edges_iv <- sapply(seq_along(ivs), function(x) {
    ecount(induced_subgraph(gnp, ivs[[x]]))
  })
  expect_equal(unique(edges_iv), 0)
})

test_that("ivs() works, cliques of complement", {
  igraph_local_seed(42)
  # 2385298846 https://github.com/igraph/rigraph/pull/1541#issuecomment-2385298846
  # that the independent vertex sets of G are
  # the same as the cliques of the complement of G (and vice versa)
  gnp <- sample_gnp(50, 0.8)
  ivs <- ivs(gnp, min = ivs_size(gnp)) %>% lapply(as.numeric)
  complement <- complementer(gnp)
  cliques <- cliques(complement, min = ivs_size(gnp)) %>% lapply(as.numeric)

  expect_equal(length(ivs), length(cliques))

  ivs_with_equivalent <- map_lgl(
    ivs,
    function(element, cliques) {
      any(map_lgl(cliques, function(x) identical(x, element)))
    },
    cliques = cliques
  )
  expect_length(ivs, sum(ivs_with_equivalent))

  cliques_with_equivalent <- map_lgl(
    cliques,
    function(element, ivs) any(map_lgl(ivs, function(x) identical(x, element))),
    ivs = ivs
  )
  expect_length(cliques, sum(cliques_with_equivalent))
})

test_that("largest_cliques() works", {
  adj <- matrix(1, nrow = 11, ncol = 11) - diag(11)
  g <- graph_from_adjacency_matrix(adj)
  expect_warning(
    lc <- largest_cliques(g),
    "Edge directions are ignored for maximal clique calculation"
  )
  expect_equal(lapply(unvs(lc), sort), list(1:11))
})

test_that("largest_ivs() works", {
  igraph_local_seed(42)
  g <- sample_gnp(50, 0.8)
  livs <- largest_ivs(g)
  expect_equal(
    unique(lengths(livs)),
    ivs_size(g)
  )

  ec <- sapply(seq_along(livs), function(x) {
    ecount(induced_subgraph(g, livs[[x]]))
  })
  expect_equal(unique(ec), 0)

  expect_length(ivs(g, min = length(livs[[1]]) + 1), 0)
})

test_that("largest_cliques works", {
  igraph_local_seed(42)
  g <- sample_gnp(50, 20 / 50)
  lc <- largest_cliques(g)
  expect_length(cliques(g, min = length(lc[[1]]) + 1), 0)

  lc_ring <- largest_cliques(make_ring(10))
  expect_equal(max(lengths(lc_ring)), 2)
})

test_that("is_clique works", {
  igraph_local_seed(42)

  g <- make_full_graph(5)
  expect_true(is_clique(g, V(g)))

  g <- sample_gnp(15, 0.5)
  max_cl <- max_cliques(g)
  all_are_cliques <- all(sapply(max_cl, function(x) is_clique(g, x)))
  expect_true(all_are_cliques)
})

test_that("is_ivs works", {
  igraph_local_seed(42)

  g <- make_full_bipartite_graph(5, 5)
  expect_true(is_ivs(g, V(g)[V(g)$type]))

  g <- sample_gnp(15, 0.5)
  max_ivs <- max_ivs(g)
  all_are_ivs <- all(sapply(max_ivs, function(x) is_ivs(g, x)))
  expect_true(all_are_ivs)
})

test_that("is_complete works", {
  g1 <- make_full_graph(5)
  expect_true(is_complete(g1))

  g2 <- make_full_graph(5, directed = TRUE)
  expect_true(is_complete(g1))

  g3 <- delete_edges(g2, 1)
  expect_false(is_complete(g3))

  g4 <- as_undirected(g3)
  expect_true(is_complete(g4))
})

# Tests for callback functions
test_that("cliques_callback works", {
  igraph_local_seed(123)

  g <- sample_gnp(20, 0.3)

  # Count cliques using callback
  count <- 0
  clique_sizes <- integer(0)

  cliques(g, min = 3, max = 4, callback = function(clique) {
    count <<- count + 1
    clique_sizes <<- c(clique_sizes, length(clique))
    TRUE # continue search
  })

  expect_true(count > 0)
  expect_true(all(clique_sizes >= 3))
  expect_true(all(clique_sizes <= 4))
})

test_that("cliques_callback can stop early", {
  igraph_local_seed(123)

  g <- sample_gnp(20, 0.3)

  # Stop after finding 5 cliques
  count <- 0

  cliques(g, min = 3, callback = function(clique) {
    count <<- count + 1
    if (count >= 5) {
      TRUE # stop after 5 cliques
    } else {
      FALSE # continue
    }
  })

  expect_equal(count, 5)
})

test_that("cliques_callback receives correct arguments", {
  g <- make_full_graph(4)

  # Check argument types
  cliques(g, min = 3, max = 4, callback = function(clique) {
    expect_type(clique, "integer")
    expect_true(length(clique) >= 3)
    expect_true(length(clique) <= 4)
    FALSE # stop after first clique
  })
})

test_that("cliques_callback handles errors in callback", {
  g <- make_full_graph(5)

  # Callback that throws an error
  expect_error(
    cliques(g, min = 3, callback = function(clique) {
      stop("Intentional error in callback")
    }),
    "Error in R callback function"
  )
})

test_that("max_cliques works with callback", {
  igraph_local_seed(123)

  g <- sample_gnp(15, 0.3)

  # Count maximal cliques using callback
  count <- 0
  clique_sizes <- integer(0)

  max_cliques(g, min = 3, callback = function(clique) {
    count <<- count + 1
    clique_sizes <<- c(clique_sizes, length(clique))
    TRUE # continue search
  })

  expect_true(count > 0)
  expect_true(all(clique_sizes >= 3))
})

test_that("max_cliques can stop early with callback", {
  igraph_local_seed(123)

  g <- sample_gnp(15, 0.3)

  # Stop after finding 3 maximal cliques
  count <- 0

  max_cliques(g, callback = function(clique) {
    count <<- count + 1
    if (count >= 3) {
      TRUE # stop after 3 cliques
    } else {
      FALSE # continue
    }
  })

  expect_equal(count, 3)
})

test_that("max_cliques handles errors in callback", {
  g <- make_full_graph(5)

  # Callback that throws an error
  expect_error(
    max_cliques(g, callback = function(clique) {
      stop("Intentional error in callback")
    }),
    "Error in R callback function"
  )
})

# ---- ellipsis migration: argument coverage ----------------------------

# Shared fixture: a triangle plus a disjoint edge.
# The `weight` vertex attribute favors the edge,
# an explicit weight vector can flip the result to the triangle.
make_weighted_clique_graph <- function() {
  g <- make_full_graph(3) %du% make_full_graph(2)
  V(g)$weight <- c(1, 1, 1, 4, 4)
  g
}

test_that("clique_size_counts() recovers legacy positional arguments", {
  # `min`, `max` and `maximal` are exercised by name above.
  g <- make_full_graph(5) %du% make_full_graph(3)
  lifecycle::expect_deprecated(
    res <- clique_size_counts(g, 3)
  )
  expect_identical(res, clique_size_counts(g, min = 3))
  expect_equal(res, c(0, 0, 11, 5, 1))
})

test_that("count_max_cliques() covers max and subset", {
  g <- make_full_graph(5) %du% make_full_graph(3)
  # Only the triangle {6, 7, 8} falls within the size bounds.
  expect_equal(count_max_cliques(g, min = 2, max = 4), 1)
  # `subset` restricts the starting vertices of the search,
  # so the counts over a vertex partition sum to the full count.
  expect_equal(
    count_max_cliques(g, min = 2, max = 4, subset = 1:5) +
      count_max_cliques(g, min = 2, max = 4, subset = 6:8),
    1
  )

  # Legacy positional `subset` is recovered with a deprecation warning.
  lifecycle::expect_deprecated(
    res <- count_max_cliques(g, 2, 4, 1:5)
  )
  expect_identical(res, count_max_cliques(g, min = 2, max = 4, subset = 1:5))
})

test_that("is_clique() covers directed", {
  # A directed triangle with a single direction per vertex pair.
  g <- make_graph(c("A", "B", "B", "C", "A", "C"), directed = TRUE)
  # Ignoring edge directions the three vertices form a clique.
  expect_true(is_clique(g, c("A", "B", "C"), directed = FALSE))
  # With directions considered, the reciprocal edges are missing.
  expect_false(is_clique(g, c("A", "B", "C"), directed = TRUE))

  # Legacy positional `directed` is recovered with a deprecation warning.
  lifecycle::expect_deprecated(
    res <- is_clique(g, c("A", "B", "C"), TRUE)
  )
  expect_identical(res, is_clique(g, c("A", "B", "C"), directed = TRUE))
})

test_that("weighted_cliques() covers all tail arguments", {
  g <- make_weighted_clique_graph()
  w <- c(3, 3, 3, 1, 1)

  # Under the attribute weights only the edge satisfies the weight bounds.
  res_attr <- weighted_cliques(
    g,
    min_weight = 6,
    max_weight = 9,
    maximal = TRUE
  )
  expect_identical(lapply(res_attr, as.numeric), list(c(4, 5)))

  # An explicit `vertex_weights` overrides the attribute,
  # flipping the selection to the triangle.
  res <- weighted_cliques(
    g,
    vertex_weights = w,
    min_weight = 6,
    max_weight = 9,
    maximal = TRUE
  )
  expect_identical(lapply(res, as.numeric), list(c(1, 2, 3)))

  # Legacy positional arguments are recovered with a deprecation warning.
  lifecycle::expect_deprecated(
    res <- weighted_cliques(g, w, 6)
  )
  expect_identical(res, weighted_cliques(g, vertex_weights = w, min_weight = 6))
})

test_that("weighted_cliques(vertex.weights = ) is deprecated but still works", {
  rlang::local_options(lifecycle_verbosity = "warning")
  g <- make_weighted_clique_graph()
  w <- c(3, 3, 3, 1, 1)

  expect_snapshot_igraph(
    res <- weighted_cliques(g, vertex.weights = w, min.weight = 6)
  )
  expect_identical(res, weighted_cliques(g, vertex_weights = w, min_weight = 6))

  lifecycle::expect_deprecated(
    res_max <- weighted_cliques(g, vertex_weights = w, max.weight = 6)
  )
  expect_identical(
    res_max,
    weighted_cliques(g, vertex_weights = w, max_weight = 6)
  )

  lifecycle::expect_deprecated(
    res_num <- weighted_clique_num(g, vertex.weights = w)
  )
  expect_identical(res_num, weighted_clique_num(g, vertex_weights = w))

  lifecycle::expect_deprecated(
    res_largest <- largest_weighted_cliques(g, vertex.weights = w)
  )
  expect_identical(res_largest, largest_weighted_cliques(g, vertex_weights = w))
})

test_that("largest_weighted_cliques() covers vertex_weights", {
  g <- make_weighted_clique_graph()
  w <- c(3, 3, 3, 1, 1)

  # Attribute weights favor the edge,
  # the explicit `vertex_weights` vector overrides them.
  expect_identical(
    lapply(largest_weighted_cliques(g), as.numeric),
    list(c(4, 5))
  )
  expect_identical(
    lapply(largest_weighted_cliques(g, vertex_weights = w), as.numeric),
    list(c(1, 2, 3))
  )

  # Legacy positional `vertex.weights` is recovered with a deprecation warning.
  lifecycle::expect_deprecated(
    res <- largest_weighted_cliques(g, w)
  )
  expect_identical(res, largest_weighted_cliques(g, vertex_weights = w))
})

test_that("weighted_clique_num() covers vertex_weights", {
  g <- make_weighted_clique_graph()
  w <- c(3, 3, 3, 1, 1)

  # Attribute weights favor the edge,
  # the explicit `vertex_weights` vector overrides them.
  expect_equal(weighted_clique_num(g), 8)
  expect_equal(weighted_clique_num(g, vertex_weights = w), 9)

  # Legacy positional `vertex.weights` is recovered with a deprecation warning.
  lifecycle::expect_deprecated(
    res <- weighted_clique_num(g, w)
  )
  expect_identical(res, weighted_clique_num(g, vertex_weights = w))
})

test_that("clique bounds default to 0 and Inf, meaning no limit (#2789)", {
  g <- make_full_graph(5) + make_ring(4)

  expect_equal(lengths(cliques(g)), lengths(cliques(g, min = 0, max = Inf)))
  expect_equal(lengths(cliques(g, max = Inf)), lengths(cliques(g, max = NULL)))
  expect_equal(max(lengths(cliques(g, min = 3, max = Inf))), 5)

  expect_equal(
    lengths(max_cliques(g, max = Inf)),
    lengths(max_cliques(g, max = NULL))
  )
  expect_equal(count_max_cliques(g, max = Inf), count_max_cliques(g))
  expect_equal(
    clique_size_counts(g, max = Inf),
    clique_size_counts(g, min = 0, max = 0)
  )
  expect_equal(lengths(ivs(g, max = Inf)), lengths(ivs(g, max = NULL)))

  # `Inf` means no limit only as an upper bound
  expect_error(cliques(g, min = Inf))
  expect_length(ivs(g, min = Inf), 0)

  wg <- set_vertex_attr(g, "weight", value = 1)
  expect_equal(
    lengths(weighted_cliques(wg, max_weight = Inf)),
    lengths(weighted_cliques(wg, max_weight = 0))
  )
})

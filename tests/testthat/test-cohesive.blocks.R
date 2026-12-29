# ---- ellipsis migration: argument coverage ----------------------------

test_that("cohesive_blocks() tail arguments and legacy positional recovery", {
  # A triangle with a pendant vertex: the triangle is the only deeper block.
  g <- graph_from_literal(A - B - C - A, C - D)

  # labels = FALSE must not copy the vertex names into the result.
  res <- cohesive_blocks(g, labels = FALSE)
  expect_s3_class(res, "cohesiveBlocks")
  expect_null(res$labels)
  expect_equal(unvs(blocks(res)), list(1:4, 1:3))
  expect_equal(cohesion(res), c(1, 2))

  # The default copies the vertex names.
  expect_identical(cohesive_blocks(g)$labels, c("A", "B", "C", "D"))

  lifecycle::expect_deprecated(res2 <- cohesive_blocks(g, FALSE))
  ref <- cohesive_blocks(g, labels = FALSE)
  expect_null(res2$labels)
  expect_equal(unvs(blocks(res2)), unvs(blocks(ref)))
  expect_identical(cohesion(res2), cohesion(ref))
  expect_identical_graphs(hierarchy(res2), hierarchy(ref))
})

test_that("export_pajek() tail arguments and legacy positional recovery", {
  g <- graph_from_literal(A - B - C - A, C - D)
  blks <- cohesive_blocks(g)
  tmp <- withr::local_tempdir()

  # project.file = FALSE writes separate network, hierarchy and block files.
  base <- file.path(tmp, "cb")
  expect_null(export_pajek(blks, g, file = base, project_file = FALSE))
  expect_true(file.exists(paste0(base, ".net")))
  expect_true(file.exists(paste0(base, "_hierarchy.net")))
  expect_true(all(file.exists(paste0(base, "_block_", 1:2, ".clu"))))

  # The default writes a single Pajek project file.
  pf <- file.path(tmp, "cb.paj")
  export_pajek(blks, g, file = pf)
  expect_identical(
    readLines(pf, warn = FALSE)[1],
    "*Network cohesive_blocks_input.net"
  )

  base2 <- file.path(tmp, "cb2")
  lifecycle::expect_deprecated(res <- export_pajek(blks, g, base2, FALSE))
  expect_null(res)
  expect_identical(
    readLines(paste0(base2, ".net")),
    readLines(paste0(base, ".net"))
  )
})

test_that("export_pajek(project.file = ) is renamed to `project_file`", {
  g <- make_graph("Zachary")
  blocks <- cohesive_blocks(g)
  f1 <- withr::local_tempfile(fileext = ".paj")
  f2 <- withr::local_tempfile(fileext = ".paj")
  rlang::local_options(lifecycle_verbosity = "warning")
  lifecycle::expect_deprecated(export_pajek(blocks, g, f1, project.file = TRUE))
  export_pajek(blocks, g, f2, project_file = TRUE)
  expect_identical(readLines(f1), readLines(f2))
})

test_that("cohesive blocks are printed correctly for any number of vertices", {
  # A triangle with a path attached: the triangle is the only deeper block.
  triangle_with_path <- function(n) {
    graph_from_edgelist(
      rbind(c(1, 3), cbind(1:(n - 1), 2:n)),
      directed = FALSE
    )
  }

  expect_snapshot({
    # Fewer than ten vertices
    cohesive_blocks(triangle_with_path(4))
    # Exactly one group of ten
    cohesive_blocks(triangle_with_path(10))
    # An incomplete second group
    cohesive_blocks(triangle_with_path(12))
  })
})

test_that("cohesive_blocks() finds blocks that several separators together split", {
  # igraph/igraph@a20b8f6d9: removing all minimum separators at once lost
  # blocks, such as the 4-cycle in a 4-cycle with a pendant vertex on two
  # opposite vertices.
  g <- make_graph(c(1, 2, 2, 3, 3, 4, 4, 1, 1, 5, 3, 6), directed = FALSE)
  res <- cohesive_blocks(g)
  expect_equal(
    lapply(blocks(res), function(b) sort(as.vector(b))),
    list(1:6, 1:4)
  )
  expect_equal(cohesion(res), c(1, 2))
  expect_equal(parent(res), c(0, 1))
})

test_that("cohesive_blocks() gives the expected blocks for the karate club", {
  # Expected blocks from igraph/igraph@a20b8f6d9 (examples/simple/cohesive_blocks.out),
  # converted to 1-based vertex IDs. Only parents-first order is guaranteed.
  res <- cohesive_blocks(make_graph("Zachary"))
  block_key <- function(vids, k) {
    paste0(k, ":", paste(sort(as.vector(vids)), collapse = ","))
  }

  expected_blocks <- list(
    1:34,
    c(1:4, 8:10, 13:16, 18:34),
    c(1, 5:7, 11, 17),
    c(1:4, 8, 9, 14, 20, 24:26, 28:34),
    c(1, 5:7, 11),
    c(1:4, 8, 9, 14, 31, 33, 34)
  )
  expected_cohesion <- c(1, 2, 2, 3, 3, 4)
  expected_parent <- c(NA, 1, 1, 2, 3, 4)
  expected_keys <- unlist(Map(block_key, expected_blocks, expected_cohesion))

  keys <- unlist(Map(block_key, blocks(res), cohesion(res)))
  expect_setequal(keys, expected_keys)

  # Each block comes after its parent, and has the expected parent.
  p <- parent(res)
  expect_equal(p[[1]], 0)
  expect_true(all(p[-1] < seq_along(p)[-1]))
  expect_setequal(
    paste(keys[-1], keys[p[-1]], sep = " in "),
    paste(expected_keys[-1], expected_keys[expected_parent[-1]], sep = " in ")
  )
})

# jarl-ignore-file implicit_assignment: just the way it works
test_that("writing Pajek files works", {
  # FIXME: Does the Pajek format allow for \r\n line endings on Windows?
  # Adapt test depending on that.
  skip_on_os("windows")

  g <- make_ring(9)
  V(g)$color <- rep_len(c("red", "green", "yellow"), length.out = 9)

  tc <- withr::local_connection(rawConnection(raw(0), "w"))

  write_graph(g, format = "pajek", file = tc)

  expect_equal(
    rawToChar(rawConnectionValue(tc)),
    "*Vertices 9\n1 \"1\" ic \"red\"\n2 \"2\" ic \"green\"\n3 \"3\" ic \"yellow\"\n4 \"4\" ic \"red\"\n5 \"5\" ic \"green\"\n6 \"6\" ic \"yellow\"\n7 \"7\" ic \"red\"\n8 \"8\" ic \"green\"\n9 \"9\" ic \"yellow\"\n*Edges\n1 2\n2 3\n3 4\n4 5\n5 6\n6 7\n7 8\n8 9\n1 9\n"
  )
})

test_that("writing GML files works without explicit vertex IDs", {
  gml_path <- withr::local_tempfile(fileext = ".gml")
  graph <- make_empty_graph(5, directed = FALSE) |>
    add_edges(c(1, 2, 2, 3, 3, 4, 4, 5, 5, 1))

  expect_no_error(write_graph(graph, gml_path, format = "gml"))
  expect_isomorphic(read_graph(gml_path, format = "gml"), graph)
})

test_that("reading GraphML file works", {
  skip_if_no_graphml()

  g <- read_graph(f <- gzfile("zachary.graphml.gz"), format = "graphml")
  g2 <- make_graph("zachary")

  expect_isomorphic(g2, g)
})

test_that("reading graph in NCOL format", {
  ncol_path <- withr::local_tempfile(pattern = "testfile", fileext = ".ncol")
  g <- make_graph(c(1, 2, 2, 3))
  write_graph(g, ncol_path, "ncol")
  expect_snapshot(read_graph(ncol_path, "ncol"))
})

test_that("reading graph in LGL format", {
  lgl_path <- withr::local_tempfile(pattern = "testfile", fileext = ".lgl")
  g <- make_graph(c(1, 2, 2, 3))
  write_graph(g, lgl_path, "lgl")
  expect_snapshot(read_graph(lgl_path, "lgl"))
})

test_that("reading graph, unused argument", {
  lgl_path <- withr::local_tempfile(pattern = "testfile", fileext = ".lgl")
  g <- make_graph(c(1, 2, 2, 3))
  write_graph(g, lgl_path, "lgl")
  expect_snapshot_igraph_error(read_graph(lgl_path, "lgl", useless = 1))
})

test_that("reading graph in unsupported format", {
  expect_snapshot_igraph_error(read_graph("bla", format = "blop"))
})

test_that("writing graph in unsupported format", {
  g <- make_graph(c(1, 2, 2, 3))
  file <- withr::local_tempfile()
  expect_snapshot_igraph_error(write_graph(g, file, format = "blop"))
})

test_that("graph_from_graphdb works", {
  # FIXME: Need to fix ingestion code on Windows
  skip_on_os("windows")
  skip_on_cran()

  # Bug in base R? Checked with 2024-11-01 r87285:
  # docker run --rm -ti -v $PWD:/rigraph -e MAKEFLAGS=-j4 ghcr.io/cynkra/r-debug/r-debug-csan-igraph:latest RDcsan -q -e 'filename <- "/rigraph/DESCRIPTION"; gz_file_con <- file(filename, open = "rb"); file_con <- gzcon(gz_file_con); close(file_con); gc()'
  skip_if(Sys.getenv("R_SANITIZER") == "true")

  # Argument errors, raised before any download.
  expect_snapshot_igraph_error(graph_from_graphdb())
  expect_snapshot_igraph_error(
    graph_from_graphdb(n = 10, prefix = "not_existing")
  )
  expect_snapshot_igraph_error(
    graph_from_graphdb(n = 10, type = "not_existing")
  )

  expect_silent(g <- graph_from_graphdb_or_skip(n = 1000))
  expect_vcount(g, 1000)
})

test_that("graph_from_graphdb(nodes = ) is deprecated but still works", {
  # An unknown prefix fails before any download, so no network is needed.
  rlang::local_options(lifecycle_verbosity = "warning")
  lifecycle::expect_deprecated(
    err_legacy <- tryCatch(
      graph_from_graphdb(nodes = 10, prefix = "not_existing"),
      error = identity
    )
  )
  err <- tryCatch(
    graph_from_graphdb(n = 10, prefix = "not_existing"),
    error = identity
  )
  expect_identical(conditionMessage(err_legacy), conditionMessage(err))
})

# ---- ellipsis migration: argument coverage ----------------------------------

test_that("graph_from_graphdb() accepts every tail argument by name", {
  # A real download is required to build a graph. Same guards as the
  # `graph_from_graphdb works` test; skips when the database is unreachable.
  skip_on_os("windows")
  skip_on_cran()
  skip_if(Sys.getenv("R_SANITIZER") == "true")

  g <- graph_from_graphdb_or_skip(
    url = NULL,
    prefix = "iso",
    type = "r001",
    n = 1000,
    pair = "A",
    which = 0,
    base = "https://github.com/igraph/graphsdb/raw/refs/heads/main",
    compressed = TRUE,
    directed = FALSE
  )
  expect_true(is_igraph(g))
  expect_false(is_directed(g))
  expect_vcount(g, 1000)
})

test_that("graph_from_graphdb() wires up legacy positional recovery", {
  # A successful recovery would need the network, so we exercise the path with an
  # offline validation error instead: a legacy positional `prefix` routes to the
  # `prefix` argument, and an invalid value raises the prefix-specific error
  # *after* the deprecation warning -- proving the value reached `prefix` without
  # a download.
  lifecycle::expect_deprecated(
    expect_error(
      graph_from_graphdb(NULL, "not_existing", n = 10),
      regexp = "not a valid prefix"
    )
  )
})

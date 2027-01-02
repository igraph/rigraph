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

test_that("read.graph.toraw() returns every byte, in order", {
  # Chunks are 20000 bytes. The pattern differs between chunks, so a lost,
  # repeated or reordered chunk fails.
  for (size in c(0, 1, 19999, 20000, 20001, 40000, 40001, 123457)) {
    path <- withr::local_tempfile()
    bytes <- as.raw(seq_len(size) %% 251)
    writeBin(bytes, path)

    expect_identical(read.graph.toraw(path), bytes)
    expect_identical(read.graph.toraw(file(path)), bytes)
    expect_identical(read.graph.toraw(file(path, open = "rb")), bytes)
    expect_identical(read.graph.toraw(rawConnection(bytes)), bytes)
  }
})

test_that("write_graph() and read_graph() guess the format from the extension", {
  # https://github.com/igraph/rigraph/issues/511
  # No ring graph: its logical graph attributes warn in GML.
  g <- make_graph(c(1, 2, 2, 3, 3, 4, 4, 1), directed = FALSE)
  V(g)$name <- c("a", "b", "c", "d")
  E(g)$weight <- c(1.5, 2, 3, 4)

  formats <- c(gml = "gml", net = "pajek", NET = "pajek")
  if (has_graphml()) {
    formats <- c(formats, graphml = "graphml", GraphML = "graphml")
  }
  for (ext in names(formats)) {
    format <- formats[[ext]]
    guessed <- withr::local_tempfile(fileext = paste0(".", ext))
    explicit <- withr::local_tempfile(fileext = ".txt")
    write_graph(g, guessed)
    write_graph(g, explicit, format = format)
    expect_identical(readLines(guessed), readLines(explicit))
    expect_identical_graphs(
      read_graph(guessed),
      read_graph(explicit, format = format)
    )
  }
})

test_that("read_graph() guesses the DL format from the extension", {
  file <- withr::local_tempfile(fileext = ".dl")
  writeLines(c("DL n=3", "format = edgelist1", "data:", "1 2", "2 3"), file)
  expect_identical_graphs(read_graph(file), read_graph(file, format = "dl"))
  expect_identical(vcount(read_graph(file)), 3)
})

test_that("write_graph() and read_graph() fall back to the edge list format", {
  g <- make_ring(4)
  edgelist <- withr::local_tempfile()
  write_graph(g, edgelist, format = "edgelist")

  # Unknown and missing extensions.
  for (ext in c("", ".txt", ".graphml.gz")) {
    file <- withr::local_tempfile(fileext = ext)
    write_graph(g, file)
    expect_identical(readLines(file), readLines(edgelist))
    expect_isomorphic(read_graph(file, directed = FALSE), g)
  }

  # DL can be read but not written.
  dl <- withr::local_tempfile(fileext = ".dl")
  write_graph(g, dl)
  expect_identical(readLines(dl), readLines(edgelist))

  # An explicit format wins over the extension.
  gml <- withr::local_tempfile(fileext = ".gml")
  write_graph(g, gml, format = "edgelist")
  expect_identical(readLines(gml), readLines(edgelist))
  expect_isomorphic(read_graph(gml, "edgelist", directed = FALSE), g)

  # Connections have no extension.
  write_graph(g, file(gml))
  expect_identical(readLines(gml), readLines(edgelist))
})

test_that("read_graph() and write_graph() through `~` match a plain path", {
  # A `~` in the path, or a connection, routes the file through
  # read.graph.toraw(). Only a leading `~` is expanded, so files stay in `dir`.
  dir <- withr::local_tempdir()
  plain <- file.path(dir, "plain.edges")
  tilde <- file.path(dir, "tilde~.edges")
  out_plain <- file.path(dir, "out.edges")
  out_tilde <- file.path(dir, "out~.edges")

  # Four bytes per edge: 0, 4, 20000, 40000 and 104004 bytes.
  for (n_edges in c(0L, 1L, 5000L, 10000L, 26001L)) {
    i <- seq_len(n_edges)
    edge_lines <- sprintf("%d %d\n", i %% 10L, (3L * i + 1L) %% 10L)
    writeBin(charToRaw(paste(edge_lines, collapse = "")), plain)
    file.copy(plain, tilde, overwrite = TRUE)
    expect_equal(file.size(tilde), 4 * n_edges)

    g <- read_graph(plain, format = "edgelist")
    expect_ecount(g, n_edges)
    expect_identical_graphs(read_graph(tilde, format = "edgelist"), g)
    expect_identical_graphs(read_graph(file(plain), format = "edgelist"), g)

    write_graph(g, out_plain, format = "edgelist")
    write_graph(g, out_tilde, format = "edgelist")
    expect_identical(
      readBin(out_tilde, raw(0), n = file.size(out_tilde)),
      readBin(out_plain, raw(0), n = file.size(out_plain))
    )
  }
})

test_that("reading graph in NCOL format", {
  ncol_path <- withr::local_tempfile(pattern = "testfile", fileext = ".ncol")
  g <- make_graph(c(1, 2, 2, 3), directed = TRUE)
  write_graph(g, ncol_path, "ncol")
  expect_snapshot(read_graph(ncol_path, "ncol"))
})

test_that("reading graph in LGL format", {
  lgl_path <- withr::local_tempfile(pattern = "testfile", fileext = ".lgl")
  g <- make_graph(c(1, 2, 2, 3), directed = TRUE)
  write_graph(g, lgl_path, "lgl")
  expect_snapshot(read_graph(lgl_path, "lgl"))
})

test_that("writing NCOL, LGL and DIMACS files to a missing directory errors", {
  missing_dir <- file.path(withr::local_tempdir(), "does-not-exist")
  g <- make_ring(3)

  expect_error(
    write_graph(g, file.path(missing_dir, "g.ncol"), format = "ncol"),
    "Cannot write .ncol file"
  )
  expect_error(
    write_graph(g, file.path(missing_dir, "g.lgl"), format = "lgl"),
    "Cannot write .lgl file"
  )
  expect_error(
    write_graph(
      g,
      file.path(missing_dir, "g.dimacs"),
      format = "dimacs",
      source = 1,
      target = 2,
      capacity = rep(1, ecount(g))
    ),
    "Cannot write edgelist"
  )
  expect_false(dir.exists(missing_dir))

  # The writers still work after a failed attempt.
  lgl_path <- withr::local_tempfile(fileext = ".lgl")
  write_graph(g, lgl_path, format = "lgl")
  expect_equal(ecount(read_graph(lgl_path, format = "lgl")), 3)
})

test_that("writing DIMACS without a valid source or target errors", {
  g <- make_ring(3)
  path <- withr::local_tempfile(fileext = ".dimacs")
  cap <- rep(1, ecount(g))
  msg <- "vertex ID between 1 and 3"

  expect_error(
    write_graph(g, path, format = "dimacs", capacity = cap),
    "are required"
  )
  expect_error(
    write_graph(g, path, format = "dimacs", source = 1, capacity = cap),
    "are required"
  )
  expect_error(
    write_graph(g, path, "dimacs", source = NA, target = 2, capacity = cap),
    msg
  )
  expect_error(
    write_graph(g, path, "dimacs", source = 1:2, target = 3, capacity = cap),
    msg
  )
  expect_error(
    write_graph(g, path, "dimacs", source = 1.5, target = 3, capacity = cap),
    msg
  )
  expect_error(
    write_graph(g, path, "dimacs", source = 0, target = 3, capacity = cap),
    msg
  )
  expect_error(
    write_graph(g, path, "dimacs", source = 1, target = 4, capacity = cap),
    msg
  )
})

test_that("DIMACS source and target are one-based and round-trip", {
  g <- make_graph(c(1, 2, 2, 3, 1, 3), directed = TRUE)
  path <- withr::local_tempfile(fileext = ".dimacs")
  cap <- 5:7

  write_graph(g, path, "dimacs", source = 1, target = 3, capacity = cap)
  lines <- readLines(path)
  expect_true("n 1 s" %in% lines)
  expect_true("n 3 t" %in% lines)

  h <- read_graph(path, format = "dimacs")
  expect_equal(h$source, 1)
  expect_equal(h$target, 3)
  expect_equal(E(h)$capacity, cap)
  # The attributes can be used directly as vertex IDs
  expect_equal(max_flow(h, h$source, h$target)$value, 12)

  # Writing a graph read from DIMACS uses its attributes unchanged
  path2 <- withr::local_tempfile(fileext = ".dimacs")
  write_graph(h, path2, format = "dimacs")
  expect_equal(readLines(path2), lines)
})

test_that("reading a missing DIMACS file errors", {
  missing_file <- file.path(withr::local_tempdir(), "missing.dimacs")
  expect_error(
    read_graph(missing_file, format = "dimacs"),
    "Cannot read edgelist"
  )
})

test_that("paths with a tilde inside go straight to the C reader and writer", {
  # Windows short temp paths look like C:\Users\RUNNER~1\AppData\...
  dir <- file.path(withr::local_tempdir(), "RUNNER~1")
  dir.create(dir)
  g <- make_ring(3)

  path <- file.path(dir, "g.graphml")
  write_graph(g, path, format = "graphml")
  expect_isomorphic(read_graph(path, format = "graphml"), g)

  expect_error(
    write_graph(g, file.path(dir, "missing", "g.ncol"), format = "ncol"),
    "Cannot write .ncol file"
  )
  expect_error(
    read_graph(file.path(dir, "missing.dimacs"), format = "dimacs"),
    "Cannot read edgelist"
  )
})

test_that("reading graph, unused argument", {
  lgl_path <- withr::local_tempfile(pattern = "testfile", fileext = ".lgl")
  g <- make_graph(c(1, 2, 2, 3), directed = TRUE)
  write_graph(g, lgl_path, "lgl")
  expect_snapshot_igraph_error(read_graph(lgl_path, "lgl", useless = 1))
})

test_that("reading graph in unsupported format", {
  expect_snapshot_igraph_error(read_graph("bla", format = "blop"))
})

test_that("writing graph in unsupported format", {
  g <- make_graph(c(1, 2, 2, 3), directed = TRUE)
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

test_that("write_graph() writes LEDA files with boolean attributes", {
  # igraph/igraph@f5ab29925: boolean attributes were written incorrectly.
  # igraph/igraph@acbf979a5: reversal edges are always 0.
  # igraph/igraph@2615001a3: no comment lines.
  g <- make_graph(c(3, 1, 1, 2, 2, 1), directed = TRUE)
  V(g)$vb <- c(TRUE, FALSE, FALSE)
  E(g)$eb <- c(TRUE, FALSE, TRUE)
  file <- withr::local_tempfile()

  expect_snapshot({
    write_graph(g, file, format = "leda", vertex.attr = "vb", edge.attr = "eb")
    writeLines(readLines(file))
  })
})

test_that("write_graph() keeps NA in integer attributes", {
  g <- make_graph(c(1, 2, 2, 3, 3, 1), directed = FALSE)
  g$ga <- NA_integer_
  V(g)$a <- c(1L, NA, 3L)
  E(g)$a <- c(NA, 2L, 3L)

  graphml <- withr::local_tempfile(fileext = ".graphml")
  write_graph(g, graphml, "graphml")
  h <- read_graph(graphml, "graphml")
  expect_identical(V(h)$a, c(1, NaN, 3))
  expect_identical(E(h)$a, c(NaN, 2, 3))
  expect_identical(h$ga, NaN)

  gml <- withr::local_tempfile(fileext = ".gml")
  write_graph(g, gml, "gml")
  expect_false(any(grepl("-2147483648", readLines(gml), fixed = TRUE)))
})

test_that("write_graph() writes logical attributes with NA as numeric", {
  file <- withr::local_tempfile(fileext = ".graphml")

  g <- make_ring(3)
  V(g)$b <- c(TRUE, NA, FALSE)
  E(g)$e <- c(TRUE, FALSE, NA)
  expect_snapshot(write_graph(g, file, "graphml"))
  h <- read_graph(file, "graphml")
  expect_identical(V(h)$b, c(1, NaN, 0))
  expect_identical(E(h)$e, c(1, 0, NaN))

  g <- make_ring(3)
  g$b <- NA
  expect_warning(write_graph(g, file, "graphml"), "written as numeric")
  expect_identical(read_graph(file, "graphml")$b, NaN)

  # `V(g)$label <- NA` hides plot labels, and adding vertices pads a
  # logical attribute with NA: both still export.
  g <- make_ring(3)
  V(g)$label <- NA
  expect_warning(write_graph(g, file, "graphml"), "label")
  g <- make_graph(c(1, 2, 2, 3), directed = FALSE)
  V(g)$flag <- TRUE
  g <- add_vertices(g, 1)
  gml <- withr::local_tempfile(fileext = ".gml")
  expect_warning(write_graph(g, gml, "gml"), "flag")
  dot <- withr::local_tempfile(fileext = ".dot")
  expect_warning(write_graph(g, dot, "dot"), "flag")

  leda <- withr::local_tempfile()
  E(g)$weight <- 1
  expect_warning(
    write_graph(g, leda, "leda", vertex.attr = "flag"),
    "written as numeric"
  )
  expect_true("|{NaN}|" %in% readLines(leda))

  # Without NA, a logical attribute stays boolean.
  g <- make_ring(3)
  V(g)$b <- c(TRUE, TRUE, FALSE)
  expect_no_warning(write_graph(g, file, "graphml"))
  expect_true(any(grepl(
    'attr.name="b" attr.type="boolean"',
    readLines(file),
    fixed = TRUE
  )))
  expect_identical(V(read_graph(file, "graphml"))$b, c(TRUE, TRUE, FALSE))

  # Attribute combination still sees a logical attribute.
  g <- make_graph(c(1, 2, 1, 2), directed = FALSE)
  E(g)$b <- c(NA, TRUE)
  expect_identical(
    E(simplify(g, edge_attr_combine = list(b = "first")))$b,
    NA
  )
})

test_that("write_graph() writes LEDA files without a warning by default", {
  file <- withr::local_tempfile()

  expect_no_warning(write_graph(make_ring(3), file, "leda"))

  # "name" and "weight" are still picked up when they exist.
  g <- make_ring(3)
  V(g)$name <- c("a", "b", "c")
  E(g)$weight <- c(1.5, 2.5, 3.5)
  expect_no_warning(write_graph(g, file, "leda"))
  lines <- readLines(file)
  expect_true("|{a}|" %in% lines)
  expect_true(any(grepl("|{2.5}|", lines, fixed = TRUE)))

  # Attribute names must be single strings.
  expect_snapshot(error = TRUE, {
    write_graph(make_ring(3), file, "leda", vertex.attr = character(0))
    write_graph(make_ring(3), file, "leda", edge.attr = NA_character_)
    write_graph(make_ring(3), file, "leda", vertex.attr = c("a", "b"))
  })

  # An attribute requested explicitly but missing still warns.
  expect_warning(
    write_graph(make_ring(3), file, "leda", vertex.attr = "foo"),
    "does not exist"
  )
})

test_that("read_graph() and write_graph() work with connections", {
  g <- make_ring(5)
  path <- withr::local_tempfile()
  plain <- withr::local_tempfile()
  write_graph(g, plain, "edgelist")
  expected <- readLines(plain)

  # Unopened connection: opened and closed by igraph.
  write_graph(g, file(path), "edgelist")
  expect_identical(readLines(path), expected)
  expect_isomorphic(read_graph(file(path), "edgelist", directed = FALSE), g)

  # write_graph() leaves a connection opened by the caller open.
  for (mode in c("w", "wb")) {
    con <- file(path, mode)
    write_graph(g, con, "edgelist")
    expect_true(isOpen(con))
    close(con)
    expect_identical(readLines(path), expected)
  }
  # read_graph() consumes and closes the connection, as it always has.
  for (mode in c("r", "rb")) {
    h <- read_graph(file(path, mode), "edgelist", directed = FALSE)
    expect_isomorphic(h, g)
  }

  # Compressed connections work too.
  gz <- withr::local_tempfile(fileext = ".gz")
  write_graph(g, gzfile(gz), "graphml")
  expect_isomorphic(read_graph(gzfile(gz), "graphml"), g)
})

test_that("read_graph() and write_graph() work with strings", {
  # https://github.com/igraph/rigraph/issues/543
  g <- make_graph(c(1, 2, 2, 3, 3, 4, 4, 1), directed = FALSE)

  expect_isomorphic(read_graph(text = "0 1 1 2 2 3 3 0", directed = FALSE), g)
  expect_isomorphic(
    read_graph(text = c("0 1", "1 2", "2 3", "3 0"), directed = FALSE),
    g
  )
  expect_isomorphic(
    read_graph(textConnection("0 1 1 2 2 3 3 0"), directed = FALSE),
    g
  )

  # The other formats store whether the graph is directed.
  for (format in c("graphml", "gml", "pajek")) {
    con <- textConnection("out", "w", local = TRUE)
    write_graph(g, con, format = format)
    close(con)
    expect_isomorphic(read_graph(text = out, format = format), g)
  }

  path <- withr::local_tempfile()
  write_graph(g, path)
  expect_identical(capture.output(write_graph(g, stdout())), readLines(path))
})

test_that("read_graph() reads `text` as UTF-8 regardless of the locale", {
  g <- make_graph(c(1, 2), directed = FALSE)
  V(g)$name <- c("Z\u00fcrich", "B")
  path <- withr::local_tempfile(fileext = ".graphml")
  write_graph(g, path)
  text <- readLines(path, encoding = "UTF-8")

  # Same bytes as reading the file: a text connection would re-encode them.
  withr::local_locale(LC_CTYPE = "C")
  expect_identical(
    V(read_graph(text = text, format = "graphml"))$name,
    V(read_graph(path))$name
  )
})

test_that("read_graph() checks `text`", {
  expect_snapshot(error = TRUE, {
    read_graph("foo", text = "0 1")
    read_graph(text = 1)
    read_graph(text = "0 1", format = "graphdb")
  })
})

test_that("write_graph() skips attributes it cannot write, with a warning", {
  # https://github.com/igraph/rigraph/issues/1847
  # No ring graph: its logical graph attributes warn in GML and DOT.
  g <- make_graph(c(1, 2, 2, 3, 3, 1), directed = FALSE)
  g$abc <- c("a", "b", "c")
  g$m <- matrix(1:4, 2)
  g$empty <- numeric(0)
  g$lst <- list(1)
  g$ok <- "yes"
  V(g)$lst <- list(1, "a", 3)
  V(g)$s <- c("x", "y", "z")
  E(g)$cpx <- complex(real = 1:3, imaginary = 1)
  E(g)$w <- 1:3

  graphml <- withr::local_tempfile(fileext = ".graphml")
  expect_snapshot(write_graph(g, graphml, "graphml"))
  h <- read_graph(graphml, "graphml")
  expect_identical(graph_attr_names(h), "ok")
  expect_identical(h$ok, "yes")
  expect_identical(vertex_attr_names(h), c("s", "id"))
  expect_identical(V(h)$s, c("x", "y", "z"))
  expect_identical(edge_attr_names(h), "w")
  expect_identical(E(h)$w, c(1, 2, 3))

  gml <- withr::local_tempfile(fileext = ".gml")
  expect_warning(write_graph(g, gml, "gml"), "skipped")
  lines <- readLines(gml)
  expect_false(any(grepl("^\\s*(abc|m|empty|lst|cpx)\\b", lines)))
  expect_true(any(grepl('^\\s*ok "yes"', lines)))
  expect_true(any(grepl('^\\s*s "x"', lines)))

  dot <- withr::local_tempfile(fileext = ".dot")
  expect_warning(write_graph(g, dot, "dot"), "skipped")
  lines <- readLines(dot)
  expect_false(any(grepl("^\\s*(abc|m|empty)=", lines)))
  expect_true(any(grepl("^\\s*ok=yes", lines)))
})

test_that("write_graph() does not warn about attributes it can write", {
  g <- make_ring(3)
  g$x <- 1
  V(g)$name <- c("a", "b", "c")
  E(g)$weight <- c(1.5, 2, 3)
  file <- withr::local_tempfile(fileext = ".graphml")
  expect_no_warning(write_graph(g, file, "graphml"))
  # Formats that write only selected attributes do not warn.
  g$m <- matrix(1:4, 2)
  V(g)$lst <- list(1, 2, 3)
  expect_no_warning(write_graph(g, file, "edgelist"))
  expect_no_warning(write_graph(g, file, "pajek"))
})

test_that("the C writers skip graph attributes whose length is not one", {
  # write_graph() removes them before; this checks the attribute handler.
  g <- make_graph(c(1, 2, 2, 3), directed = FALSE)
  g$abc <- c("a", "b", "c")
  g$empty <- numeric(0)
  g$ok <- 1
  file <- withr::local_tempfile(fileext = ".gml")
  suppressWarnings(write_graph_gml_impl(g, file, "default", NULL, NULL))
  lines <- readLines(file)
  expect_false(any(grepl("^\\s*(abc|empty)\\b", lines)))
  expect_true(any(grepl("^\\s*ok 1", lines)))
})

test_that("write_graph() writes factor attributes as character", {
  g <- make_graph(c(1, 2, 2, 3), directed = FALSE)
  g$gf <- factor("x")
  V(g)$vf <- factor(c("a", "b", "a"))
  E(g)$ef <- factor(c("u", "v"))
  file <- withr::local_tempfile(fileext = ".graphml")
  expect_no_warning(write_graph(g, file, "graphml"))
  h <- read_graph(file, "graphml")
  expect_identical(h$gf, "x")
  expect_identical(V(h)$vf, c("a", "b", "a"))
  expect_identical(E(h)$ef, c("u", "v"))
  # The caller's graph keeps its factors.
  expect_true(is.factor(V(g)$vf))

  gml <- withr::local_tempfile(fileext = ".gml")
  expect_no_warning(write_graph(g, gml, "gml"))
  expect_true(any(grepl('^\\s*vf "b"', readLines(gml))))
})

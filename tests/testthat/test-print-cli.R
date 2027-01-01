test_that("cli print.igraph: undirected unnamed ring", {
  local_igraph_options(print.style = "cli")
  withr::local_options(cli.num_colors = 1, cli.unicode = TRUE, cli.width = 80)
  g <- make_ring(5)
  expect_snapshot(print(g))
  expect_snapshot(summary(g))
})

test_that("cli print.igraph: directed named weighted", {
  local_igraph_options(print.style = "cli")
  withr::local_options(cli.num_colors = 1, cli.unicode = TRUE, cli.width = 80)
  g <- make_ring(3, directed = TRUE) |>
    set_vertex_attr("name", value = c("A", "B", "C")) |>
    set_edge_attr("weight", value = 1:3) |>
    set_graph_attr("name", value = "trio")
  expect_snapshot(print(g))
  expect_snapshot(summary(g))
})

test_that("cli print.igraph: bipartite", {
  local_igraph_options(print.style = "cli")
  withr::local_options(cli.num_colors = 1, cli.unicode = TRUE, cli.width = 80)
  g <- make_bipartite_graph(
    types = c(FALSE, FALSE, TRUE, TRUE),
    edges = c(1, 3, 2, 4)
  )
  expect_snapshot(print(g))
})

test_that("cli print.igraph: empty graph has no edges section", {
  local_igraph_options(print.style = "cli")
  withr::local_options(cli.num_colors = 1, cli.unicode = TRUE, cli.width = 80)
  expect_snapshot(print(make_empty_graph(0, directed = TRUE)))
  expect_snapshot(print(make_empty_graph(3, directed = FALSE)))
})

test_that("cli print.igraph: full mode with all attribute sections", {
  local_igraph_options(
    print.style = "cli",
    print.full = TRUE,
    print.graph.attributes = TRUE,
    print.vertex.attributes = TRUE,
    print.edge.attributes = TRUE
  )
  withr::local_options(cli.num_colors = 1, cli.unicode = TRUE, cli.width = 80)
  g <- make_ring(3, directed = TRUE) |>
    set_vertex_attr("name", value = c("A", "B", "C")) |>
    set_edge_attr("weight", value = 1:3) |>
    set_graph_attr("name", value = "trio")
  expect_snapshot(print(g))
})

test_that("cli print.igraph.vs: single and double bracket", {
  local_igraph_options(print.style = "cli")
  withr::local_options(cli.num_colors = 1, cli.unicode = TRUE, cli.width = 80)
  g <- make_ring(3) |>
    set_vertex_attr("name", value = c("A", "B", "C")) |>
    set_vertex_attr("weight", value = 10:12)
  expect_snapshot({
    V(g)
    V(g)[1:2]
    V(g)[[1]]
    V(g)[[2:3]]
  })
})

test_that("cli print.igraph.es: single and double bracket", {
  local_igraph_options(print.style = "cli")
  withr::local_options(cli.num_colors = 1, cli.unicode = TRUE, cli.width = 80)
  g <- make_ring(3, directed = TRUE) |>
    set_vertex_attr("name", value = c("A", "B", "C")) |>
    set_edge_attr("weight", value = 1:3)
  expect_snapshot({
    E(g)
    E(g)[1:2]
    E(g)[[1]]
    E(g)[[2:3]]
  })
})

test_that("cli print.igraph: ASCII fallback when cli.unicode = FALSE", {
  local_igraph_options(print.style = "cli")
  withr::local_options(cli.num_colors = 1, cli.unicode = FALSE, cli.width = 80)
  g <- make_ring(3, directed = TRUE) |>
    set_vertex_attr("name", value = c("A", "B", "C"))
  expect_snapshot(print(g))
  expect_snapshot(V(g))
  expect_snapshot(E(g))
})

test_that("cli print.igraph: truncation in auto mode", {
  local_igraph_options(
    print.style = "cli",
    auto.print.lines = 3
  )
  withr::local_options(cli.num_colors = 1, cli.unicode = TRUE, cli.width = 80)
  g <- make_ring(200)
  expect_snapshot(print(g))
})

# Sweave ------------------------------------------------------------------

# What one Sweave chunk prints, in the LaTeX Sweave writes. The chunk runs in
# the global environment, so it assigns nothing there.
sweave_output <- function(code) {
  rnw <- withr::local_tempfile(fileext = ".Rnw")
  tex <- withr::local_tempfile(fileext = ".tex")
  writeLines(
    c("\\documentclass{article}", "\\begin{document}", "<<>>=", code, "@", "\\end{document}"),
    rnw
  )
  utils::Sweave(rnw, output = tex, quiet = TRUE)
  readLines(tex, encoding = "UTF-8")
}

sweave_chunk <- c(
  "print(make_ring(3, directed = TRUE))",
  "summary(make_ring(3))",
  "V(make_ring(3))",
  "E(make_ring(3, directed = TRUE))"
)

test_that("cli printing is ASCII while Sweave runs", {
  # pdflatex stops on the cli style's rules, arrows and symbols, and cli
  # cannot tell Sweave apart from a UTF-8 console (PPInfer, STRINGdb).
  skip_if_not(l10n_info()$`UTF-8`)
  local_igraph_options(print.style = "cli")
  withr::local_options(cli.unicode = NULL, cli.num_colors = 1)

  # The same calls outside Sweave do print Unicode, so the check below is not
  # vacuous.
  console <- capture.output(
    for (line in sweave_chunk) {
      print(eval(parse(text = line)))
    }
  )
  expect_true(any(grepl("[^\\x01-\\x7f]", console, perl = TRUE)))

  out <- sweave_output(sweave_chunk)
  expect_false(any(grepl("[^\\x01-\\x7f]", out, perl = TRUE)))
  # Still the cli style, not the classic one.
  expect_false(any(grepl("IGRAPH", out, fixed = TRUE)))
})

test_that("cli printing under Sweave respects a cli.unicode the user set", {
  skip_if_not(l10n_info()$`UTF-8`)
  local_igraph_options(print.style = "cli")
  withr::local_options(cli.unicode = TRUE, cli.num_colors = 1)

  out <- sweave_output(sweave_chunk)
  expect_true(any(grepl("[^\\x01-\\x7f]", out, perl = TRUE)))
})

test_that("cli print.igraph: edge attributes with `NA` vertex names", {
  local_igraph_options(print.style = "cli")
  withr::local_options(cli.num_colors = 1, cli.unicode = TRUE, cli.width = 80)
  g <- make_ring(3)
  V(g)$name <- c("a", NA, "c")
  E(g)$w <- 1:3
  expect_snapshot(print(g, full = TRUE, edge.attributes = TRUE))
})

test_that("cli print.igraph: a graph without vertices prints no vertex attribute rows", {
  local_igraph_options(print.style = "cli")
  withr::local_options(cli.num_colors = 1, cli.unicode = TRUE, cli.width = 80)
  g <- set_vertex_attr(
    make_empty_graph(0, directed = TRUE),
    "x",
    value = numeric()
  )
  expect_snapshot(print(g, full = TRUE, vertex.attributes = TRUE))
})

test_that("truncated printing matches printing everything and keeping the head", {
  expect_same_head <- function(x, max_lines) {
    expect_identical(
      capture.output(print_cli_lines(x, max_lines, "+ omitted\n")),
      capture.output(head_print(
        x,
        omitted_footer = "+ omitted\n",
        quote = FALSE,
        max_lines = max_lines
      ))
    )
  }

  set.seed(1)
  chr <- paste0(
    "v",
    sample.int(1e6, 300, replace = TRUE),
    " \u2192 w",
    1:300,
    " "
  )
  chr[c(5, 90)] <- NA
  chr[3] <- strrep("\u00e9", 12)
  # Strings `print()` escapes, so they print wider than `nchar()` says.
  invalid <- rawToChar(as.raw(c(0x61, 0xff)))
  odd <- c("tab\there", "back\\slash", "c1\u0085", invalid)
  bytes <- "caf\xe9"
  Encoding(bytes) <- "bytes"
  odd <- c(odd, bytes)
  vectors <- list(
    chr = chr,
    odd_first = c(odd, chr),
    odd_late = c(chr, odd),
    num = c(1:299, 123456.5),
    int = 1:1234
  )

  for (x in vectors) {
    for (width in c(10, 45, 80)) {
      for (max_lines in c(0, 1, 2.5, 4)) {
        for (max_print in c(99999, 100, 50)) {
          withr::local_options(width = width, max.print = max_print)
          expect_same_head(x, max_lines)
        }
      }
    }
  }

  # Outside UTF-8, non-ASCII strings print as `<U+00E9>`.
  withr::local_locale(c(LC_CTYPE = "C"))
  withr::local_options(width = 45)
  expect_same_head(vectors$chr, 2)
  expect_same_head(vectors$int, 2)
})

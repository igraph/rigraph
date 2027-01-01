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

test_that("truncated printing shows the most first elements that print in the lines", {
  # Print ever more first elements until they take more than `max_lines`,
  # labelled as in the whole vector.
  reference <- function(x, max_lines) {
    n <- length(x)
    max_print <- getOption("max.print")
    n_print <- if (n > max_print + 1) max_print else n
    if (is.numeric(x)) {
      x <- format(x[seq_len(n_print)])
    }
    label_width <- function(count) floor(log10(count + 0.5)) + 3
    print_head <- function(count) {
      indent <- label_width(n_print) - label_width(count)
      withr::local_options(width = getOption("width") - indent)
      paste0(
        strrep(" ", indent),
        capture.output(print(x[seq_len(count)], quote = FALSE))
      )
    }
    count <- 0
    while (count < n_print && length(print_head(count + 1)) <= max_lines) {
      count <- count + 1
    }
    c(
      if (count > 0) print_head(count) else "",
      if (count < n) "+ omitted"
    )
  }
  # Where the labels' brackets close when `print()` shows the whole vector.
  label_end <- function(x) {
    max_print <- getOption("max.print")
    n_print <- if (length(x) > max_print + 1) max_print else length(x)
    as.vector(regexpr(
      "]",
      capture.output(print(x[seq_len(n_print)], quote = FALSE))[[1]]
    ))
  }
  expect_head <- function(x, max_lines) {
    out <- capture.output(print_cli_lines(x, max_lines, "+ omitted\n"))
    expect_identical(out, reference(x, max_lines))
    if (floor(max_lines) > 0) {
      expect_identical(as.vector(regexpr("]", out[[1]])), label_end(x))
    }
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
  odd <- c("tab\there", "back\\slash", "c1\u0085", invalid, "", "\u6f22\u5b57")
  vectors <- list(
    chr = chr,
    odd_first = c(odd, chr),
    odd_late = c(chr[1:20], odd, chr),
    num = c(1:299, 123456.5),
    int = 1:1234
  )

  for (x in vectors) {
    for (width in c(14, 45, 80)) {
      for (max_lines in c(0, 1, 2.5, 4)) {
        for (max_print in c(99999, 100, 50)) {
          withr::local_options(width = width, max.print = max_print)
          expect_head(x, max_lines)
        }
      }
    }
  }
  # Everything fits.
  expect_head(chr[1:3], 4)
})

test_that("truncated printing falls back to printing everything and keeping the head", {
  expect_first <- function(x, max_lines) {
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
  withr::local_options(width = 45)
  chr <- c(paste0("a", 1:20), strrep("\u00e9", 3), paste0("b", 1:2000))

  # `print()` sizes strings marked as bytes narrower than it shows them.
  bytes <- "caf\xe9"
  Encoding(bytes) <- "bytes"
  expect_first(c(bytes, chr), 2)

  # Named vectors print their names.
  expect_first(stats::setNames(chr, chr), 2)

  # Indenting the labels would need a width below the smallest allowed.
  withr::local_options(width = 10)
  expect_first(chr, 2)

  # Outside UTF-8, non-ASCII strings print as `<U+00E9>`.
  withr::local_options(width = 45)
  withr::local_locale(c(LC_CTYPE = "C"))
  expect_first(chr, 2)
  withr::local_options(max.print = 20)
  expect_first(chr, 10)
})

test_that("truncated printing formats only the elements it can show", {
  requested <- integer()
  elements <- function(i) {
    requested <<- c(requested, i)
    paste0("e", i)
  }
  withr::local_options(width = 40)
  out <- capture.output(print_cli_lines(elements, 2, "+ omitted\n", n = 1e6))
  expect_length(out, 3)
  # One call, for a prefix no longer than a line's width per line.
  expect_identical(requested, seq_len(length(requested)))
  expect_lte(length(requested), 80)
})

#' Create graphs from a bipartite adjacency matrix
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `graph.incidence()` was renamed to [graph_from_biadjacency_matrix()] to create a more
#' consistent API.
#' @inheritParams graph_from_biadjacency_matrix
#' @keywords internal
#' @export
graph.incidence <- function(
  incidence,
  directed = FALSE,
  mode = c("all", "out", "in", "total"),
  multiple = FALSE,
  weighted = NULL,
  add.names = NULL
) {
  # nocov start
  lifecycle::deprecate_warn(
    "2.0.0",
    "graph.incidence()",
    "graph_from_biadjacency_matrix()"
  )
  graph_from_biadjacency_matrix(
    incidence = incidence,
    directed = directed,
    mode = mode,
    multiple = multiple,
    weighted = weighted,
    add.names = add.names
  )
} # nocov end

## ----------------------------------------------------------------
##
##   IGraph R package
##   Copyright (C) 2005-2014  Gabor Csardi <csardi.gabor@gmail.com>
##   334 Harvard street, Cambridge, MA 02139 USA
##
##   This program is free software; you can redistribute it and/or modify
##   it under the terms of the GNU General Public License as published by
##   the Free Software Foundation; either version 2 of the License, or
##   (at your option) any later version.
##
##   This program is distributed in the hope that it will be useful,
##   but WITHOUT ANY WARRANTY; without even the implied warranty of
##   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
##   GNU General Public License for more details.
##
##   You should have received a copy of the GNU General Public License
##   along with this program; if not, write to the Free Software
##   Foundation, Inc.,  51 Franklin Street, Fifth Floor, Boston, MA
##   02110-1301 USA
##
## -----------------------------------------------------------------

# adjust edgelist according to directionality of edges
modify_edgelist <- function(el, mode, directed) {
  if (!directed || mode == "out") {
    # No adjustment needed
    return(el)
  }
  reversed_edges <- el[, c(2, 1, 3)]
  if (mode == "in") {
    return(reversed_edges)
  }
  rbind(el, reversed_edges)
}

graph_incidence_build <- function(
  incidence,
  directed = FALSE,
  mode = "out",
  multiple = FALSE,
  weighted = NULL
) {
  num_rows <- nrow(incidence)
  num_cols <- ncol(incidence)

  # Handle dense unweighted matrices first
  if (!inherits(incidence, "Matrix") && is.null(weighted)) {
    res <- biadjacency_impl(
      incidence = incidence,
      directed = directed,
      mode = mode,
      multiple = multiple
    )
    return(set_vertex_attr(res$graph, "type", value = res$types))
  }

  # Convert to sparse matrix if not already sparse
  if (!inherits(incidence, "Matrix")) {
    requireNamespace("Matrix", quietly = TRUE)
    incidence <- as(incidence, "dgCMatrix")
  }

  el <- mysummary(incidence)
  el[, 2] <- el[, 2] + num_rows
  el <- as.matrix(el)

  el <- modify_edgelist(el, mode, directed)

  # Construct the graph object from processed edgelist
  if (!is.null(weighted)) {
    # Handle weighted edges
    res <- make_empty_graph(n = num_rows + num_cols, directed = directed)
    weight_attr <- list(el[, 3])
    names(weight_attr) <- weighted
    res <- add_edges(
      res,
      edges = edgelist_to_vertex_pairs(el[, 1:2]),
      attr = weight_attr
    )
  } else {
    # Handle unweighted edges, replicating rows for multiple edges
    el <- el[rep(seq_len(nrow(el)), times = el[, 3]), 1:2]
    res <- make_graph(
      n = num_rows + num_cols,
      edgelist_to_vertex_pairs(el),
      directed = directed
    )
  }

  set_vertex_attr(
    res,
    "type",
    value = c(rep(FALSE, num_rows), rep(TRUE, num_cols))
  )
}


#' Create graphs from a bipartite adjacency matrix
#'
#' `graph_from_biadjacency_matrix()` creates a bipartite igraph graph from an incidence
#' matrix.
#'
#' Bipartite graphs have a \sQuote{`type`} vertex attribute in igraph,
#' this is boolean and `FALSE` for the vertices of the first kind and
#' `TRUE` for vertices of the second kind.
#'
#' `graph_from_biadjacency_matrix()` can operate in two modes, depending on the
#' `multiple` argument. If it is `FALSE` then a single edge is
#' created for every non-zero element in the bipartite adjacency matrix. If
#' `multiple` is `TRUE`, then the matrix elements are rounded up to
#' the closest non-negative integer to get the number of edges to create
#' between a pair of vertices.
#'
#' @param incidence The input bipartite adjacency matrix. It can also be a sparse matrix
#'   from the `Matrix` package.
#' @inheritParams rlang::args_dots_empty
#' @param directed Logical, whether to create a directed graph.
#' @param mode A character constant, defines the direction of the edges in
#'   directed graphs, ignored for undirected graphs. If \sQuote{`out`}, then
#'   edges go from vertices of the first kind (corresponding to rows in the
#'   bipartite adjacency matrix) to vertices of the second kind (columns in the incidence
#'   matrix). If \sQuote{`in`}, then the opposite direction is used. If
#'   \sQuote{`all`} or \sQuote{`total`}, then mutual edges are created.
#' @param multiple Logical, specifies how to interpret the matrix
#'   elements. See details below.
#' @param weighted This argument specifies whether to create a weighted graph
#'   from the bipartite adjacency matrix. If it is `NULL` then an unweighted graph is
#'   created and the `multiple` argument is used to determine the edges of
#'   the graph. If it is a character constant then for every non-zero matrix
#'   entry an edge is created and the value of the entry is added as an edge
#'   attribute named by the `weighted` argument. If it is `TRUE` then a
#'   weighted graph is created and the name of the edge attribute will be
#'   \sQuote{`weight`}.
#' @param add_names A character constant, `NA` or `NULL`.
#'   `graph_from_biadjacency_matrix()` can add the row and column names of the incidence
#'   matrix as vertex attributes. If this argument is `NULL` (the default)
#'   and the bipartite adjacency matrix has both row and column names, then these are added
#'   as the \sQuote{`name`} vertex attribute. If you want a different vertex
#'   attribute for this, then give the name of the attributes as a character
#'   string. If this argument is `NA`, then no vertex attributes (other than
#'   type) will be added.
#' @return A bipartite igraph graph. In other words, an igraph graph that has a
#'   vertex attribute `type`.
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @seealso [make_bipartite_graph()] for another way to create bipartite
#' graphs
#' @keywords graphs
#' @examples
#'
#' inc <- matrix(sample(0:1, 15, repl = TRUE), 3, 5)
#' colnames(inc) <- letters[1:5]
#' rownames(inc) <- LETTERS[1:3]
#' graph_from_biadjacency_matrix(inc)
#'
#' @details
#' Some authors refer to the bipartite adjacency matrix as the
#' "bipartite incidence matrix". igraph 1.6.0 and later does not use
#' this naming to avoid confusion with the edge-vertex incidence matrix.
#' @family biadjacency
#' @export
graph_from_biadjacency_matrix <- function(
  incidence,
  ...,
  directed = FALSE,
  mode = c("all", "out", "in", "total"),
  multiple = FALSE,
  weighted = NULL,
  add_names = NULL
) {
  # BEGIN GENERATED ARG_HANDLE: graph_from_biadjacency_matrix, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    .arg_ambiguous <- base::intersect(base::names(base::substitute(...())), base::c("m"))
    if (base::length(.arg_ambiguous) > 0L) cli::cli_abort("Argument {.arg {(.arg_ambiguous[[1L]])}} matches multiple arguments of {.fn graph_from_biadjacency_matrix}.")
    # Pre-3.0.0 signature: graph_from_biadjacency_matrix(incidence, directed, mode, multiple, weighted, add.names)
    .old_signature <- function(directed, mode, multiple, weighted, add.names, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn graph_from_biadjacency_matrix}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn graph_from_biadjacency_matrix}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(directed)) base::c(directed = "directed"),
        if (!base::missing(mode)) base::c(mode = "mode"),
        if (!base::missing(multiple)) base::c(multiple = "multiple"),
        if (!base::missing(weighted)) base::c(weighted = "weighted"),
        if (!base::missing(add.names)) base::c(add_names = "add.names")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(directed)) "directed",
      if (!base::missing(mode)) "mode",
      if (!base::missing(multiple)) "multiple",
      if (!base::missing(weighted)) "weighted"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      .arg_conflict <- base::intersect(.arg_names, base::c(
        if (!base::missing(add_names)) "add_names"
      ))
      if (base::length(.arg_conflict) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn graph_from_biadjacency_matrix} was supplied more than once.", i = "Pass it exactly once, by its new name {.arg {(.arg_conflict)}}."))
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("directed", "mode", "multiple", "weighted", "add.names")[base::pmatch(.arg_tags, base::c("directed", "mode", "multiple", "weighted", "add.names"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `graph_from_biadjacency_matrix()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  graph_from_biadjacency_matrix(", base::paste(base::c("incidence", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    graph_from_biadjacency_matrix(", base::paste(base::c("incidence", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  # Argument checks
  ensure_no_na(incidence, "biadjacency matrix")
  directed <- as.logical(directed)
  mode <- igraph_match_arg(mode)

  multiple <- as.logical(multiple)

  if (!is.null(weighted)) {
    if (is.logical(weighted) && weighted) {
      if (multiple) {
        cli::cli_abort(c(
          "{.arg multiple} and {.arg weighted} cannot be both {.code TRUE}.",
          "igraph either interprets numbers larger than 1 as weights or as multiplicities, but it cannot be both."
        ))
      }
      weighted <- "weight"
    }
    if (is.logical(weighted) && !weighted) {
      cli::cli_abort(c(
        "{.arg weighted} can't be {.code FALSE}.",
        i = "See {.help graph_from_biadjacency_matrix}'s manual page."
      ))
    }
    if (!is.character(weighted)) {
      cli::cli_abort(c(
        "{.arg weighted} can't be {.obj_type_friendly {weighted}}.",
        i = "See {.help graph_from_biadjacency_matrix}'s manual page."
      ))
    }
  }

  res <- graph_incidence_build(
    incidence,
    directed = directed,
    mode = mode,
    multiple = multiple,
    weighted = weighted
  )

  ## Add names
  if (is.null(add_names)) {
    if (!is.null(rownames(incidence)) && !is.null(colnames(incidence))) {
      add_names <- "name"
    } else {
      add_names <- NA
    }
  } else if (!is.na(add_names)) {
    if (is.null(rownames(incidence)) || is.null(colnames(incidence))) {
      cli::cli_warn(
        "Cannot add row- and column names, at least one of them is missing."
      )
      add_names <- NA
    }
  }
  if (!is.na(add_names)) {
    res <- set_vertex_attr(
      res,
      add_names,
      value = c(rownames(incidence), colnames(incidence))
    )
  }
  res
}
#' Graph from incidence matrix
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `graph_from_incidence_matrix()` was renamed to [graph_from_biadjacency_matrix()] to create a more
#' consistent API.
#' @inheritParams graph_from_biadjacency_matrix
#' @keywords internal
#' @details
#' Some authors refer to the bipartite adjacency matrix as the
#' "bipartite incidence matrix". igraph 1.6.0 and later does not use
#' this naming to avoid confusion with the edge-vertex incidence matrix.
#' @export
from_incidence_matrix <- function(...) {
  # nocov start
  lifecycle::deprecate_warn(
    "1.6.0",
    "graph_from_incidence_matrix()",
    "graph_from_biadjacency_matrix()"
  )
  graph_from_biadjacency_matrix(...)
} # nocov end
#' From incidence matrix
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `graph_from_incidence_matrix()` was renamed to [graph_from_biadjacency_matrix()] to create a more
#' consistent API.
#' @inheritParams graph_from_biadjacency_matrix
#' @keywords internal
#' @details
#' Some authors refer to the bipartite adjacency matrix as the
#' "bipartite incidence matrix". igraph 1.6.0 and later does not use
#' this naming to avoid confusion with the edge-vertex incidence matrix.
#' @export
graph_from_incidence_matrix <- function(...) {
  # nocov start
  lifecycle::deprecate_warn(
    "1.6.0",
    "graph_from_incidence_matrix()",
    "graph_from_biadjacency_matrix()"
  )
  graph_from_biadjacency_matrix(...)
} # nocov end

#' Check whether a graph is directed
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `is.directed()` was renamed to [is_directed()] to create a more
#' consistent API.
#' @inheritParams is_directed
#' @keywords internal
#' @export
is.directed <- function(graph) {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "is.directed()", "is_directed()")
  is_directed(graph = graph)
} # nocov end

#' Delete vertices from a graph
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `delete.vertices()` was renamed to [delete_vertices()] to create a more
#' consistent API.
#' @inheritParams delete_vertices
#' @keywords internal
#' @export
delete.vertices <- function(graph, v) {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "delete.vertices()", "delete_vertices()")
  delete_vertices(graph = graph, vertices = v)
} # nocov end

#' Delete edges from a graph
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `delete.edges()` was renamed to [delete_edges()] to create a more
#' consistent API.
#' @inheritParams delete_edges
#' @keywords internal
#' @export
delete.edges <- function(graph, edges) {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "delete.edges()", "delete_edges()")
  delete_edges(graph = graph, edges = edges)
} # nocov end

#' Add vertices to a graph
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `add.vertices()` was renamed to [add_vertices()] to create a more
#' consistent API.
#' @inheritParams add_vertices
#' @keywords internal
#' @export
add.vertices <- function(graph, nv, ..., attr = list()) {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "add.vertices()", "add_vertices()")
  add_vertices(graph = graph, nv = nv, attr = attr, ...)
} # nocov end

#' Add edges to a graph
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `add.edges()` was renamed to [add_edges()] to create a more
#' consistent API.
#' @inheritParams add_edges
#' @keywords internal
#' @export
add.edges <- function(graph, edges, ..., attr = list()) {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "add.edges()", "add_edges()")
  add_edges(graph = graph, edges = edges, attr = attr, ...)
} # nocov end
#   IGraph R package
#   Copyright (C) 2005-2012  Gabor Csardi <csardi.gabor@gmail.com>
#   334 Harvard street, Cambridge, MA 02139 USA
#
#   This program is free software; you can redistribute it and/or modify
#   it under the terms of the GNU General Public License as published by
#   the Free Software Foundation; either version 2 of the License, or
#   (at your option) any later version.
#
#   This program is distributed in the hope that it will be useful,
#   but WITHOUT ANY WARRANTY; without even the implied warranty of
#   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#   GNU General Public License for more details.
#
#   You should have received a copy of the GNU General Public License
#   along with this program; if not, write to the Free Software
#   Foundation, Inc.,  51 Franklin Street, Fifth Floor, Boston, MA
#   02110-1301 USA
#
###################################################################

###################################################################
# Structure building
###################################################################

#' Add edges to a graph
#'
#' The new edges are given as a vertex sequence, e.g. internal
#' numeric vertex IDs, or vertex names. The first edge points from
#' `edges[1]` to `edges[2]`, the second from `edges[3]`
#' to `edges[4]`, etc.
#'
#' If attributes are supplied, and they are not present in the graph,
#' their values for the original edges of the graph are set to
#' `NA` for atomic attributes and `NULL` for list attributes.
#' Attributes that are present in the graph but not supplied
#' are set to `NA` for the new edges, also if they are list attributes.
#'
#' @param graph The input graph
#' @param edges The edges to add. Either a two-column matrix or data frame, each
#'   row giving the two endpoints of an edge, or a vertex sequence with an even
#'   number of vertices, interpreted pairwise (the first and second vertices
#'   form the first edge, the third and fourth the second edge, etc.).
#' @param ... Additional arguments, they must be named,
#'   and they will be added as edge attributes, for the newly added
#'   edges. See also details below.
#' @param attr A named list, its elements will be added
#'   as edge attributes, for the newly added edges. See also details
#'   below.
#' @return The graph, with the edges (and attributes) added.
#'
#' @export
#'
#' @family functions for manipulating graph structure
#'
#' @examples
#' g <- make_empty_graph(n = 5, directed = TRUE) %>%
#'   add_edges(c(
#'     1, 2,
#'     2, 3,
#'     3, 4,
#'     4, 5
#'   )) %>%
#'   set_edge_attr("color", value = "red") %>%
#'   add_edges(c(5, 1), color = "green")
#' E(g)[[]]
#' plot(g)
#'
#' # Missing values for attributes that only some edges have
#' g <- make_ring(3) %>%
#'   set_edge_attr("weight", value = 1:3) %>%
#'   add_edges(c(1, 1), label = list(c("a", "b")))
#' edge_attr(g)
add_edges <- function(graph, edges, ..., attr = list()) {
  ensure_igraph(graph)

  attrs <- list(...)
  attrs <- append(attrs, attr)
  nam <- names(attrs)
  if (length(attrs) != 0 && (is.null(nam) || !all(nzchar(nam)))) {
    cli::cli_abort("All attributes must be named.")
  }

  edges <- edge_pairs_arg(edges, arg = "edges", fn = "add_edges")

  edges.orig <- ecount(graph)
  graph <- add_edges_impl(
    graph = graph,
    edges = edges
  )
  edges.new <- ecount(graph)

  if (edges.new - edges.orig != 0) {
    idx <- seq(edges.orig + 1, edges.new)
  } else {
    idx <- numeric()
  }

  for (i in seq(attrs)) {
    attr <- attrs[[nam[i]]]
    if (!is.null(attr)) {
      graph <- set_edge_attr(graph, nam[[i]], idx, attr)
    }
  }

  graph
}

#' Add vertices to a graph
#'
#' If attributes are supplied, and they are not present in the graph,
#' their values for the original vertices of the graph are set to
#' `NA` for atomic attributes and `NULL` for list attributes.
#' Attributes that are present in the graph but not supplied
#' are set to `NA` for the new vertices, also if they are list attributes.
#'
#' @param graph The input graph.
#' @param nv The number of vertices to add.
#' @param ... Additional arguments, they must be named,
#'   and they will be added as vertex attributes, for the newly added
#'   vertices. See also details below.
#' @param attr A named list, its elements will be added
#'   as vertex attributes, for the newly added vertices. See also details
#'   below.
#' @return The graph, with the vertices (and attributes) added.
#'
#' @family functions for manipulating graph structure
#'
#' @export
#' @examples
#' g <- make_empty_graph(directed = TRUE) %>%
#'   add_vertices(3, color = "red") %>%
#'   add_vertices(2, color = "green") %>%
#'   add_edges(c(
#'     1, 2,
#'     2, 3,
#'     3, 4,
#'     4, 5
#'   ))
#' g
#' V(g)[[]]
#' plot(g)
add_vertices <- function(graph, nv, ..., attr = list()) {
  ensure_igraph(graph)

  attrs <- list(...)
  attrs <- append(attrs, attr)
  nam <- names(attrs)
  if (length(attrs) != 0 && (is.null(nam) || !all(nzchar(nam)))) {
    cli::cli_abort("All attributes must be named.")
  }

  vertices.orig <- vcount(graph)
  graph <- add_vertices_impl(
    graph = graph,
    nv = nv
  )
  vertices.new <- vcount(graph)

  if (vertices.new - vertices.orig != 0) {
    idx <- seq(vertices.orig + 1, vertices.new)
  } else {
    idx <- numeric()
  }

  for (i in seq(attrs)) {
    attr <- attrs[[nam[i]]]
    if (!is.null(attr)) {
      graph <- set_vertex_attr(graph, nam[[i]], idx, attr)
    }
  }

  graph
}

#' Delete edges from a graph
#'
#' @param graph The input graph.
#' @param edges The edges to remove, specified as an edge sequence. Typically
#'   this is either a numeric vector containing edge IDs, or a character vector
#'   containing the IDs or names of the source and target vertices, separated by
#'   `|`. Among multiple edges between the same two vertices, `"a|b"` removes
#'   the one with the lowest edge ID.
#'   A two-column matrix or data frame is also accepted, each row giving the
#'   two endpoints of an edge to remove.
#' @return The graph, with the edges removed.
#'
#' @family functions for manipulating graph structure
#'
#' @export
#' @examples
#' g <- make_ring(10) %>%
#'   delete_edges(seq(1, 9, by = 2))
#' g
#'
#' g <- make_ring(10) %>%
#'   delete_edges("10|1")
#' g
#'
#' g <- make_ring(5)
#' g <- delete_edges(g, get_edge_ids(g, c(1, 5, 4, 5)))
#' g
delete_edges <- function(graph, edges) {
  ensure_igraph(graph)
  if (is_legacy_edge_matrix(edges)) {
    # Matrices used to be read as edge IDs here.
    warn_legacy_edge_matrix(edges, "edges", "delete_edges")
    edges <- c(edges)
  } else if (is.data.frame(edges) || inherits(edges, "matrix")) {
    edges <- get_edge_ids(graph, edges, error = TRUE)
  }
  delete_edges_impl(
    graph = graph,
    edges = edges
  )
}

#' Delete vertices from a graph
#'
#' @param graph The input graph.
#' @param vertices The vertices to remove, a vertex sequence.
#' @param v `r lifecycle::badge("deprecated")` Use `vertices` instead.
#' @return The graph, with the vertices removed.
#'
#' @family functions for manipulating graph structure
#'
#' @export
#' @examples
#' g <- make_ring(10) %>%
#'   set_vertex_attr("name", value = LETTERS[1:10])
#' g
#' V(g)
#'
#' g2 <- delete_vertices(g, c(1, 5)) %>%
#'   delete_vertices("B")
#' g2
#' V(g2)
delete_vertices <- function(graph, vertices, v = deprecated()) {
  if (lifecycle::is_present(v)) {
    if (!missing(vertices)) {
      cli::cli_abort(c(
        "Argument {.arg vertices} of {.fn delete_vertices} was supplied more than once.",
        i = "It was also supplied via its legacy name {.arg v}."
      ))
    }
    lifecycle::deprecate_soft(
      "3.0.0",
      "delete_vertices(v = )",
      "delete_vertices(vertices = )"
    )
    vertices <- v
  }

  delete_vertices_impl(
    graph = graph,
    vertices = vertices
  )
}

###################################################################
# Structure query
###################################################################

#' The size of the graph (number of edges)
#'
#' `ecount()` and `gsize()` are aliases.
#'
#' @param graph The graph.
#' @return Numeric scalar, the number of edges.
#'
#' @family structural queries
#'
#' @export
#' @examples
#' g <- sample_gnp(100, 2 / 100)
#' gsize(g)
#' ecount(g)
#'
#' # Number of edges in a G(n,p) graph
#' replicate(100, sample_gnp(10, 1 / 2), simplify = FALSE) %>%
#'   vapply(gsize, 0) %>%
#'   hist()
gsize <- function(graph) {
  ecount_impl(
    graph = graph
  )
}
#' @rdname gsize
#' @export
ecount <- gsize

#' Neighboring (adjacent) vertices in a graph
#'
#' A vertex is a neighbor of another one (in other words, the two
#' vertices are adjacent), if they are incident to the same edge.
#'
#' @param graph The input graph.
#' @param vertex The vertex of which the adjacent vertices are queried.
#' @inheritParams rlang::args_dots_empty
#' @param mode Whether to query outgoing (\sQuote{out}), incoming
#'   (\sQuote{in}) edges, or both types (\sQuote{all}). This is
#'   ignored for undirected graphs.
#' @param v `r lifecycle::badge("deprecated")` Use `vertex` instead.
#' @return A vertex sequence containing the neighbors of the input vertex.
#'
#' @family structural queries
#'
#' @export
#' @examples
#' g <- make_graph("Zachary")
#' n1 <- neighbors(g, 1)
#' n34 <- neighbors(g, 34)
#' intersection(n1, n34)
neighbors <- function(
  graph,
  vertex,
  ...,
  mode = c("out", "in", "all", "total"),
  v = deprecated()
) {
  # BEGIN GENERATED ARG_HANDLE: neighbors, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (!base::missing(v)) {
    # Pre-3.0.0 signature: neighbors(graph, v, mode)
    .legacy_signature <- function(graph, v, mode, ...) {
      base::list(env = base::environment(), n_extra = ...length(), extra = base::as.character(base::names(base::substitute(...()))), recovered = base::c(
        if (!base::missing(graph)) base::c(graph = "graph"),
        if (!base::missing(v)) base::c(vertex = "v"),
        if (!base::missing(mode)) base::c(mode = "mode")
      ))
    }
    .arg_call <- base::sys.call()
    .arg_call[[1L]] <- .legacy_signature
    .arg_handle <- base::eval(.arg_call, base::parent.frame())
    .arg_extra <- .arg_handle$extra
    if (.arg_handle$n_extra > base::sum(base::nzchar(.arg_extra))) cli::cli_abort("Too many arguments passed to {.fn neighbors}.")
    .arg_explicit <- base::c("graph", "vertex", "mode", "v")[base::pmatch(.arg_extra, base::c("graph", "vertex", "mode", "v"), duplicates.ok = TRUE)]
    if (base::anyNA(.arg_explicit)) cli::cli_abort("Unexpected argument passed to {.fn neighbors}: {.arg {(.arg_extra[base::is.na(.arg_explicit)])}}.")
    .arg_recovered <- .arg_handle$recovered
    .arg_names <- base::names(.arg_recovered)
    .arg_conflict <- base::intersect(.arg_names, .arg_explicit)
    if (base::length(.arg_conflict) > 0L) {
      .arg_conflict <- .arg_conflict[[1L]]
      .arg_via <- .arg_recovered[[.arg_conflict]]
      cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn neighbors} was supplied more than once.", i = if (base::is.element(.arg_via, base::names(.arg_call))) "It was also supplied via its legacy name {.arg {(.arg_via)}}." else "It was also passed by position, as {.arg {(.arg_via)}} of the old signature."))
    }
    for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
    if (!base::missing(v)) lifecycle::deprecate_soft("3.0.0", "neighbors(v = )", "neighbors(vertex = )")
    .arg_tail <- .arg_recovered[base::is.element(.arg_recovered, base::c("mode"))]
    .arg_tail <- .arg_tail[!base::is.element(.arg_tail, base::names(.arg_call)) | base::names(.arg_tail) != .arg_tail]
    if (base::length(.arg_tail) > 0L) {
      .arg_shown <- base::ifelse(base::is.element(.arg_tail, base::names(.arg_call)), base::paste0(.arg_tail, " = "), .arg_tail)
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `neighbors()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  neighbors(", base::paste(base::c("graph", "vertex", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    neighbors(", base::paste(base::c("graph", "vertex", base::paste0(base::names(.arg_tail), " = ")), collapse = ", "), ")")
        )
      )
    }
  } else if (...length() > 0L) {
    # Pre-3.0.0 signature: neighbors(graph, v, mode)
    .old_signature <- function(mode, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn neighbors}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn neighbors}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(mode)) base::c(mode = "mode")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(mode)) "mode"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("mode")[base::pmatch(.arg_tags, base::c("mode"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `neighbors()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  neighbors(", base::paste(base::c("graph", "vertex", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    neighbors(", base::paste(base::c("graph", "vertex", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  ensure_igraph(graph)
  mode <- igraph_match_arg(mode)

  vertex <- as_igraph_single_vs(graph, vertex)

  neighbors_impl(
    graph = graph,
    vid = vertex,
    mode = mode
  )
}

#' Incident edges of a vertex in a graph
#'
#' @param graph The input graph.
#' @param vertex The vertex of which the incident edges are queried.
#' @inheritParams neighbors
#' @inheritParams rlang::args_dots_empty
#' @return An edge sequence containing the incident edges of
#'   the input vertex.
#'
#' @family structural queries
#'
#' @export
#' @examples
#' g <- make_graph("Zachary")
#' incident(g, 1)
#' incident(g, 34)
incident <- function(
  graph,
  vertex,
  ...,
  mode = c("all", "out", "in", "total"),
  v = deprecated()
) {
  # BEGIN GENERATED ARG_HANDLE: incident, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (!base::missing(v)) {
    # Pre-3.0.0 signature: incident(graph, v, mode)
    .legacy_signature <- function(graph, v, mode, ...) {
      base::list(env = base::environment(), n_extra = ...length(), extra = base::as.character(base::names(base::substitute(...()))), recovered = base::c(
        if (!base::missing(graph)) base::c(graph = "graph"),
        if (!base::missing(v)) base::c(vertex = "v"),
        if (!base::missing(mode)) base::c(mode = "mode")
      ))
    }
    .arg_call <- base::sys.call()
    .arg_call[[1L]] <- .legacy_signature
    .arg_handle <- base::eval(.arg_call, base::parent.frame())
    .arg_extra <- .arg_handle$extra
    if (.arg_handle$n_extra > base::sum(base::nzchar(.arg_extra))) cli::cli_abort("Too many arguments passed to {.fn incident}.")
    .arg_explicit <- base::c("graph", "vertex", "mode", "v")[base::pmatch(.arg_extra, base::c("graph", "vertex", "mode", "v"), duplicates.ok = TRUE)]
    if (base::anyNA(.arg_explicit)) cli::cli_abort("Unexpected argument passed to {.fn incident}: {.arg {(.arg_extra[base::is.na(.arg_explicit)])}}.")
    .arg_recovered <- .arg_handle$recovered
    .arg_names <- base::names(.arg_recovered)
    .arg_conflict <- base::intersect(.arg_names, .arg_explicit)
    if (base::length(.arg_conflict) > 0L) {
      .arg_conflict <- .arg_conflict[[1L]]
      .arg_via <- .arg_recovered[[.arg_conflict]]
      cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn incident} was supplied more than once.", i = if (base::is.element(.arg_via, base::names(.arg_call))) "It was also supplied via its legacy name {.arg {(.arg_via)}}." else "It was also passed by position, as {.arg {(.arg_via)}} of the old signature."))
    }
    for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
    if (!base::missing(v)) lifecycle::deprecate_soft("3.0.0", "incident(v = )", "incident(vertex = )")
    .arg_tail <- .arg_recovered[base::is.element(.arg_recovered, base::c("mode"))]
    .arg_tail <- .arg_tail[!base::is.element(.arg_tail, base::names(.arg_call)) | base::names(.arg_tail) != .arg_tail]
    if (base::length(.arg_tail) > 0L) {
      .arg_shown <- base::ifelse(base::is.element(.arg_tail, base::names(.arg_call)), base::paste0(.arg_tail, " = "), .arg_tail)
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `incident()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  incident(", base::paste(base::c("graph", "vertex", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    incident(", base::paste(base::c("graph", "vertex", base::paste0(base::names(.arg_tail), " = ")), collapse = ", "), ")")
        )
      )
    }
  } else if (...length() > 0L) {
    # Pre-3.0.0 signature: incident(graph, v, mode)
    .old_signature <- function(mode, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn incident}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn incident}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(mode)) base::c(mode = "mode")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(mode)) "mode"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("mode")[base::pmatch(.arg_tags, base::c("mode"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `incident()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  incident(", base::paste(base::c("graph", "vertex", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    incident(", base::paste(base::c("graph", "vertex", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  if (missing(mode)) {
    warn_mode_default(graph, "incident")
  }

  # For undirected graphs, mode doesn't matter, use "all"
  if (!is_directed(graph)) {
    mode <- "all"
  } else {
    mode <- igraph_match_arg(mode)
  }
  vertex <- as_igraph_single_vs(graph, vertex)

  incident_impl(
    graph = graph,
    vid = vertex,
    mode = mode
  )
}

#' Check whether a graph is directed
#'
#' @param graph The input graph
#' @return Logical, whether the graph is directed.
#'
#' @family structural queries
#'
#' @export
#' @examples
#' g <- make_ring(10)
#' is_directed(g)
#'
#' g2 <- make_ring(10, directed = TRUE)
#' is_directed(g2)
is_directed <- function(graph) {
  is_directed_impl(
    graph = graph
  )
}

#' Incident vertices of some graph edges
#'
#' @param graph The input graph
#' @param edges The sequence of edges to query
#' @param es `r lifecycle::badge("deprecated")` Use `edges` instead.
#' @inheritParams rlang::args_dots_empty
#' @param names Whether to return vertex names or
#'   numeric vertex IDs. By default vertex names are used.
#' @return A two column matrix of vertex names or vertex IDs.
#'
#' @aliases get.edges
#' @family structural queries
#'
#' @export
#' @importFrom stats na.omit
#' @examples
#' g <- make_ring(5)
#' ends(g, E(g))
ends <- function(
  graph,
  edges,
  ...,
  names = TRUE,
  es = deprecated()
) {
  # BEGIN GENERATED ARG_HANDLE: ends, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (!base::missing(es)) {
    # Pre-3.0.0 signature: ends(graph, es, names)
    .legacy_signature <- function(graph, es, names, ...) {
      base::list(env = base::environment(), n_extra = ...length(), extra = base::as.character(base::names(base::substitute(...()))), recovered = base::c(
        if (!base::missing(graph)) base::c(graph = "graph"),
        if (!base::missing(es)) base::c(edges = "es"),
        if (!base::missing(names)) base::c(names = "names")
      ))
    }
    .arg_call <- base::sys.call()
    .arg_call[[1L]] <- .legacy_signature
    .arg_handle <- base::eval(.arg_call, base::parent.frame())
    .arg_extra <- .arg_handle$extra
    if (.arg_handle$n_extra > base::sum(base::nzchar(.arg_extra))) cli::cli_abort("Too many arguments passed to {.fn ends}.")
    .arg_explicit <- base::c("graph", "edges", "names", "es")[base::pmatch(.arg_extra, base::c("graph", "edges", "names", "es"), duplicates.ok = TRUE)]
    if (base::anyNA(.arg_explicit)) cli::cli_abort("Unexpected argument passed to {.fn ends}: {.arg {(.arg_extra[base::is.na(.arg_explicit)])}}.")
    .arg_recovered <- .arg_handle$recovered
    .arg_names <- base::names(.arg_recovered)
    .arg_conflict <- base::intersect(.arg_names, .arg_explicit)
    if (base::length(.arg_conflict) > 0L) {
      .arg_conflict <- .arg_conflict[[1L]]
      .arg_via <- .arg_recovered[[.arg_conflict]]
      cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn ends} was supplied more than once.", i = if (base::is.element(.arg_via, base::names(.arg_call))) "It was also supplied via its legacy name {.arg {(.arg_via)}}." else "It was also passed by position, as {.arg {(.arg_via)}} of the old signature."))
    }
    for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
    if (!base::missing(es)) lifecycle::deprecate_soft("3.0.0", "ends(es = )", "ends(edges = )")
    .arg_tail <- .arg_recovered[base::is.element(.arg_recovered, base::c("names"))]
    .arg_tail <- .arg_tail[!base::is.element(.arg_tail, base::names(.arg_call)) | base::names(.arg_tail) != .arg_tail]
    if (base::length(.arg_tail) > 0L) {
      .arg_shown <- base::ifelse(base::is.element(.arg_tail, base::names(.arg_call)), base::paste0(.arg_tail, " = "), .arg_tail)
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `ends()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  ends(", base::paste(base::c("graph", "edges", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    ends(", base::paste(base::c("graph", "edges", base::paste0(base::names(.arg_tail), " = ")), collapse = ", "), ")")
        )
      )
    }
  } else if (...length() > 0L) {
    .arg_forbidden <- base::intersect(base::names(base::sys.call()), base::c("e"))
    if (base::length(.arg_forbidden) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_forbidden)}} matches multiple formal arguments of {.fn ends}.", i = "Spell out the full argument name."))
    # Pre-3.0.0 signature: ends(graph, es, names)
    .old_signature <- function(names, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn ends}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn ends}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(names)) base::c(names = "names")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(names)) "names"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("names")[base::pmatch(.arg_tags, base::c("names"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `ends()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  ends(", base::paste(base::c("graph", "edges", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    ends(", base::paste(base::c("graph", "edges", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  ensure_igraph(graph)

  res <- matrix(NA_integer_, ncol = length(edges), nrow = 2)

  if (length(edges) > 0) {
    edge_data <- edges_impl(
      graph = graph,
      eids = edges
    )
    res[, !is.na(edges)] <- edge_data
  }

  if (names && is_named(graph)) {
    res <- vertex_attr(graph, "name")[res]
  }

  matrix(res, ncol = 2, byrow = TRUE)
}

#' @export
get.edges <- function(graph, es) {
  ends(graph, es, names = FALSE)
}

# Flatten a pair of vertex vectors into the interleaved
# `c(from1, to1, from2, to2, ...)` form that the C layer expects.
#
# Used by internal callers instead of passing a matrix to `add_edges()` etc.,
# so that they do not depend on how matrices are interpreted there.
# Passing an n x 2 edge list directly is not enough:
# with exactly two edges it is a 2 x 2 matrix, which is ambiguous (#1827).
to_vertex_pairs <- function(from, to) {
  c(rbind(from, to))
}

# Flatten an n x 2 edge list matrix into the same interleaved form.
edgelist_to_vertex_pairs <- function(el) {
  c(t(el))
}

# Normalize the vertex pairs passed to an edge function.
# Data frames and n x 2 matrices are edge lists, one edge per row.
# Other matrices kept their old column-major meaning during the transition
# to edge lists (#1827), with a warning, so that callers can migrate first.
# `user_env` must be the environment of whoever passed the matrix,
# so that the warning names that package and not igraph.
edge_pairs_arg <- function(
  x,
  arg,
  fn,
  user_env = rlang::caller_env(2),
  call = rlang::caller_env()
) {
  if (is_legacy_edge_matrix(x)) {
    warn_legacy_edge_matrix(x, arg, fn, user_env = user_env)
    c(x)
  } else if (is.data.frame(x) || inherits(x, "matrix")) {
    el_to_vec(x, arg = arg, fn = fn, call = call)
  } else {
    x
  }
}

is_legacy_edge_matrix <- function(x) {
  inherits(x, "matrix") && (nrow(x) == 2 || ncol(x) != 2)
}

warn_legacy_edge_matrix <- function(
  x,
  arg,
  fn,
  user_env = rlang::caller_env(2)
) {
  details <- if (nrow(x) == 2 && ncol(x) == 2) {
    "A 2 times 2 matrix is ambiguous and is read column by column for now. Pass a data frame with two columns instead."
  } else if (nrow(x) == 2) {
    "It is read column by column for now. Transpose the matrix with t(), or pass a data frame with two columns."
  } else {
    "It is read column by column for now. Pass an n times 2 matrix or a data frame with two columns."
  }
  lifecycle::deprecate_warn(
    "3.0.0",
    paste0(
      fn,
      "(",
      arg,
      " = 'should be an n times 2 matrix with one edge per row')"
    ),
    details = details,
    user_env = user_env,
    always = TRUE
  )
}

el_to_vec <- function(
  x,
  arg = "vp",
  fn = "get_edge_ids",
  call = rlang::caller_env()
) {
  if (is.data.frame(x)) {
    if (length(x) < 2) {
      cli::cli_abort(
        "{.arg {arg}} must have two columns when supplied as a data frame, not {length(x)}.",
        call = call
      )
    }
    from <- x[[1]]
    to <- x[[2]]
    # Factor codes depend on each column's levels, so match by label instead.
    if (is.factor(from)) {
      from <- as.character(from)
    }
    if (is.factor(to)) {
      to <- as.character(to)
    }
    if (typeof(from) == typeof(to) || (is.numeric(from) && is.numeric(to))) {
      to_vertex_pairs(from, to)
    } else {
      cli::cli_abort(
        "The columns of the data.frame are of different type ({typeof(from)} and {typeof(to)}) ",
        call = call
      )
    }
  } else if (inherits(x, "matrix")) {
    dimx <- dim(x)
    nrow <- dimx[[1]]
    ncol <- dimx[[2]]
    if (nrow == 2 && ncol == 2) {
      lifecycle::deprecate_stop(
        "2.1.5",
        paste0(fn, "(", arg, " = 'is not allowed to be a 2 times 2 matrix')")
      )
    } else if (nrow == 2) {
      lifecycle::deprecate_stop(
        "2.1.5",
        paste0(
          fn,
          "(",
          arg,
          " = 'supplied as a matrix should be a n times 2 matrix, not 2 times n')"
        ),
        details = "either transpose the matrix with t() or convert it to a data.frame with two columns."
      )
    } else if (ncol == 2) {
      c(t(x))
    } else {
      cli::cli_abort(
        "{.args {arg}} was supplied as a {dimx[1]} times {dimx[2]} matrix. Only n times 2 matrices are allowed"
      )
    }
  } else if (is.vector(x)) {
    x
  } else {
    cli::cli_abort(
      "Only two-column data.frames and matrices, and vectors are allowed for {.args {arg}}",
      call = call
    )
  }
}


#' Find the edge IDs based on the incident vertices of the edges
#'
#' Find the edges in an igraph graph that have the specified end points. This
#' function handles multi-graph (graphs with multiple edges) and can consider
#' or ignore the edge directions in directed graphs.
#'
#' igraph vertex IDs are natural numbers, starting from one, up to the number
#' of vertices in the graph. Similarly, edges are also numbered from one, up to
#' the number of edges.
#'
#' This function allows finding the edges of the graph, via their incident
#' vertices.
#'
#' @param graph The input graph.
#' @param vp The incident vertices, given as a two-column data frame, two-column matrix,
#'   or vector of vertex IDs or symbolic vertex names.
#'   For a vector, the values are interpreted pairwise, i.e. the first and second are used for
#'   the first edge, the third and fourth for the second, etc.
#' @inheritParams rlang::args_dots_empty
#' @param directed Logical, whether to consider edge directions in
#'   directed graphs. This argument is ignored for undirected graphs.
#' @param error Logical, whether to report an error if an edge is not
#'   found in the graph. If `FALSE`, then no error is reported, and zero is
#'   returned for the non-existant edge(s).
#' @return A numeric vector of edge IDs, one for each pair of input vertices.
#'   If there is no edge in the input graph for a given pair of vertices, then
#'   zero is reported. (If the `error` argument is `FALSE`.)
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @export
#' @family structural queries
#'
#' @examples
#'
#' g <- make_ring(10)
#' ei <- get_edge_ids(g, c(1, 2, 4, 5))
#' E(g)[ei]
#'
#' ## non-existant edge
#' get_edge_ids(g, c(2, 1, 1, 4, 5, 4))
#'
#' ## For multiple edges, a single edge id is returned,
#' ## as many times as corresponding pairs in the vertex series.
#' g <- make_graph(rep(c(1, 2), 5), directed = TRUE)
#' eis <- get_edge_ids(g, c(1, 2, 1, 2))
#' eis
#' E(g)[eis]
#'
get_edge_ids <- function(
  graph,
  vp,
  ...,
  directed = TRUE,
  error = FALSE
) {
  # BEGIN GENERATED ARG_HANDLE: get_edge_ids, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: get_edge_ids(graph, vp, directed, error)
    .old_signature <- function(directed, error, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn get_edge_ids}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn get_edge_ids}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(directed)) base::c(directed = "directed"),
        if (!base::missing(error)) base::c(error = "error")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(directed)) "directed",
      if (!base::missing(error)) "error"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("directed", "error")[base::pmatch(.arg_tags, base::c("directed", "error"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `get_edge_ids()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  get_edge_ids(", base::paste(base::c("graph", "vp", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    get_edge_ids(", base::paste(base::c("graph", "vp", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  ensure_igraph(graph)

  vp <- el_to_vec(vp, call = rlang::current_env())

  get_eids_impl(
    graph,
    as_igraph_vs(graph, vp),
    directed,
    error
  )
}

#' Find the edge IDs based on the incident vertices of the edges
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `get.edge.ids()` was renamed to [get_edge_ids()] to create a more
#' consistent API.
#' @inheritParams get_edge_ids
#' @param multi
#'   `r lifecycle::badge("deprecated")`
#' @keywords internal
#' @export
get.edge.ids <- function(
  graph,
  vp,
  directed = TRUE,
  error = FALSE,
  multi = deprecated()
) {
  if (lifecycle::is_present(multi)) {
    if (isTRUE(multi)) {
      lifecycle::deprecate_stop("2.0.0", "get.edge.ids(multi = )")
    }

    lifecycle::deprecate_warn("2.0.0", "get.edge.ids(multi = )")
  }
  lifecycle::deprecate_warn("2.1.0", "get.edge.ids()", "get_edge_ids()")
  get_edge_ids(graph = graph, vp = vp, directed = directed, error = error)
}

#' Order (number of vertices) of a graph
#'
#' @description `vcount()` and `gorder()` are aliases.
#'
#' @param graph The graph
#' @return Number of vertices, numeric scalar.
#'
#' @family structural queries
#'
#' @export
#' @name gorder
#' @examples
#' g <- make_ring(10)
#' gorder(g)
#' vcount(g)
vcount <- function(graph) {
  as.numeric(vcount_impl(
    graph = graph
  ))
}

#' @export
#' @rdname gorder
gorder <- vcount

#' Adjacent vertices of multiple vertices in a graph
#'
#' This function is similar to [neighbors()], but it queries
#' the adjacent vertices for multiple vertices at once.
#'
#' @param graph Input graph.
#' @param vertices The vertices to query.
#' @param v `r lifecycle::badge("deprecated")` Use `vertices` instead.
#' @inheritParams neighbors
#' @inheritParams rlang::args_dots_empty
#' @return A list of vertex sequences.
#'
#' @family structural queries
#' @export
#' @examples
#' g <- make_graph("Zachary")
#' adjacent_vertices(g, c(1, 34))
adjacent_vertices <- function(
  graph,
  vertices,
  ...,
  mode = c("out", "in", "all", "total"),
  v = deprecated()
) {
  # BEGIN GENERATED ARG_HANDLE: adjacent_vertices, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (!base::missing(v)) {
    # Pre-3.0.0 signature: adjacent_vertices(graph, v, mode)
    .legacy_signature <- function(graph, v, mode, ...) {
      base::list(env = base::environment(), n_extra = ...length(), extra = base::as.character(base::names(base::substitute(...()))), recovered = base::c(
        if (!base::missing(graph)) base::c(graph = "graph"),
        if (!base::missing(v)) base::c(vertices = "v"),
        if (!base::missing(mode)) base::c(mode = "mode")
      ))
    }
    .arg_call <- base::sys.call()
    .arg_call[[1L]] <- .legacy_signature
    .arg_handle <- base::eval(.arg_call, base::parent.frame())
    .arg_extra <- .arg_handle$extra
    if (.arg_handle$n_extra > base::sum(base::nzchar(.arg_extra))) cli::cli_abort("Too many arguments passed to {.fn adjacent_vertices}.")
    .arg_explicit <- base::c("graph", "vertices", "mode", "v")[base::pmatch(.arg_extra, base::c("graph", "vertices", "mode", "v"), duplicates.ok = TRUE)]
    if (base::anyNA(.arg_explicit)) cli::cli_abort("Unexpected argument passed to {.fn adjacent_vertices}: {.arg {(.arg_extra[base::is.na(.arg_explicit)])}}.")
    .arg_recovered <- .arg_handle$recovered
    .arg_names <- base::names(.arg_recovered)
    .arg_conflict <- base::intersect(.arg_names, .arg_explicit)
    if (base::length(.arg_conflict) > 0L) {
      .arg_conflict <- .arg_conflict[[1L]]
      .arg_via <- .arg_recovered[[.arg_conflict]]
      cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn adjacent_vertices} was supplied more than once.", i = if (base::is.element(.arg_via, base::names(.arg_call))) "It was also supplied via its legacy name {.arg {(.arg_via)}}." else "It was also passed by position, as {.arg {(.arg_via)}} of the old signature."))
    }
    for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
    if (!base::missing(v)) lifecycle::deprecate_soft("3.0.0", "adjacent_vertices(v = )", "adjacent_vertices(vertices = )")
    .arg_tail <- .arg_recovered[base::is.element(.arg_recovered, base::c("mode"))]
    .arg_tail <- .arg_tail[!base::is.element(.arg_tail, base::names(.arg_call)) | base::names(.arg_tail) != .arg_tail]
    if (base::length(.arg_tail) > 0L) {
      .arg_shown <- base::ifelse(base::is.element(.arg_tail, base::names(.arg_call)), base::paste0(.arg_tail, " = "), .arg_tail)
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `adjacent_vertices()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  adjacent_vertices(", base::paste(base::c("graph", "vertices", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    adjacent_vertices(", base::paste(base::c("graph", "vertices", base::paste0(base::names(.arg_tail), " = ")), collapse = ", "), ")")
        )
      )
    }
  } else if (...length() > 0L) {
    # Pre-3.0.0 signature: adjacent_vertices(graph, v, mode)
    .old_signature <- function(mode, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn adjacent_vertices}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn adjacent_vertices}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(mode)) base::c(mode = "mode")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(mode)) "mode"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("mode")[base::pmatch(.arg_tags, base::c("mode"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `adjacent_vertices()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  adjacent_vertices(", base::paste(base::c("graph", "vertices", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    adjacent_vertices(", base::paste(base::c("graph", "vertices", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  ensure_igraph(graph)

  vv <- as_igraph_vs(graph, vertices) - 1
  mode <- switch(match.arg(mode), "out" = 1, "in" = 2, "all" = 3, "total" = 3)

  on.exit(.Call(Rx_igraph_finalizer))

  res <- .Call(Rx_igraph_adjacent_vertices, graph, vv, mode)
  res <- lapply(res, `+`, 1)

  if (igraph_opt("return.vs.es")) {
    res <- create_vs_list(graph, res)
  }

  if (is_named(graph)) {
    names(res) <- vertex_attr(graph, "name")[vv + 1]
  }

  res
}

#' Incident edges of multiple vertices in a graph
#'
#' This function is similar to [incident()], but it
#' queries multiple vertices at once.
#'
#' @param graph Input graph.
#' @param vertices The vertices to query
#' @param v `r lifecycle::badge("deprecated")` Use `vertices` instead.
#' @inheritParams neighbors
#' @inheritParams rlang::args_dots_empty
#' @return A list of edge sequences.
#'
#' @family structural queries
#' @export
#' @examples
#' g <- make_graph("Zachary")
#' incident_edges(g, c(1, 34))
incident_edges <- function(
  graph,
  vertices,
  ...,
  mode = c("out", "in", "all", "total"),
  v = deprecated()
) {
  # BEGIN GENERATED ARG_HANDLE: incident_edges, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (!base::missing(v)) {
    # Pre-3.0.0 signature: incident_edges(graph, v, mode)
    .legacy_signature <- function(graph, v, mode, ...) {
      base::list(env = base::environment(), n_extra = ...length(), extra = base::as.character(base::names(base::substitute(...()))), recovered = base::c(
        if (!base::missing(graph)) base::c(graph = "graph"),
        if (!base::missing(v)) base::c(vertices = "v"),
        if (!base::missing(mode)) base::c(mode = "mode")
      ))
    }
    .arg_call <- base::sys.call()
    .arg_call[[1L]] <- .legacy_signature
    .arg_handle <- base::eval(.arg_call, base::parent.frame())
    .arg_extra <- .arg_handle$extra
    if (.arg_handle$n_extra > base::sum(base::nzchar(.arg_extra))) cli::cli_abort("Too many arguments passed to {.fn incident_edges}.")
    .arg_explicit <- base::c("graph", "vertices", "mode", "v")[base::pmatch(.arg_extra, base::c("graph", "vertices", "mode", "v"), duplicates.ok = TRUE)]
    if (base::anyNA(.arg_explicit)) cli::cli_abort("Unexpected argument passed to {.fn incident_edges}: {.arg {(.arg_extra[base::is.na(.arg_explicit)])}}.")
    .arg_recovered <- .arg_handle$recovered
    .arg_names <- base::names(.arg_recovered)
    .arg_conflict <- base::intersect(.arg_names, .arg_explicit)
    if (base::length(.arg_conflict) > 0L) {
      .arg_conflict <- .arg_conflict[[1L]]
      .arg_via <- .arg_recovered[[.arg_conflict]]
      cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn incident_edges} was supplied more than once.", i = if (base::is.element(.arg_via, base::names(.arg_call))) "It was also supplied via its legacy name {.arg {(.arg_via)}}." else "It was also passed by position, as {.arg {(.arg_via)}} of the old signature."))
    }
    for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
    if (!base::missing(v)) lifecycle::deprecate_soft("3.0.0", "incident_edges(v = )", "incident_edges(vertices = )")
    .arg_tail <- .arg_recovered[base::is.element(.arg_recovered, base::c("mode"))]
    .arg_tail <- .arg_tail[!base::is.element(.arg_tail, base::names(.arg_call)) | base::names(.arg_tail) != .arg_tail]
    if (base::length(.arg_tail) > 0L) {
      .arg_shown <- base::ifelse(base::is.element(.arg_tail, base::names(.arg_call)), base::paste0(.arg_tail, " = "), .arg_tail)
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `incident_edges()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  incident_edges(", base::paste(base::c("graph", "vertices", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    incident_edges(", base::paste(base::c("graph", "vertices", base::paste0(base::names(.arg_tail), " = ")), collapse = ", "), ")")
        )
      )
    }
  } else if (...length() > 0L) {
    # Pre-3.0.0 signature: incident_edges(graph, v, mode)
    .old_signature <- function(mode, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn incident_edges}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn incident_edges}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(mode)) base::c(mode = "mode")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(mode)) "mode"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("mode")[base::pmatch(.arg_tags, base::c("mode"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `incident_edges()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  incident_edges(", base::paste(base::c("graph", "vertices", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    incident_edges(", base::paste(base::c("graph", "vertices", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  ensure_igraph(graph)

  vv <- as_igraph_vs(graph, vertices)
  res <- incident_edge_ids(graph, vv, match.arg(mode))

  if (igraph_opt("return.vs.es")) {
    res <- create_es_list(graph, res)
  }

  if (is_named(graph)) {
    names(res) <- vertex_attr(graph, "name")[vv]
  }

  res
}

# The IDs of the edges incident to each of `vertices`: a list of plain
# numeric vectors, for internal callers that want IDs, not edge sequences.
# `mode` is one of "out", "in", "all" and "total".
incident_edge_ids <- function(graph, vertices, mode) {
  vv <- as_igraph_vs(graph, vertices) - 1
  mode <- switch(mode, "out" = 1, "in" = 2, "all" = 3, "total" = 3)

  on.exit(.Call(Rx_igraph_finalizer))

  res <- .Call(Rx_igraph_incident_edges, graph, vv, mode)
  lapply(res, `+`, 1)
}

#' Invalidate the cache of a graph
#'
#' igraph graphs cache some basic properties (such as whether the graph is a
#' DAG or whether it is simple) in an internal data structure for faster
#' repeated queries. This function invalidates the cache, forcing a
#' recalculation of the cached properties the next time they are needed.
#'
#' You should not need to call this function during normal usage; however, it
#' may be useful for debugging cache-related issues. A tell-tale sign of an
#' invalid cache entry is when the result of a cached function (such as
#' \code{\link{is_dag}()} or \code{\link{is_simple}()}) changes after calling
#' this function.
#'
#' @param graph The graph whose cache is to be invalidated.
#' @return The graph with its cache invalidated. Since the graph is modified
#'   in place in R as well, you can also ignore the return value.
#'
#' @family low-level operations
#'
#' @export
#' @examples
#' g <- make_ring(10)
#' # Cache is populated when calling is_simple()
#' is_simple(g)
#' # Invalidate cache (for debugging purposes)
#' invalidate_cache(g)
#' # Result should be the same
#' is_simple(g)
invalidate_cache <- function(graph) {
  invalidate_cache_impl(
    graph = graph
  )
}

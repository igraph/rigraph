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
# Constructors
###################################################################

update_es_ref <- update_vs_ref <- function(graph) {
  env <- get_es_ref(graph)
  if (!is.null(env)) assign("me", graph, envir = env)
}

get_es_ref <- get_vs_ref <- function(graph) {
  if (is_igraph(graph) && !warn_version(graph)) {
    .Call(Rx_igraph_copy_env, graph)
  } else {
    NULL
  }
}

get_es_graph <- get_vs_graph <- function(seq) {
  at <- attr(seq, "env")
  if (inherits(at, "weakref")) {
    weak_ref_key(at)$me
  } else if (inherits(at, "environment")) {
    get("graph", envir = at)
  } else {
    NULL
  }
}

get_es_graph_id <- get_vs_graph_id <- function(seq) {
  new_g <- attr(seq, "graph")
  if (!is.null(new_g)) {
    new_g
  } else if (!is.null(attr(seq, "env"))) {
    get("graph", envir = attr(seq, "env"))
  } else {
    NULL
  }
}

#' Decide if two graphs are identical
#'
#' `identical_graphs()` compares igraph data structures,
#' not graphs in the mathematical sense.
#' It is meant for programming purposes, e.g. in tests.
#' To check whether two graphs have the same vertices and edges,
#' regardless of the order in which they are stored, use [equal_graphs()].
#'
#' Two graphs are considered identical by this function if and only if
#' they are represented in exactly the same way in the internal R
#' representation. This means that the two graphs must have the same
#' list of vertices and edges, in exactly the same order, with same
#' directedness, and the two graphs must also have identical graph, vertex and
#' edge attributes.
#'
#' This is similar to `identical` in the `base` package,
#' but it ignores the mutable piece of igraph objects; those might be
#' different even if the two graphs are identical.
#'
#' Attribute comparison can be turned off with the `attrs` parameter if
#' the attributes of the two graphs are allowed to be different.
#'
#' @param g1,g2 The two graphs
#' @inheritParams rlang::args_dots_empty
#' @param attrs Whether to compare the attributes of the graphs
#' @return Logical scalar
#' @seealso [equal_graphs()] to ignore the order of vertices and edges,
#'   [isomorphic()] to ignore vertex labels altogether.
#' @export
identical_graphs <- function(
  g1,
  g2,
  ...,
  attrs = TRUE
) {
  # BEGIN GENERATED ARG_HANDLE: identical_graphs, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: identical_graphs(g1, g2, attrs)
    .old_signature <- function(attrs, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn identical_graphs}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn identical_graphs}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(attrs)) base::c(attrs = "attrs")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(attrs)) "attrs"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("attrs")[base::pmatch(.arg_tags, base::c("attrs"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `identical_graphs()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  identical_graphs(", base::paste(base::c("g1", "g2", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    identical_graphs(", base::paste(base::c("g1", "g2", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  stopifnot(is_igraph(g1), is_igraph(g2))
  .Call(Rx_igraph_identical_graphs, g1, g2, as.logical(attrs))
}

#' Decide if two graphs are equal as labelled graphs
#'
#' @description
#' `r lifecycle::badge("experimental")`
#'
#' Two graphs are equal as labelled graphs if they have the same
#' directedness, the same vertices and the same edges.
#' `identical_graphs()` and `equal_graphs()` relate to each other like
#' [identical()] and [all.equal()] in base R:
#' `equal_graphs()` is the looser check.
#' Unlike [identical_graphs()], the order in which edges are stored does not
#' matter, and neither does the order of the vertices when they are matched
#' by name.
#' Unlike [isomorphic()], vertices are not relabelled.
#'
#' @details
#' Vertices can be identified by their ID or by their name,
#' and `use_names` controls which one is used.
#' If `use_names` is `TRUE` and both graphs have a `name` vertex attribute,
#' a vertex of `g1` corresponds to the vertex with the same name in `g2`,
#' wherever it is stored.
#' Vertex names must be unique in both graphs in this case.
#' Otherwise, the \eqn{i}-th vertex of `g1` corresponds to the
#' \eqn{i}-th vertex of `g2`.
#'
#' Two graphs have the same edges if every edge occurs equally often in both.
#' The order of the edges does not matter,
#' and neither does the order of the two endpoints of an undirected edge.
#'
#' Vertex attributes listed in `vertex_attrs` must also be identical,
#' after matching up the vertices.
#' They are compared exactly, with [identical()],
#' so for example the integer `1L` and the double `1` are different values.
#' Graph and edge attributes are never compared,
#' and neither are vertex attributes other than those in `vertex_attrs`.
#'
#' The three ways of comparing graphs answer different questions:
#' - [identical_graphs()]: do the two objects store exactly the same data,
#'   in the same order?
#'   This is mostly useful in tests,
#'   or before transferring edge attributes from one graph to the other by
#'   position.
#' - `equal_graphs()`: do the same vertices have the same connections?
#' - [isomorphic()]: is there any way to relabel the vertices of one graph
#'   so that it becomes the same as the other?
#'
#' Each check is stricter than the next one:
#' graphs that are identical, attributes included, are always equal,
#' and graphs that are equal are always isomorphic,
#' but not the other way round.
#'
#' @param g1,g2 The two graphs.
#' @inheritParams rlang::args_dots_empty
#' @param use_names Logical scalar, whether to identify vertices by their
#'   names if both graphs have a `name` vertex attribute.
#' @param vertex_attrs Character vector of vertex attribute names to compare,
#'   or `NULL` to compare none.
#'   Every attribute must exist in both graphs.
#'   Including `"name"` is only meaningful with `use_names = FALSE`,
#'   otherwise names match by construction.
#' @return A logical scalar, `TRUE` if the two graphs are equal.
#' @seealso [identical_graphs()] for comparing the internal representation,
#'   [isomorphic()] for comparing graphs up to relabelling of the vertices.
#' @export
#' @examples
#' # 1-2, 3-2 and 2-3, 1-2 only differ in the order of the edges and of
#' # their endpoints, so they are equal.
#' g1 <- make_graph(c(1, 2, 3, 2), directed = FALSE)
#' g2 <- make_graph(c(2, 3, 1, 2), directed = FALSE)
#' identical_graphs(g1, g2)
#' equal_graphs(g1, g2)
#'
#' # 1-3, 2-3 is isomorphic to them, but not equal:
#' # it contains the edge 1-3, which g1 does not.
#' g3 <- make_graph(c(1, 3, 2, 3), directed = FALSE)
#' equal_graphs(g1, g3)
#' isomorphic(g1, g3)
#'
#' # After bringing both graphs into canonical form,
#' # equal_graphs() tests for isomorphism.
#' # For named graphs, use `use_names = FALSE`:
#' # matching vertices by name would undo the reordering.
#' canon <- function(g) permute(g, canonical_permutation(g)$labeling)
#' equal_graphs(canon(g1), canon(g3))
#'
#' # Named vertices stored in a different order
#' edges <- data.frame(from = c("a", "b"), to = c("b", "c"))
#' g4 <- graph_from_data_frame(edges, vertices = c("a", "b", "c"))
#' g5 <- graph_from_data_frame(edges, vertices = c("c", "b", "a"))
#' identical_graphs(g4, g5)
#' equal_graphs(g4, g5)
#' equal_graphs(g4, g5, use_names = FALSE)
#'
#' # Vertex-coloured graphs: same edges, different colours
#' star <- make_star(4, mode = "undirected")
#' c1 <- set_vertex_attr(star, "color", value = c(1, 2, 2, 2))
#' c2 <- set_vertex_attr(star, "color", value = c(1, 3, 3, 3))
#' equal_graphs(c1, c2)
#' equal_graphs(c1, c2, vertex_attrs = "color")
equal_graphs <- function(g1, g2, ..., use_names = TRUE, vertex_attrs = NULL) {
  check_dots_empty()
  ensure_igraph(g1)
  ensure_igraph(g2)
  check_bool(use_names)
  check_character(vertex_attrs, allow_na = FALSE, allow_null = TRUE)

  missing1 <- setdiff(vertex_attrs, vertex_attr_names(g1))
  missing2 <- setdiff(vertex_attrs, vertex_attr_names(g2))
  if (length(missing1) > 0 || length(missing2) > 0) {
    cli::cli_abort(c(
      "All {.arg vertex_attrs} must exist in both graphs.",
      x = if (length(missing1) > 0) "Missing in {.arg g1}: {.val {missing1}}.",
      x = if (length(missing2) > 0) "Missing in {.arg g2}: {.val {missing2}}."
    ))
  }

  if (use_names && xor(is_named(g1), is_named(g2))) {
    cli::cli_warn(c(
      "Only one of the graphs has vertex names, matching vertices by their IDs.",
      i = "Use {.code use_names = FALSE} to silence this warning."
    ))
  }

  if (use_names && is_named(g1) && is_named(g2)) {
    names1 <- V(g1)$name
    names2 <- V(g2)$name
    if (anyDuplicated(names1) || anyDuplicated(names2)) {
      cli::cli_abort(c(
        "Vertex names must be unique to match vertices by name.",
        i = "Use {.code use_names = FALSE} to match vertices by their IDs."
      ))
    }
    if (length(names1) != length(names2) || !setequal(names1, names2)) {
      return(FALSE)
    }
    g2 <- permute(g2, match(names2, names1))
  }

  if (!is_same_graph_impl(graph1 = g1, graph2 = g2)) {
    return(FALSE)
  }

  for (attr in vertex_attrs) {
    if (!identical(vertex_attr(g1, attr), vertex_attr(g2, attr))) {
      return(FALSE)
    }
  }

  TRUE
}

# R keeps a weak reference alive as long as its key is reachable,
# so making a new one for every vertex or edge sequence piles them up
# until the graph is freed (#288): the graph's environment keeps one.
# A graph read back from a file holds a dead reference, which is replaced.
graph_weak_ref <- function(env) {
  ref <- env$.weak_ref
  if (is.null(ref) || !identical(weak_ref_key(ref), env)) {
    ref <- make_weak_ref(env, NULL)
    assign(".weak_ref", ref, envir = env)
  }
  ref
}

add_vses_graph_ref <- function(vses, graph) {
  ref <- get_vs_ref(graph)
  if (!is.null(ref)) {
    attr(vses, "env") <- graph_weak_ref(ref)
    attr(vses, "graph") <- get_graph_id(graph)
  } else {
    ne <- new.env()
    assign("graph", graph, envir = ne)
    attr(vses, "env") <- ne
  }

  vses
}

#' Get the ID of a graph
#'
#' Graph IDs are used to check that a vertex or edge sequence
#' belongs to a graph. If you create a new graph by changing the
#' structure of a graph, the new graph will have a new ID.
#' Changing the attributes will not change the ID.
#'
#' @param x A graph or a vertex sequence or an edge sequence.
#' @param ... Not used currently.
#' @return The ID of the graph, a character scalar. For
#'   vertex and edge sequences the ID of the graph they were created from.
#'
#' @export
#' @examples
#' g <- make_ring(10)
#' graph_id(g)
#' graph_id(V(g))
#' graph_id(E(g))
#'
#' g2 <- g + 1
#' graph_id(g2)
graph_id <- function(x, ...) {
  UseMethod("graph_id")
}

#' @method graph_id igraph
#' @export
graph_id.igraph <- function(x, ...) {
  get_graph_id(x)
}

#' @method graph_id igraph.vs
#' @export
graph_id.igraph.vs <- function(x, ...) {
  get_vs_graph_id(x) %||% NA_character_
}

#' @method graph_id igraph.es
#' @export
graph_id.igraph.es <- function(x, ...) {
  get_es_graph_id(x) %||% NA_character_
}

is_complete_iterator <- function(x) {
  isTRUE(attr(x, "is_all"))
}

set_complete_iterator <- function(x, value = TRUE) {
  attr(x, "is_all") <- TRUE
  x
}

inside_square_error <- function(fn_name, call = rlang::caller_env()) {
  # The help links need a qualified topic,
  # and the qualifier is this package under whatever name it was installed.
  pkg <- get_package_name()
  cli::cli_abort(
    c(
      "{.fun {fn_name}} must only be used inside index or vertex sequences like {.code E(g)[]} or {.code V(g)[]}.",
      i = "See {.help [{.fun [.igraph.es}]({pkg}::`[.igraph.es`)} or {.help [{.fun [.igraph.vs}]({pkg}::`[.igraph.vs`)}."
    ),
    call = call
  )
}


#' Helpers within vertex/index sequences
#'
#' Functions to be used only with `[.igraph.es` and `[.igraph.vs`
#'
#' @details
#'
#' See \code{\link[igraph]{[.igraph.vs}} and \code{\link[igraph]{[.igraph.es}}.
#'
#'
#' @keywords internal
#' @rdname inside-square-error
#' @param ... Not used, here for compatibility.
#' @return An error
#' @export
#'
.nei <- function(...) inside_square_error(".nei")
#' @rdname inside-square-error
#' @export
.innei <- function(...) inside_square_error(".innei")
#' @rdname inside-square-error
#' @export
.outnei <- function(...) inside_square_error(".outnei")
#' @rdname inside-square-error
#' @export
.inc <- function(...) inside_square_error(".inc")
#' @rdname inside-square-error
#' @export
.from <- function(...) inside_square_error(".from")
#' @rdname inside-square-error
#' @export
.to <- function(...) inside_square_error(".to")

#' Vertices of a graph
#'
#' Create a vertex sequence (vs) containing all vertices of a graph.
#'
#' @details
#' A vertex sequence is just what the name says it is: a sequence of
#' vertices. Vertex sequences are usually used as igraph function arguments
#' that refer to vertices of a graph.
#'
#' A vertex sequence is tied to the graph it refers to: it really denoted
#' the specific vertices of that graph, and cannot be used together with
#' another graph.
#'
#' At the implementation level, a vertex sequence is simply a vector
#' containing numeric vertex IDs, but it has a special class attribute
#' which makes it possible to perform graph specific operations on it, like
#' selecting a subset of the vertices based on graph structure, or vertex
#' attributes.
#'
#' A vertex sequence is most often created by the `V()` function. The
#' result of this includes all vertices in increasing vertex ID order. A
#' vertex sequence can be indexed by a numeric vector, just like a regular
#' R vector. See \code{\link{[.igraph.vs}} and additional links to other
#' vertex sequence operations below.
#'
#' @section Indexing vertex sequences:
#' Vertex sequences mostly behave like regular vectors, but there are some
#' additional indexing operations that are specific for them;
#' e.g. selecting vertices based on graph structure, or based on vertex
#' attributes. See \code{\link{[.igraph.vs}} for details.
#'
#' @section Querying or setting attributes:
#' Vertex sequences can be used to query or set attributes for the
#' vertices in the sequence. See [$.igraph.vs()] for details.
#'
#' @param graph The graph
#' @return A vertex sequence containing all vertices, in the order
#'   of their numeric vertex IDs.
#'
#' @family vertex and edge sequences
#' @export
#' @examples
#' # Vertex ids of an unnamed graph
#' g <- make_ring(10)
#' V(g)
#'
#' # Vertex ids of a named graph
#' g2 <- make_ring(10) %>%
#'   set_vertex_attr("name", value = letters[1:10])
#' V(g2)
V <- function(graph) {
  ensure_igraph(graph)

  update_vs_ref(graph)

  res <- seq_len(vcount(graph))
  if (is_named(graph)) {
    names(res) <- vertex_attr(graph)$name
  }
  class(res) <- "igraph.vs"
  res <- set_complete_iterator(res)
  add_vses_graph_ref(res, graph)
}

create_vs <- function(graph, idx, na_ok = FALSE) {
  if (na_ok) {
    idx <- ifelse(idx < 1 | idx > gorder(graph), NA, idx)
  }
  simple_vs_index(V(graph), idx, na_ok = na_ok)
}

# Internal function to quickly convert integer vectors to igraph.vs
# for use after C code, when NA and bounds checking is unnecessary.
# Also allows us to construct V(graph) outside the function call in
# lapply() so it's created only once.
unsafe_create_vs <- function(graph, idx, verts = NULL) {
  if (is.null(verts)) {
    verts <- V(graph)
  }
  # `idx` are vertex IDs straight from C, and `verts` is the full `V(graph)`,
  # so `verts[idx]` would just be `idx` again -- skip that copy and use the
  # IDs directly as the payload. Names are subset from `verts`, and the graph
  # reference is shared from `verts`. All attributes are set in one
  # `attributes<-` call to avoid the per-object shallow copies that dominate
  # when many sequences are built (e.g. `max_cliques()`).
  vertex_names <- attr(verts, "names")
  res <- as.integer(idx)
  attributes(res) <- list(
    names = if (is.null(vertex_names)) NULL else vertex_names[idx],
    class = "igraph.vs",
    env = attr(verts, "env"),
    graph = attr(verts, "graph")
  )
  res
}

# Build a list of vertex sequences from a list of vertex-ID vectors.
#
# This is the batch form of `unsafe_create_vs()` and replaces the
# `lapply(idx_list, unsafe_create_vs, graph = graph, verts = V(graph))`
# pattern. The whole per-element loop runs in C, so building many sequences
# costs no per-object R overhead (no closure call, no `as.integer()`, no
# `attributes<-`). This is what brings construction of many sequences
# (e.g. `max_cliques()`) down close to the cost of returning bare indices.
create_vs_list <- function(graph, idx_list) {
  # `verts <- V(graph)` is what mints the single shared weak reference and
  # graph id; build it once and hand the pieces to C, which runs the
  # per-element construction loop (payload coercion, name subsetting,
  # attribute setting).
  verts <- V(graph)
  .Call(
    Rx_igraph_seq_list,
    idx_list,
    # `Rx_igraph_seq_list` takes character names only; numeric or factor names
    # would otherwise be dropped. `names<-` coerces the same way.
    if (is_named(graph)) as.character(vertex_attr(graph)[["name"]]) else NULL,
    NULL,
    attr(verts, "env"),
    attr(verts, "graph"),
    "igraph.vs"
  )
}

# Build a list of edge sequences from a list of edge-ID vectors.
#
# The edge counterpart of `create_vs_list()`. It replaces building each
# sequence with `simple_es_index(E(graph), idx)`, which costs
# O(length(idx_list) * ecount(graph)) on a named graph because
# `simple_es_index()` indexes vectors of all edges once per element.
# Here `E(graph)` is built once, and C subsets its edge names and `vnames`
# for each element.
create_es_list <- function(graph, idx_list) {
  es <- E(graph)
  .Call(
    Rx_igraph_seq_list,
    idx_list,
    # `names<-` in `E()` has already coerced the edge names to character.
    attr(es, "names"),
    attr(es, "vnames"),
    attr(es, "env"),
    attr(es, "graph"),
    "igraph.es"
  )
}

#' Edges of a graph
#'
#' An edge sequence is a vector containing numeric edge IDs, with a special
#' class attribute that allows custom operations: selecting subsets of
#' edges based on attributes, or graph structure, creating the
#' intersection, union of edges, etc.
#'
#' @details
#' Edge sequences are usually used as igraph function arguments that
#' refer to edges of a graph.
#'
#' An edge sequence is tied to the graph it refers to: it really denoted
#' the specific edges of that graph, and cannot be used together with
#' another graph.
#'
#' An edge sequence is most often created by the `E()` function. The
#' result includes edges in increasing edge ID order by default (if. none
#' of the `P` and `path` arguments are used). An edge
#' sequence can be indexed by a numeric vector, just like a regular R
#' vector. See links to other edge sequence operations below.
#'
#' @section Indexing edge sequences:
#' Edge sequences mostly behave like regular vectors, but there are some
#' additional indexing operations that are specific for them;
#' e.g. selecting edges based on graph structure, or based on edge
#' attributes. See \code{\link{[.igraph.es}} for details.
#'
#' @section Querying or setting attributes:
#' Edge sequences can be used to query or set attributes for the
#' edges in the sequence. See [$.igraph.es()] for details.
#'
#' @param graph The graph.
#' @inheritParams rlang::args_dots_empty
#' @param P A list of vertices to select edges via pairs of vertices.
#'   The first and second vertices select the first edge, the third
#'   and fourth the second, etc. Alternatively, a two-column matrix or
#'   data frame can be given, each row defining the two endpoints of an
#'   edge to select.
#' @param path A list of vertices, to select edges along a path.
#'   Note that this only works reliable for simple graphs. If the graph
#'   has multiple edges, one of them will be chosen arbitrarily to
#'   be included in the edge sequence.
#' @param directed Whether to consider edge directions in the `P`
#'   argument, for directed graphs.
#' @return An edge sequence of the graph.
#'
#' @export
#' @family vertex and edge sequences
#' @examples
#' # Edges of an unnamed graph
#' g <- make_ring(10)
#' E(g)
#'
#' # Edges of a named graph
#' g2 <- make_ring(10) %>%
#'   set_vertex_attr("name", value = letters[1:10])
#' E(g2)
E <- function(
  graph,
  ...,
  P = NULL,
  path = NULL,
  directed = TRUE
) {
  # BEGIN GENERATED ARG_HANDLE: E, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: E(graph, P, path, directed)
    .old_signature <- function(P, path, directed, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn E}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn E}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(P)) base::c(P = "P"),
        if (!base::missing(path)) base::c(path = "path"),
        if (!base::missing(directed)) base::c(directed = "directed")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(P)) "P",
      if (!base::missing(path)) "path",
      if (!base::missing(directed)) "directed"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("P", "path", "directed")[base::pmatch(.arg_tags, base::c("P", "path", "directed"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `E()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  E(", base::paste(base::c("graph", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    E(", base::paste(base::c("graph", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  ensure_igraph(graph)

  update_es_ref(graph)

  if (!is.null(P) && !is.null(path)) {
    cli::cli_abort("Cannot use both {.arg P} and {.arg path} at the same time.")
  }

  if (is.null(P) && is.null(path)) {
    ec <- ecount(graph)
    res <- seq_len(ec)
    res <- set_complete_iterator(res)
  } else if (!is.null(P)) {
    P <- edge_pairs_arg(P, arg = "P", fn = "E")
    on.exit(.Call(Rx_igraph_finalizer))
    res <- .Call(
      Rx_igraph_es_pairs,
      graph,
      as_igraph_vs(graph, P) - 1,
      as.logical(directed)
    ) +
      1
  } else {
    on.exit(.Call(Rx_igraph_finalizer))
    res <- .Call(
      Rx_igraph_es_path,
      graph,
      as_igraph_vs(graph, path) - 1,
      as.logical(directed)
    ) +
      1
  }

  if ("name" %in% edge_attr_names(graph)) {
    names(res) <- edge_attr(graph)$name[res]
  }
  if (is_named(graph) && is.null(P) && is.null(path)) {
    # The `"from|to"` labels of the edges, as `paste()` of the vertex names
    # of `ends()` would give them, built lazily in C: only the labels that
    # are read are built, so `E(graph)[1]` does not build one per edge.
    attr(res, "vnames") <- .Call(
      Rx_igraph_es_vnames,
      graph,
      as.integer(res),
      as.character(vertex_attr(graph, "name"))
    )
  } else if (is_named(graph)) {
    # `P` and `path` select only some edges: label those directly, as the
    # lazy labels would copy the ends of every edge and keep them.
    el <- ends(graph, edges = res)
    attr(res, "vnames") <- paste(el[, 1], el[, 2], sep = "|")
  }

  class(res) <- "igraph.es"
  add_vses_graph_ref(res, graph)
}

create_es <- function(graph, idx, na_ok = FALSE) {
  if (na_ok) {
    idx <- ifelse(idx < 1 | idx > gsize(graph), NA, idx)
  }
  simple_es_index(E(graph), idx, na_ok = na_ok)
}

# The positions of a vertex or edge sequence, named like it.
# Indexing them tells an index that selects nothing (`NA`)
# from one that selects an `NA` the sequence holds,
# such as the parent of a root in `bfs()` (#522).
seq_positions <- function(x) {
  structure(seq_along(x), names = names(x))
}

simple_vs_index <- function(x, i, na_ok = FALSE) {
  res <- unclass(x)[i]
  if (!na_ok && anyNA(res) && anyNA(seq_positions(x)[i])) {
    cli::cli_abort("Unknown vertex selected.")
  }
  # Set every attribute in a single `attributes<-` call rather than one
  # `attr<-`/`class<-` at a time: each incremental assignment shallow-copies
  # the vector, and that copying dominates when many sequences are built
  # (e.g. `max_cliques()`). `names` is carried over from the subset above;
  # env/graph are carried from `x`, mirroring `simple_es_index()`, so
  # sequences derived from one `V(graph)` share its weak reference instead of
  # each minting a fresh one.
  attributes(res) <- list(
    names = attr(res, "names"),
    class = "igraph.vs",
    env = attr(x, "env"),
    graph = attr(x, "graph")
  )
  res
}

# Bind each attribute in `attrs`, restricted to the elements `idx` of a vertex
# or edge sequence, and `.data`, the list of them all, into the data mask `env`
# of `[.igraph.vs` and `[.igraph.es`. The bindings are lazy, so an index
# expression computes only the attributes it refers to, and `V(g)[1:10]` does
# not subset every attribute of every vertex.
bind_seq_attrs_lazily <- function(env, attrs, idx) {
  exprs <- lapply(names(attrs), function(name) {
    rlang::expr(attrs[[!!name]][idx])
  })
  names(exprs) <- names(attrs)
  rlang::env_bind_lazy(env, !!!exprs)
  rlang::env_bind_lazy(env, .data = lapply(attrs, `[`, idx))
}

#' Indexing vertex sequences
#'
#' Vertex sequences can be indexed very much like a plain numeric R vector,
#' with some extras.
#'
#' @details
#' Vertex sequences can be indexed using both the single bracket and
#' the double bracket operators, and they both work the same way.
#' The only difference between them is that the double bracket operator
#' marks the result for printing vertex attributes.
#'
#' @section Multiple indices:
#' When using multiple indices within the bracket, all of them
#' are evaluated independently, and then the results are concatenated
#' using the `c()` function (except for the `na_ok` argument,
#' which is special an must be named. E.g. `V(g)[1, 2, .nei(1)]`
#' is equivalent to `c(V(g)[1], V(g)[2], V(g)[.nei(1)])`.
#'
#' @section Index types:
#' Vertex sequences can be indexed with positive numeric vectors,
#' negative numeric vectors, logical vectors, character vectors:
#' \itemize{
#'   \item When indexed with positive numeric vectors, the vertices at the
#'     given positions in the sequence are selected. This is the same as
#'     indexing a regular R atomic vector with positive numeric vectors.
#'   \item When indexed with negative numeric vectors, the vertices at the
#'     given positions in the sequence are omitted. Again, this is the same
#'     as indexing a regular R atomic vector.
#'   \item When indexed with a logical vector, the lengths of the vertex
#'     sequence and the index must match, and the vertices for which the
#'     index is `TRUE` are selected.
#'   \item Named graphs can be indexed with character vectors,
#'     to select vertices with the given names.
#' }
#'
#' @section Vertex attributes:
#' When indexing vertex sequences, vertex attributes can be referred
#' to simply by using their names. E.g. if a graph has a `name` vertex
#' attribute, then `V(g)[name == "foo"]` is equivalent to
#' `V(g)[V(g)$name == "foo"]`. See more examples below. Note that attribute
#' names mask the names of variables present in the calling environment; if
#' you need to look up a variable and you do not want a similarly named
#' vertex attribute to mask it, use the `.env` pronoun to perform the
#' name lookup in the calling environment. In other words, use
#' `V(g)[.env$name == "foo"]` to make sure that `name` is looked up
#' from the calling environment even if there is a vertex attribute with the
#' same name. Similarly, you can use `.data` to match attribute names only.
#'
#' @section Special functions:
#' There are some special igraph functions that can be used only
#' in expressions indexing vertex sequences:
#'   \describe{
#'     \item{`.nei`}{
#'       takes a vertex sequence as its argument
#'       and selects neighbors of these vertices.
#'       An optional `mode` argument can be used to select successors (`mode="out"`),
#'       or predecessors (`mode="in"`) in directed graphs.
#'     }
#'     \item{`.inc`}{
#'       Takes an edge sequence as an argument,
#'       and selects vertices that have at least one incident edge in this edge sequence.
#'     }
#'     \item{`.from`}{
#'       Similar to `.inc`, but only considers the tails of the edges.
#'     }
#'     \item{`.to`}{
#'       Similar to `.inc`, but only considers the heads of the edges.
#'     }
#'     \item{`.innei`, `.outnei`}{
#'       `.innei(v)` is a shorthand for `.nei(v, mode = "in")`,
#'       and `.outnei(v)` is a shorthand for `.nei(v, mode = "out")`.
#'     }
#'   }
#' Note that multiple special functions can be used together, or with
#' regular indices, and then their results are concatenated. See more
#' examples below.
#'
#' @param x A vertex sequence.
#' @param ... Indices, see details below.
#' @param na_ok Whether it is OK to have `NA`s in the vertex
#'   sequence.
#' @return Another vertex sequence, referring to the same graph.
#'
#' @method [ igraph.vs
#' @name igraph-vs-indexing
#' @export
#' @family vertex and edge sequences
#' @family vertex and edge sequence operations
#'
#' @examples
#' # -----------------------------------------------------------------
#' # Setting attributes for subsets of vertices
#' largest_comp <- function(graph) {
#'   cl <- components(graph)
#'   V(graph)[which.max(cl$csize) == cl$membership]
#' }
#' g <- sample_(
#'   gnp(100, 2 / 100),
#'   with_vertex_(size = 3, label = ""),
#'   with_graph_(layout = layout_with_fr)
#' )
#' giant_v <- largest_comp(g)
#' V(g)$color <- "green"
#' V(g)[giant_v]$color <- "red"
#' plot(g)
#'
#' # -----------------------------------------------------------------
#' # nei() special function
#' g <- make_graph(c(1, 2, 2, 3, 2, 4, 4, 2), directed = TRUE)
#' V(g)[.nei(c(2, 4))]
#' V(g)[.nei(c(2, 4), "in")]
#' V(g)[.nei(c(2, 4), "out")]
#'
#' # -----------------------------------------------------------------
#' # The same with vertex names
#' g <- make_graph(~ A -+ B, B -+ C:D, D -+ B)
#' V(g)[.nei(c("B", "D"))]
#' V(g)[.nei(c("B", "D"), "in")]
#' V(g)[.nei(c("B", "D"), "out")]
#'
#' # -----------------------------------------------------------------
#' # Resolving attributes
#' g <- make_graph(~ A -+ B, B -+ C:D, D -+ B)
#' V(g)$color <- c("red", "red", "green", "green")
#' V(g)[color == "red"]
#'
#' # Indexing with a variable whose name matches the name of an attribute
#' # may fail; use .env to force the name lookup in the parent environment
#' V(g)$x <- 10:13
#' x <- 2
#' V(g)[.env$x]
#'
`[.igraph.vs` <- function(x, ..., na_ok = FALSE) {
  args <- rlang::enquos(..., .ignore_empty = "all")

  ## If indexing has no argument at all, then we still get one,
  ## but it is "empty", a name that is  ""

  ## Special case, no argument (but we might get an artificial
  ## empty one
  if (
    length(args) < 1 ||
      (length(args) == 1 &&
        inherits(rlang::quo_get_expr(args[[1]]), "name") &&
        !nzchar(as.character(rlang::quo_get_expr(args[[1]]))))
  ) {
    return(x)
  }

  ## Special case: single literal argument (number, string or logical).
  ## A literal evaluates to itself in the data mask,
  ## so building the mask (which copies every vertex attribute) is wasted work.
  ## A logical vector longer than one can only arrive as a value
  ## (`do.call()`, `!!`) and still needs the recycling check below.
  first_arg <- rlang::quo_get_expr(args[[1]])
  first_arg_is_literal <- is.atomic(first_arg) &&
    !is.null(first_arg) &&
    !(is.logical(first_arg) && length(first_arg) != 1)
  if (length(args) == 1 && first_arg_is_literal) {
    return(simple_vs_index(x, first_arg, na_ok))
  }

  ## Special case: single symbol argument, no such attribute
  if (length(args) == 1 && inherits(rlang::quo_get_expr(args[[1]]), "name")) {
    graph <- get_vs_graph(x)
    if (
      !(as.character(rlang::quo_get_expr(args[[1]])) %in%
        vertex_attr_names(graph))
    ) {
      return(simple_vs_index(x, rlang::eval_tidy(args[[1]]), na_ok))
    }
  }

  .nei <- function(v, mode = c("all", "in", "out", "total")) {
    ## TRUE iff the vertex is a neighbor (any type)
    ## of at least one vertex in v
    mode <- igraph_match_arg(mode)
    mode <- switch(mode, "out" = 1, "in" = 2, "all" = 3, "total" = 3)

    if (is.logical(v)) {
      v <- which(v)
    }
    on.exit(.Call(Rx_igraph_finalizer))
    tmp <- .Call(
      Rx_igraph_vs_nei,
      graph,
      x,
      as_igraph_vs(graph, v) - 1,
      as.numeric(mode)
    )
    tmp[as.numeric(x)]
  }
  nei <- function(...) {
    lifecycle::deprecate_stop("2.1.0", "nei()", ".nei()")
  }
  .innei <- function(v, mode = c("in", "all", "out", "total")) {
    .nei(v, mode = mode[1])
  }
  innei <- function(...) {
    lifecycle::deprecate_stop("2.1.0", "innei()", ".innei()")
  }
  .outnei <- function(v, mode = c("out", "all", "in", "total")) {
    .nei(v, mode = mode[1])
  }
  outnei <- function(...) {
    lifecycle::deprecate_stop("2.1.0", "outnei()", ".outnei()")
  }
  .inc <- function(e) {
    ## TRUE iff the vertex (in the vs) is incident
    ## to at least one edge in e
    if (is.logical(e)) {
      e <- which(e)
    }
    on.exit(.Call(Rx_igraph_finalizer))
    tmp <- .Call(
      Rx_igraph_vs_adj,
      graph,
      x,
      as_igraph_es(graph, e) - 1,
      as.numeric(3)
    )
    tmp[as.numeric(x)]
  }
  inc <- function(...) {
    lifecycle::deprecate_stop("2.1.0", "inc()", ".inc()")
  }
  adj <- function(...) {
    lifecycle::deprecate_stop("2.1.0", "adj()", ".inc()")
  }
  .from <- function(e) {
    ## TRUE iff the vertex is the source of at least one edge in e
    if (is.logical(e)) {
      e <- which(e)
    }
    on.exit(.Call(Rx_igraph_finalizer))
    tmp <- .Call(
      Rx_igraph_vs_adj,
      graph,
      x,
      as_igraph_es(graph, e) - 1,
      as.numeric(1)
    )
    tmp[as.numeric(x)]
  }
  from <- function(...) {
    lifecycle::deprecate_stop("2.1.0", "from()", ".from()")
  }
  .to <- function(e) {
    ## TRUE iff the vertex is the target of at least one edge in e
    if (is.logical(e)) {
      e <- which(e)
    }
    on.exit(.Call(Rx_igraph_finalizer))
    tmp <- .Call(
      Rx_igraph_vs_adj,
      graph,
      x,
      as_igraph_es(graph, e) - 1,
      as.numeric(2)
    )
    tmp[as.numeric(x)]
  }
  to <- function(...) {
    lifecycle::deprecate_stop("2.1.0", "to()", ".to()")
  }

  graph <- get_vs_graph(x)

  if (is.null(graph)) {
    res <- lapply(
      lapply(args, rlang::eval_tidy),
      simple_vs_index,
      x = x,
      na_ok = na_ok
    )
  } else {
    env <- parent.frame()

    # Functions (only visible if called or if no duplicate)
    top <- rlang::new_environment(list(
      .nei = .nei,
      nei = nei,
      .innei = .innei,
      innei = innei,
      .outnei = .outnei,
      outnei = outnei,
      .inc = .inc,
      inc = inc,
      adj = adj,
      .from = .from,
      from = from,
      .to = .to,
      to = to
    ))

    # Data objects (visible by default)
    bottom <- rlang::new_environment(parent = top)
    bind_seq_attrs_lazily(
      bottom,
      .Call(
        Rx_igraph_mybracket2,
        graph,
        igraph_t_idx_attr,
        igraph_attr_idx_vertex
      ),
      as.vector(x)
    )
    bottom$.env <- env

    data_mask <- rlang::new_data_mask(bottom, top)

    res <- lapply(args, rlang::eval_tidy, data = data_mask)

    res <- lapply(res, function(ii) {
      if (is.null(ii)) {
        return(NULL)
      }
      if (is.logical(ii) && (length(ii) != length(x) && length(ii) != 1)) {
        cli::cli_abort(
          "Error: Logical index length does not match the number of vertices. Recycling is not allowed."
        )
      }

      simple_vs_index(x, ii, na_ok)
    })
  }

  res <- drop_null(res)
  if (length(res) == 1) {
    res[[1]]
  } else if (length(res)) {
    do_call(c, res)
  } else {
    x[FALSE]
  }
}

is_single_index <- function(x) {
  isTRUE(attr(x, "single"))
}

set_single_index <- function(x, value = TRUE) {
  attr(x, "single") <- value
  x
}

#' Select vertices and show their metadata
#'
#' The double bracket operator can be used on vertex sequences, to print
#' the meta-data (vertex attributes) of the vertices in the sequence.
#'
#' @details
#' Technically, when used with vertex sequences, the double bracket
#' operator does exactly the same as the single bracket operator,
#' but the resulting vertex sequence is printed differently: all
#' attributes of the vertices in the sequence are printed as well.
#'
#' See \code{\link{[.igraph.vs}} for more about indexing vertex sequences.
#'
#' @param x A vertex sequence.
#' @param ... Additional arguments, passed to `[`.
#' @return The double bracket operator returns another vertex sequence,
#'   with meta-data (attribute) printing turned on. See details below.
#'
#' @method [[ igraph.vs
#' @name igraph-vs-indexing2
#' @family vertex and edge sequences
#' @family vertex and edge sequence operations
#' @export
#' @examples
#' g <- make_ring(10) %>%
#'   set_vertex_attr("color", value = "red") %>%
#'   set_vertex_attr("name", value = LETTERS[1:10])
#' V(g)
#' V(g)[[]]
#' V(g)[1:5]
#' V(g)[[1:5]]
`[[.igraph.vs` <- function(x, ...) {
  res <- x[...]
  set_single_index(res)
}

#' Select edges and show their metadata
#'
#' The double bracket operator can be used on edge sequences, to print
#' the meta-data (edge attributes) of the edges in the sequence.
#'
#' @details
#' Technically, when used with edge sequences, the double bracket
#' operator does exactly the same as the single bracket operator,
#' but the resulting edge sequence is printed differently: all
#' attributes of the edges in the sequence are printed as well.
#'
#' See \code{\link{[.igraph.es}} for more about indexing edge sequences.
#'
#' @param x An edge sequence.
#' @param ... Additional arguments, passed to `[`.
#' @return Another edge sequence, with metadata printing turned on.
#'   See details below.
#'
#' @method [[ igraph.es
#' @name igraph-es-indexing2
#' @family vertex and edge sequences
#' @family vertex and edge sequence operations
#' @export
#' @examples
#' g <- make_(
#'   ring(10),
#'   with_vertex_(name = LETTERS[1:10]),
#'   with_edge_(weight = 1:10, color = "green")
#' )
#' E(g)
#' E(g)[[]]
#' E(g)[[.inc("A")]]
`[[.igraph.es` <- function(x, ...) {
  res <- x[...]
  set_single_index(res)
}

simple_es_index <- function(x, i, na_ok = FALSE) {
  if (!is.null(attr(x, "vnames"))) {
    wh1 <- structure(seq_along(x), names = names(x))[i]
    wh2 <- structure(seq_along(x), names = attr(x, "vnames"))[i]
    wh <- ifelse(is.na(wh1), wh2, wh1)
    if (is.character(i) && anyNA(wh)) {
      # In an undirected graph `"b|a"` names the same edge as `"a|b"`,
      # but `vnames` stores only one orientation.
      graph <- get_es_graph(x)
      if (!is.null(graph) && !is_directed(graph)) {
        retry <- is.na(wh) & grepl("|", i, fixed = TRUE)
        reversed <- vapply(
          strsplit(i[retry], "|", fixed = TRUE),
          function(p) paste(rev(p), collapse = "|"),
          character(1)
        )
        wh[retry] <- structure(
          seq_along(x),
          names = attr(x, "vnames")
        )[reversed]
      }
    }
    res <- unclass(x)[wh]
    names(res) <- names(x)[wh]
    attr(res, "vnames") <- attr(x, "vnames")[wh]
    pos <- wh
  } else {
    res <- unclass(x)[i]
    pos <- NULL
    if (is.character(i) && anyNA(res)) {
      # Without vertex names, `"1|2"` selects an edge by vertex IDs.
      graph <- get_es_graph(x)
      retry <- is.na(res) & grepl("|", i, fixed = TRUE)
      if (!is.null(graph) && any(retry)) {
        vids <- es_pair_vids(graph, strsplit(i[retry], "|", fixed = TRUE))
        if (is_complete_iterator(x) && length(x) == ecount(graph)) {
          # In `E(graph)` positions are edge IDs, so no scan is needed.
          wh <- es_pair_ids(graph, vids)
        } else {
          wh <- es_pair_match(graph, vids, unclass(x))
        }
        res[retry] <- unclass(x)[wh]
        pos <- seq_positions(x)[i]
        pos[retry] <- wh
        if (!is.null(names(res))) {
          names(res)[retry] <- names(x)[wh]
        }
      }
    }
  }
  # `pos` is set where names or `"a|b"` pairs were looked up.
  if (!na_ok && anyNA(res) && anyNA(pos %||% seq_positions(x)[i])) {
    cli::cli_abort("Unknown edge selected")
  }
  attr(res, "env") <- attr(x, "env")
  attr(res, "graph") <- attr(x, "graph")
  class(res) <- "igraph.es"
  res
}

#' Indexing edge sequences
#'
#' Edge sequences can be indexed very much like a plain numeric R vector,
#' with some extras.
#'
#' @section Multiple indices:
#' When using multiple indices within the bracket, all of them
#' are evaluated independently, and then the results are concatenated
#' using the `c()` function. E.g. `E(g)[1, 2, .inc(1)]`
#' is equivalent to `c(E(g)[1], E(g)[2], E(g)[.inc(1)])`.
#'
#' @section Index types:
#' Edge sequences can be indexed with positive numeric vectors,
#' negative numeric vectors, logical vectors, character vectors:
#' \itemize{
#'   \item When indexed with positive numeric vectors, the edges at the
#'     given positions in the sequence are selected. This is the same as
#'     indexing a regular R atomic vector with positive numeric vectors.
#'   \item When indexed with negative numeric vectors, the edges at the
#'     given positions in the sequence are omitted. Again, this is the same
#'     as indexing a regular R atomic vector.
#'   \item When indexed with a logical vector, the lengths of the edge
#'     sequence and the index must match, and the edges for which the
#'     index is `TRUE` are selected.
#'   \item Named graphs can be indexed with character vectors,
#'     to select edges with the given names. Note that a graph may
#'     have edge names and vertex names, and both can be used to select
#'     edges. Edge names are simply used as names of the numeric
#'     edge ID vector. Vertex names must be separated with a `|` bar
#'     character to select an edge between the two given vertices,
#'     e.g. `E(g)["a|b"]`. In graphs without vertex names, vertex IDs
#'     can be used the same way, e.g. `E(g)["1|2"]`. In undirected graphs
#'     the order of the two vertices does not matter. If there are
#'     multiple edges between the two vertices, the first one in the
#'     sequence is selected, which is the one with the lowest edge ID in
#'     `E(g)`. Functions that take `"a|b"` edge selectors, such as
#'     [edge_attr()] and [delete_edges()], select the same edge.
#'     See examples below.
#' }
#'
#' @section Edge attributes:
#' When indexing edge sequences, edge attributes can be referred
#' to simply by using their names. E.g. if a graph has a `weight` edge
#' attribute, then `E(G)[weight > 1]` selects all edges with a weight
#' larger than one. See more examples below. Note that attribute names mask the
#' names of variables present in the calling environment; if you need to look up
#' a variable and you do not want a similarly named edge attribute to mask it,
#' use the `.env` pronoun to perform the name lookup in the calling
#' environment. In other words, use `E(g)[.env$weight > 1]` to make sure
#' that `weight` is looked up from the calling environment even if there is
#' an edge attribute with the same name. Similarly, you can use `.data` to
#' match attribute names only.
#'
#' @section Special functions:
#' There are some special igraph functions that can be used
#' only in expressions indexing edge sequences:
#'   \describe{
#'     \item{`.inc`}{
#'       takes a vertex sequence, and selects all edges that have at least one incident vertex in the vertex sequence.
#'     }
#'     \item{`.from`}{
#'       similar to `.inc()`, but only the tails of the edges are considered.
#'     }
#'     \item{`.to`}{
#'       is similar to `.inc()`, but only the heads of the edges are considered.
#'     }
#'     \item{`\%--\%`}{
#'       a special operator that can be used to select all edges between two sets of vertices.
#'       It ignores the edge directions in directed graphs.
#'     }
#'     \item{`\%->\%`}{
#'       similar to `\%--\%`, but edges *from* the left hand side argument,
#'       pointing *to* the right hand side argument, are selected, in directed graphs.
#'     }
#'     \item{`\%<-\%`}{
#'       similar to `\%--\%`, but edges *to* the left hand side argument,
#'       pointing *from* the right hand side argument, are selected, in directed graphs.
#'     }
#'   }
#' Note that multiple special functions can be used together, or with
#' regular indices, and then their results are concatenated. See more
#' examples below.
#'
#' @aliases %--% %<-% %->%
#' @param x An edge sequence
#' @param ... Indices, see details below.
#' @return Another edge sequence, referring to the same graph.
#'
#' @method [ igraph.es
#' @name igraph-es-indexing
#'
#' @export
#' @family vertex and edge sequences
#' @family vertex and edge sequence operations
#' @examples
#' # -----------------------------------------------------------------
#' # Special operators for indexing based on graph structure
#' g <- sample_pa(100, power = 0.3, directed = TRUE)
#' E(g)[1:3 %--% 2:6]
#' E(g)[1:5 %->% 1:6]
#' E(g)[1:3 %<-% 2:6]
#'
#' # -----------------------------------------------------------------
#' # The edges along the diameter
#' g <- sample_pa(100, directed = FALSE)
#' d <- get_diameter(g)
#' E(g, path = d)
#'
#' # -----------------------------------------------------------------
#' # Select edges based on attributes
#' g <- sample_gnp(20, 3 / 20) %>%
#'   set_edge_attr("weight", value = rnorm(gsize(.)))
#' E(g)[[weight < 0]]
#'
#' # Indexing with a variable whose name matches the name of an attribute
#' # may fail; use .env to force the name lookup in the parent environment
#' E(g)$x <- E(g)$weight
#' x <- 2
#' E(g)[.env$x]
#'
#' # -----------------------------------------------------------------
#' # Select edges by their two endpoints
#' g <- make_graph(~ a - b, b - c, c - d)
#' E(g)[c("a|b", "d|c")]
#' E(make_ring(4))["2|3"]
#'
`[.igraph.es` <- function(x, ...) {
  args <- rlang::enquos(..., .ignore_empty = "all")

  ## If indexing has no argument at all, then we still get one,
  ## but it is "empty", a name that is ""

  if (
    length(args) < 1 ||
      (length(args) == 1 &&
        inherits(rlang::quo_get_expr(args[[1]]), "name") &&
        !nzchar(as.character(rlang::quo_get_expr(args[[1]]))))
  ) {
    return(x)
  }

  .inc <- function(v) {
    ## TRUE iff the edge is incident to at least one vertex in v
    on.exit(.Call(Rx_igraph_finalizer))
    tmp <- .Call(
      Rx_igraph_es_adj,
      graph,
      x,
      as_igraph_vs(graph, v) - 1,
      as.numeric(3)
    )
    tmp[as.numeric(x)]
  }
  adj <- function(...) {
    lifecycle::deprecate_stop("2.1.0", "adj()", ".inc()")
  }
  inc <- function(...) {
    lifecycle::deprecate_stop("2.1.0", "inc()", ".inc()")
  }
  .from <- function(v) {
    ## TRUE iff the edge originates from at least one vertex in v
    on.exit(.Call(Rx_igraph_finalizer))
    tmp <- .Call(
      Rx_igraph_es_adj,
      graph,
      x,
      as_igraph_vs(graph, v) - 1,
      as.numeric(1)
    )
    tmp[as.numeric(x)]
  }
  from <- function(...) {
    lifecycle::deprecate_stop("2.1.0", "from()", ".from()")
  }
  .to <- function(v) {
    ## TRUE iff the edge points to at least one vertex in v
    on.exit(.Call(Rx_igraph_finalizer))
    tmp <- .Call(
      Rx_igraph_es_adj,
      graph,
      x,
      as_igraph_vs(graph, v) - 1,
      as.numeric(2)
    )
    tmp[as.numeric(x)]
  }
  to <- function(...) {
    lifecycle::deprecate_stop("2.1.0", "to()", ".to()")
  }

  graph <- get_es_graph(x)

  if (is.null(graph)) {
    res <- lapply(lapply(args, rlang::eval_tidy), simple_es_index, x = x)
  } else {
    env <- parent.frame()

    # Functions (only visible if called or if no duplicate)
    top <- rlang::new_environment(list(
      .inc = .inc,
      inc = inc,
      adj = adj,
      .from = .from,
      from = from,
      .to = .to,
      to = to,
      `%--%` = `%--%`,
      `%->%` = `%->%`,
      `%<-%` = `%<-%`
    ))

    # Data objects (visible by default)
    bottom <- rlang::new_environment(parent = top)
    bind_seq_attrs_lazily(
      bottom,
      .Call(
        Rx_igraph_mybracket2,
        graph,
        igraph_t_idx_attr,
        igraph_attr_idx_edge
      ),
      as.vector(x)
    )
    rlang::env_bind_lazy(
      bottom,
      .igraph.from = .Call(Rx_igraph_copy_from, graph)[as.numeric(x)],
      .igraph.to = .Call(Rx_igraph_copy_to, graph)[as.numeric(x)]
    )
    bottom$.igraph.graph <- graph
    bottom$.env <- env

    data_mask <- rlang::new_data_mask(bottom, top)

    res <- lapply(args, rlang::eval_tidy, data = data_mask)

    res <- lapply(res, function(ii) {
      if (is.null(ii)) {
        return(NULL)
      }
      if (is.logical(ii) && (length(ii) != length(x) && length(ii) != 1)) {
        cli::cli_abort(
          "Logical index length does not match the number of edges. Recycling is not allowed."
        )
      }

      ii <- simple_es_index(x, ii)
      attr(ii, "env") <- attr(x, "env")
      attr(ii, "graph") <- attr(x, "graph")
      class(ii) <- class(x)
      ii
    })
  }

  res <- drop_null(res)
  if (length(res) == 1) {
    res[[1]]
  } else if (length(res)) {
    do_call(c, res)
  } else {
    x[FALSE]
  }
}

#' @export
`%--%` <- function(f, t) {
  from <- get(".igraph.from", parent.frame())
  to <- get(".igraph.to", parent.frame())
  graph <- get(".igraph.graph", parent.frame())
  f <- as_igraph_vs(graph, f) - 1
  t <- as_igraph_vs(graph, t) - 1
  (from %in% f & to %in% t) | (to %in% f & from %in% t)
}

#' @export
`%->%` <- function(f, t) {
  from <- get(".igraph.from", parent.frame())
  to <- get(".igraph.to", parent.frame())
  graph <- get(".igraph.graph", parent.frame())
  f <- as_igraph_vs(graph, f) - 1
  t <- as_igraph_vs(graph, t) - 1
  if (is_directed(graph)) {
    from %in% f & to %in% t
  } else {
    (from %in% f & to %in% t) | (to %in% f & from %in% t)
  }
}

#' @export
`%<-%` <- function(t, value) {
  from <- get(".igraph.from", parent.frame())
  to <- get(".igraph.to", parent.frame())
  graph <- get(".igraph.graph", parent.frame())
  value <- as_igraph_vs(graph, value) - 1
  t <- as_igraph_vs(graph, t) - 1
  if (is_directed(graph)) {
    from %in% value & to %in% t
  } else {
    (from %in% value & to %in% t) | (to %in% value & from %in% t)
  }
}

#' @param i Index.
#' @method [[<- igraph.vs
#' @name igraph-vs-attributes
#' @export
`[[<-.igraph.vs` <- function(x, i, value) {
  if (!rlang::has_name(attributes(value), "name")) {
    cli::cli_abort("Can't find {.val name} for vertex attribute.")
  }
  if (
    !rlang::has_name(attributes(value), "value") &&
      !is_complete_iterator(value)
  ) {
    cli::cli_abort(
      c(
        "Can't find {.val value} for vertex attribute {.val {attr(value, 'name')}}.",
        i = "Removing an attribute is only supported for the whole vertex sequence, e.g. {.code V(g)${attr(value, 'name')} <- NULL}, not a subset. Use {.fn delete_vertex_attr}."
      )
    )
  }
  if (is.null(get_vs_graph(x))) {
    cli::cli_abort("Graph is unknown.", .internal = TRUE)
  }
  value
}

#' @method [<- igraph.vs
#' @name igraph-vs-attributes
#' @export
`[<-.igraph.vs` <- `[[<-.igraph.vs`

#' @param i Index.
#' @method [[<- igraph.es
#' @name igraph-es-attributes
#' @export
`[[<-.igraph.es` <- function(x, i, value) {
  if (!rlang::has_name(attributes(value), "name")) {
    cli::cli_abort("Can't find {.val name} for edge attribute.")
  }
  if (
    !rlang::has_name(attributes(value), "value") &&
      !is_complete_iterator(value)
  ) {
    cli::cli_abort(
      c(
        "Can't find {.val value} for edge attribute {.val {attr(value, 'name')}}.",
        i = "Removing an attribute is only supported for the whole edge sequence, e.g. {.code E(g)${attr(value, 'name')} <- NULL}, not a subset. Use {.fn delete_edge_attr}."
      )
    )
  }
  if (is.null(get_es_graph(x))) {
    cli::cli_abort("Graph is unknown.", .internal = TRUE)
  }
  value
}

#' @method [<- igraph.es
#' @name igraph-es-attributes
#' @export
`[<-.igraph.es` <- `[[<-.igraph.es`

#' Query or set attributes of the vertices in a vertex sequence
#'
#' The `$` operator is a syntactic sugar to query and set the
#' attributes of the vertices in a vertex sequence.
#'
#' @details
#' The query form of `$` is a shortcut for
#' [vertex_attr()], e.g. `V(g)[idx]$attr` is equivalent
#' to `vertex_attr(g, attr, V(g)[idx])`.
#'
#' The assignment form of `$` is a shortcut for
#' [set_vertex_attr()], e.g. `V(g)[idx]$attr <- value` is
#' equivalent to `g <- set_vertex_attr(g, attr, V(g)[idx], value)`.
#'
#' @param x A vertex sequence. For `V<-` it is a graph.
#' @param name Name of the vertex attribute to query or set.
#' @return A vector or list, containing the values of
#'   attribute `name` for the vertices in the vertex sequence.
#'   For numeric, character or logical attributes, it is a vector of the
#'   appropriate type, otherwise it is a list.
#'
#' @method $ igraph.vs
#' @name igraph-vs-attributes
#'
#' @export
#' @family vertex and edge sequences
#' @family attributes
#' @examples
#' g <- make_(
#'   ring(10),
#'   with_vertex_(
#'     name = LETTERS[1:10],
#'     color = sample(1:2, 10, replace = TRUE)
#'   )
#' )
#' V(g)$name
#' V(g)$color
#' V(g)$frame.color <- V(g)$color
#'
#' # color vertices of the largest component
#' largest_comp <- function(graph) {
#'   cl <- components(graph)
#'   V(graph)[which.max(cl$csize) == cl$membership]
#' }
#' g <- sample_(
#'   gnp(100, 2 / 100),
#'   with_vertex_(size = 3, label = ""),
#'   with_graph_(layout = layout_with_fr)
#' )
#' giant_v <- largest_comp(g)
#' V(g)$color <- "blue"
#' V(g)[giant_v]$color <- "orange"
#' plot(g)
`$.igraph.vs` <- function(x, name) {
  graph <- get_vs_graph(x)
  if (is.null(graph)) {
    cli::cli_abort("Can't find graph.")
  }
  res <- vertex_attr(graph, name, x)
  if (is_single_index(x)) {
    res[[1]]
  } else {
    res
  }
}

#' Query or set attributes of the edges in an edge sequence
#'
#' The `$` operator is a syntactic sugar to query and set
#' edge attributes, for edges in an edge sequence.
#'
#' @details
#' The query form of `$` is a shortcut for [edge_attr()],
#' e.g. `E(g)[idx]$attr` is equivalent to `edge_attr(g, attr,
#' E(g)[idx])`.
#'
#' The assignment form of `$` is a shortcut for
#' [set_edge_attr()], e.g. `E(g)[idx]$attr <- value` is
#' equivalent to `g <- set_edge_attr(g, attr, E(g)[idx], value)`.
#'
#' @param x An edge sequence. For `E<-` it is a graph.
#' @param name Name of the edge attribute to query or set.
#' @return A vector or list, containing the values of the attribute
#'   `name` for the edges in the sequence. For numeric, character or
#'   logical attributes, it is a vector of the appropriate type, otherwise
#'   it is a list.
#'
#' @method $ igraph.es
#' @name igraph-es-attributes
#'
#' @export
#' @examples
#' # color edges of the largest component
#' largest_comp <- function(graph) {
#'   cl <- components(graph)
#'   V(graph)[which.max(cl$csize) == cl$membership]
#' }
#' g <- sample_(
#'   gnp(100, 1 / 100),
#'   with_vertex_(size = 3, label = ""),
#'   with_graph_(layout = layout_with_fr)
#' )
#' giant_v <- largest_comp(g)
#' E(g)$color <- "orange"
#' E(g)[giant_v %--% giant_v]$color <- "blue"
#' plot(g)
`$.igraph.es` <- function(x, name) {
  graph <- get_es_graph(x)
  if (is.null(graph)) {
    cli::cli_abort("Can't find graph.")
  }
  res <- edge_attr(graph, name, x)
  if (is_single_index(x)) {
    res[[1]]
  } else {
    res
  }
}

#' @param value New value of the attribute, for the vertices in the
#'   vertex sequence.
#'
#' @method $<- igraph.vs
#' @name igraph-vs-attributes
#' @export
`$<-.igraph.vs` <- function(x, name, value) {
  if (is.null(get_vs_graph(x))) {
    cli::cli_abort("Can't find graph.")
  }
  attr(x, "name") <- name
  attr(x, "value") <- value
  x
}

#' @param value New value of the attribute, for the edges in the edge
#'   sequence.
#' @method $<- igraph.es
#' @name igraph-es-attributes
#' @export
#' @family vertex and edge sequences
`$<-.igraph.es` <- function(x, name, value) {
  if (is.null(get_es_graph(x))) {
    cli::cli_abort("Can't find graph.")
  }
  attr(x, "name") <- name
  attr(x, "value") <- value
  x
}

#' @name igraph-vs-attributes
#' @export
`V<-` <- function(x, value) {
  ensure_igraph(x)
  if (!rlang::has_name(attributes(value), "name")) {
    cli::cli_abort("Can't find {.val name} for vertex attribute.")
  }
  if (!rlang::has_name(attributes(value), "value")) {
    if (is_complete_iterator(value)) {
      return(delete_vertex_attr(x, attr(value, "name")))
    }
    cli::cli_abort(
      c(
        "Can't find {.val value} for vertex attribute {.val {attr(value, 'name')}}.",
        i = "Removing an attribute is only supported for the whole vertex sequence, e.g. {.code V(g)${attr(value, 'name')} <- NULL}, not a subset. Use {.fn delete_vertex_attr}."
      )
    )
  }
  i_set_vertex_attr(
    x,
    name = attr(value, "name"),
    index = value,
    value = attr(value, "value"),
    check = FALSE
  )
}

#' @param path Select edges along a path, given by a vertex sequence See
#'   [E()].
#' @param P Select edges via pairs of vertices. See [E()].
#' @param directed Whether to use edge directions for the `path` or
#'   `P` arguments.
#' @name igraph-es-attributes
#' @export
`E<-` <- function(x, path = NULL, P = NULL, directed = NULL, value) {
  ensure_igraph(x)
  if (!rlang::has_name(attributes(value), "name")) {
    cli::cli_abort("Can't find {.val name} for edge attribute.")
  }
  if (!rlang::has_name(attributes(value), "value")) {
    if (is_complete_iterator(value)) {
      return(delete_edge_attr(x, attr(value, "name")))
    }
    cli::cli_abort(
      c(
        "Can't find {.val value} for edge attribute {.val {attr(value, 'name')}}.",
        i = "Removing an attribute is only supported for the whole edge sequence, e.g. {.code E(g)${attr(value, 'name')} <- NULL}, not a subset. Use {.fn delete_edge_attr}."
      )
    )
  }
  i_set_edge_attr(
    x,
    name = attr(value, "name"),
    index = value,
    value = attr(value, "value"),
    check = FALSE
  )
}

#' Show a vertex sequence on the screen
#'
#' For long vertex sequences, the printing is truncated to fit to the
#' screen. Use [print()] explicitly and the `full` argument to
#' see the full sequence.
#'
#' Vertex sequence created with the double bracket operator are
#' printed differently, together with all attributes of the vertices
#' in the sequence, as a table.
#'
#' @param x A vertex sequence.
#' @param full Whether to show the full sequence, or truncate the output
#'   to the screen size.
#' @inheritParams print.igraph
#' @param ... These arguments are currently ignored.
#' @return The vertex sequence, invisibly.
#'
#' @method print igraph.vs
#' @export
#' @family vertex and edge sequences
#' @examples
#' # Unnamed graphs
#' g <- make_ring(10)
#' V(g)
#'
#' # Named graphs
#' g2 <- make_ring(10) %>%
#'   set_vertex_attr("name", value = LETTERS[1:10])
#' V(g2)
#'
#' # All vertices in the sequence
#' g3 <- make_ring(1000)
#' V(g3)
#' print(V(g3), full = TRUE)
#'
#' # Metadata
#' g4 <- make_ring(10) %>%
#'   set_vertex_attr("name", value = LETTERS[1:10]) %>%
#'   set_vertex_attr("color", value = "red")
#' V(g4)[[]]
#' V(g4)[[2:5, 7:8]]
print.igraph.vs <- function(
  x,
  full = igraph_opt("print.full"),
  id = igraph_opt("print.id"),
  ...
) {
  if (!is_cli_style()) {
    return(print_igraph_vs_legacy(x, full = full, id = id, ...))
  }

  local_cli_ascii_under_sweave()
  print_igraph_vs_cli(x, full = full, id = id, ...)
}

print_igraph_vs_legacy <- function(
  x,
  full = igraph_opt("print.full"),
  id = igraph_opt("print.id"),
  ...
) {
  graph <- get_vs_graph(x)
  if (!is.null(graph)) {
    vertices <- V(graph)
  } else {
    vertices <- NULL
  }
  len <- length(x)
  gid <- graph_id(x)

  title <- "+ " %+%
    chr(len) %+%
    "/" %+%
    (if (is.null(vertices)) "?" else chr(length(vertices))) %+%
    (if (len == 1) " vertex" else " vertices") %+%
    (if (!is.null(names(vertices))) ", named" else "") %+%
    (if (isTRUE(id) && !is.na(gid)) {
      paste(", from", substr(gid, 1, 7))
    } else {
      ""
    }) %+%
    (if (is.null(graph)) " (deleted)" else "") %+%
    ":\n"
  cat(title)

  if (
    is_single_index(x) &&
      !is.null(graph) &&
      length(vertex_attr_names(graph)) > 0
  ) {
    ## Double bracket
    va <- vertex_attr(graph)
    if (all(sapply(va, is.atomic))) {
      print(list2DF(va)[
        as.vector(x),
        ,
        drop = FALSE
      ])
    } else {
      print(lapply(va, "[", as.vector(x)))
    }
  } else {
    ## Single bracket

    if (!is.null(names(vertices))) {
      x2 <- names(vertices)[as.vector(x)]
      if (!is.null(names(x)) && !identical(names(x), x2)) {
        names(x2) <- names(x)
      }
    } else {
      x2 <- as.vector(x)
    }
    if (length(x2)) {
      if (is.logical(full) && full) {
        print(x2, quote = FALSE)
      } else {
        head_print(
          x2,
          omitted_footer = "+ ... omitted several vertices\n",
          quote = FALSE,
          max_lines = igraph_opt("auto.print.lines")
        )
      }
    }
  }

  invisible(x)
}

#' Print an edge sequence to the screen
#'
#' For long edge sequences, the printing is truncated to fit to the
#' screen. Use [print()] explicitly and the `full` argument to
#' see the full sequence.
#'
#' Edge sequences created with the double bracket operator are printed
#' differently, together with all attributes of the edges in the sequence,
#' as a table.
#'
#' @param x An edge sequence.
#' @param full Whether to show the full sequence, or truncate the output
#'   to the screen size.
#' @inheritParams print.igraph
#' @param ... Currently ignored.
#' @return The edge sequence, invisibly.
#'
#' @method print igraph.es
#' @export
#' @family vertex and edge sequences
#' @examples
#' # Unnamed graphs
#' g <- make_ring(10)
#' E(g)
#'
#' # Named graphs
#' g2 <- make_ring(10) %>%
#'   set_vertex_attr("name", value = LETTERS[1:10])
#' E(g2)
#'
#' # All edges in a long sequence
#' g3 <- make_ring(200)
#' E(g3)
#' E(g3) %>% print(full = TRUE)
#'
#' # Metadata
#' g4 <- make_ring(10) %>%
#'   set_vertex_attr("name", value = LETTERS[1:10]) %>%
#'   set_edge_attr("weight", value = 1:10) %>%
#'   set_edge_attr("color", value = "green")
#' E(g4)
#' E(g4)[[]]
#' E(g4)[[1:5]]
print.igraph.es <- function(
  x,
  full = igraph_opt("print.full"),
  id = igraph_opt("print.id"),
  ...
) {
  if (!is_cli_style()) {
    return(print_igraph_es_legacy(x, full = full, id = id, ...))
  }

  local_cli_ascii_under_sweave()
  print_igraph_es_cli(x, full = full, id = id, ...)
}

print_igraph_es_legacy <- function(
  x,
  full = igraph_opt("print.full"),
  id = igraph_opt("print.id"),
  ...
) {
  graph <- get_es_graph(x)
  ml <- if (identical(full, TRUE)) NULL else igraph_opt("auto.print.lines")
  .print.edges.compressed(
    x = graph,
    edges = x,
    max.lines = ml,
    names = TRUE,
    num = TRUE,
    id = id
  )
  invisible(x)
}

# cli-styled printing for vertex/edge sequences -----------------

print_igraph_vs_cli <- function(
  x,
  full = igraph_opt("print.full"),
  id = igraph_opt("print.id"),
  ...
) {
  graph <- get_vs_graph(x)
  vertices <- if (!is.null(graph)) V(graph) else NULL
  total <- if (is.null(vertices)) "?" else as.character(length(vertices))
  graph_id_short <- graph_id(x)

  middot <- middot_cli()
  # `id` comes from an option and may be NULL/NA, so guard with isTRUE().
  flags <- c(
    if (!is.null(vertices) && !is.null(names(vertices))) "named",
    if (isTRUE(id) && !is.na(graph_id_short)) {
      paste("from", substr(graph_id_short, 1, 7))
    },
    if (is.null(graph)) "deleted"
  )

  title <- paste0(
    "<vertex sequence> ",
    length(x),
    "/",
    total,
    flag_suffix_cli(flags, middot)
  )
  cli_section(title, blank = FALSE)

  # A vertex sequence prints in one of two layouts:
  #
  #   * detailed -- one row per selected vertex with every vertex attribute as
  #     a column (a metadata table); produced by `V(g)[[...]]`.
  #   * compact  -- a bare list of vertex ids, or names when present; produced
  #     by `V(g)[...]`.
  #
  # `[[` and `[` build the *same* underlying sequence: `[[.igraph.vs` merely
  # tags its result with a "single" attribute, which is_single_index() reads
  # here. So the only signal asking for the detailed view is that flag. We use
  # the table only when it is set AND the graph is still alive (a sequence can
  # outlive its graph) AND the graph actually has attributes to tabulate;
  # anything else falls through to the compact list below.
  if (
    is_single_index(x) &&
      !is.null(graph) &&
      length(vertex_attr_names(graph)) > 0
  ) {
    vertex_attrs <- vertex_attr(graph)
    # A data.frame needs flat columns, so it works only when every attribute is
    # atomic. If any attribute is list-valued, drop to a named list sliced to
    # the selected vertices instead of forcing it into a table.
    if (all(vapply(vertex_attrs, is.atomic, logical(1)))) {
      print(list2DF(vertex_attrs)[
        as.vector(x),
        ,
        drop = FALSE
      ])
    } else {
      print(lapply(vertex_attrs, "[", as.vector(x)))
    }
  } else {
    # Otherwise just list the vertices (by name when available).
    if (!is.null(names(vertices))) {
      x2 <- names(vertices)[as.vector(x)]
      if (!is.null(names(x)) && !identical(names(x), x2)) {
        names(x2) <- names(x)
      }
    } else {
      x2 <- as.vector(x)
    }
    if (length(x2)) {
      max_lines <- if (isTRUE(full)) NULL else igraph_opt("auto.print.lines")
      print_cli_lines(x2, max_lines, "+ ... omitted several vertices\n")
    }
  }

  invisible(x)
}

print_igraph_es_cli <- function(
  x,
  full = igraph_opt("print.full"),
  id = igraph_opt("print.id"),
  ...
) {
  graph <- get_es_graph(x)
  total <- if (is.null(graph)) "?" else as.character(gsize(graph))
  graph_id_short <- graph_id(x)
  has_vnames <- !is.null(attr(x, "vnames"))

  middot <- middot_cli()
  # `id` comes from an option and may be NULL/NA, so guard with isTRUE().
  flags <- c(
    if (has_vnames) "vertex names",
    if (isTRUE(id) && !is.na(graph_id_short)) {
      paste("from", substr(graph_id_short, 1, 7))
    },
    if (is.null(graph)) "deleted"
  )

  title <- paste0(
    "<edge sequence> ",
    length(x),
    "/",
    total,
    flag_suffix_cli(flags, middot)
  )
  cli_section(title, blank = FALSE)

  if (length(x) == 0) {
    return(invisible(x))
  }

  # An edge sequence prints in one of two layouts, mirroring vertex sequences:
  #
  #   * detailed -- one row per selected edge with its endpoints and every edge
  #     attribute as columns (a metadata table); produced by `E(g)[[...]]`.
  #   * compact  -- a list of "tail <arrow> head" strings; produced by
  #     `E(g)[...]`. Handled further below.
  #
  # As with vertex sequences, `[[` and `[` build the same underlying sequence;
  # `[[.igraph.es` only tags its result with the "single" attribute that
  # is_single_index() reads here. The table needs only that flag and a live
  # graph -- unlike the vertex case there is no attribute-count check, because
  # an edge always has endpoints to tabulate (the tail/head names plus their
  # raw numeric ids in tid/hid), so the table is never empty.
  if (is_single_index(x) && !is.null(graph)) {
    print_edge_detail(graph, x)
    return(invisible(x))
  }

  max_lines <- if (isTRUE(full)) NULL else igraph_opt("auto.print.lines")

  if (!is.null(graph)) {
    # Live graph: render endpoints with arrows.
    # NA entries (e.g. "no inbound edge" from shortest_paths()) have no ends.
    arrow <- edge_arrow_cli(is_directed(graph))
    names <- has_vnames || is_named(graph)
    ids <- as.vector(x)
    body <- function(i) {
      out <- rep("NA", length(i))
      ok <- !is.na(ids[i])
      if (any(ok)) {
        endpoints <- ends(graph, ids[i][ok], names = names)
        out[ok] <- format_cli_edge_endpoints(endpoints, arrow)
      }
      out
    }
  } else {
    # Graph was deleted: fall back to stored vertex names / ids.
    body <- if (!is.null(attr(x, "vnames"))) {
      as.vector(attr(x, "vnames"))
    } else if (!is.null(names(x))) {
      names(x)
    } else {
      as.vector(x)
    }
  }
  print_cli_lines(
    body,
    max_lines,
    "+ ... omitted several edges\n",
    n = length(x)
  )
  invisible(x)
}

# these are internal

as_igraph_vs <- function(graph, v, na.ok = FALSE) {
  if (inherits(v, "igraph.vs") && !is.null(graph) && !warn_version(graph)) {
    if (get_graph_id(graph) != get_vs_graph_id(v)) {
      cli::cli_abort("Cannot use a vertex sequence from another graph.")
    }
  }
  if (is.character(v) && "name" %in% vertex_attr_names(graph)) {
    v <- as.numeric(match(v, vertex_attr(graph)$name))
    if (!na.ok && anyNA(v)) {
      cli::cli_abort("Invalid vertex names")
    }
    v
  } else {
    if (is.logical(v)) {
      res <- as.vector(V(graph))[v]
    } else if (is.numeric(v) && any(v < 0, na.rm = TRUE)) {
      res <- as.vector(V(graph))[v]
    } else {
      res <- as.numeric(v)
    }
    if (!na.ok && anyNA(res)) {
      cli::cli_abort("Invalid vertex name(s)")
    }
    res
  }
}

# Resolves `v` to the ID of exactly one vertex, for arguments that take a single vertex.
# A negative ID is rejected instead of being read as R's "all but" indexing,
# and several vertices are rejected instead of silently using the first one (#699).
as_igraph_single_vs <- function(
  graph,
  v,
  arg = rlang::caller_arg(v),
  call = rlang::caller_env()
) {
  if (is.numeric(v) && !inherits(v, "igraph.vs") && any(v < 0, na.rm = TRUE)) {
    cli::cli_abort(
      "{.arg {arg}} must be a positive vertex ID, not a negative one.",
      call = call
    )
  }
  res <- as_igraph_vs(graph, v)
  if (length(res) != 1) {
    cli::cli_abort(
      "{.arg {arg}} must specify exactly one vertex, not {length(res)}.",
      call = call
    )
  }
  res
}

# Resolves each element of the list `x` to the IDs of existing vertices of `graph`,
# for arguments that take a list of vertex sets.
# Unlike as_igraph_vs(), every ID is range-checked,
# because some C functions that take such a list do not check it themselves (#3198),
# and a negative ID is rejected instead of being read as R's "all but" indexing.
# `NULL` is rejected: it would reach C as an uninitialised list.
# Optional arguments are wrapped in `if (!is.null())` by the generated code.
as_igraph_vs_list <- function(
  graph,
  x,
  arg = rlang::caller_arg(x),
  call = rlang::caller_env()
) {
  if (!is.list(x)) {
    cli::cli_abort(
      "{.arg {arg}} must be a list of vertex sets, not {.obj_type_friendly {x}}.",
      call = call
    )
  }
  n <- vcount(graph)
  # Computed once: a list such as ego() gives can have one element per vertex.
  graph_id <- if (warn_version(graph)) NA_character_ else get_graph_id(graph)
  lapply(seq_along(x), function(i) {
    v <- x[[i]]
    if (is.null(v)) {
      # A NULL element is an empty set.
      return(numeric())
    }
    if (inherits(v, "igraph.vs")) {
      vs_id <- get_vs_graph_id(v)
      if (!is.na(graph_id) && !is.null(vs_id) && !identical(vs_id, graph_id)) {
        cli::cli_abort(
          "Element {i} of {.arg {arg}} is a vertex sequence from another graph.",
          call = call
        )
      }
      res <- as.numeric(v)
    } else if (is.numeric(v)) {
      res <- as.numeric(v)
    } else if (is.character(v) || is.logical(v)) {
      res <- suppressWarnings(as_igraph_vs(graph, v, na.ok = TRUE))
    } else {
      cli::cli_abort(
        "Element {i} of {.arg {arg}} must be a vector of vertex IDs or names, not {.obj_type_friendly {v}}.",
        call = call
      )
    }
    if (anyNA(res) || any(res < 1) || any(res > n) || any(res != trunc(res))) {
      cli::cli_abort(
        c(
          "Element {i} of {.arg {arg}} contains invalid vertices.",
          i = "Vertex IDs must be whole numbers between 1 and {n}, and vertex names must exist in the graph."
        ),
        call = call
      )
    }
    res
  })
}

as_igraph_es <- function(graph, e) {
  if (inherits(e, "igraph.es") && !is.null(graph) && !warn_version(graph)) {
    if (get_graph_id(graph) != get_es_graph_id(e)) {
      cli::cli_abort("Cannot use an edge sequence from another graph.")
    }
  }
  if (is.character(e)) {
    Pairs <- grep("|", e, fixed = TRUE)
    Names <- if (length(Pairs) == 0) seq_along(e) else -Pairs
    res <- numeric(length(e))

    ## Based on vertex ids/names
    if (length(Pairs) != 0) {
      vv <- strsplit(e[Pairs], "|", fixed = TRUE)
      vl <- lengths(vv)
      if (any(vl != 2)) {
        cli::cli_abort("Invalid edge name: {.val {e[Pairs][vl != 2][1]}}.")
      }
      res[Pairs] <- es_pair_ids(graph, es_pair_vids(graph, vv))
    }

    ## Based on edge ids/names
    if (length(Names) != 0) {
      if ("name" %in% edge_attr_names(graph)) {
        res[Names] <- as.numeric(match(e[Names], edge_attr(graph, "name")))
      } else {
        # Non-numeric names become `NA` and are reported below.
        res[Names] <- suppressWarnings(as.numeric(e[Names]))
      }
    }
  } else {
    res <- as.numeric(e)
  }
  if (anyNA(res)) {
    if (is.character(e)) {
      cli::cli_abort("Invalid edge names: {.val {e[is.na(res)]}}.")
    }
    cli::cli_abort("Invalid edge names")
  }
  res
}


# Resolve `"from|to"` edge selectors to edge IDs.
# `vids` holds their vertex IDs, as returned by `es_pair_vids()`.
# In undirected graphs the order of the two vertices does not matter.
# Among parallel edges, the one with the lowest ID is selected,
# like `E(graph)["from|to"]` does.
# A pair that names no edge, or a vertex that does not exist, gives `NA`.
es_pair_ids <- function(graph, vids) {
  res <- rep(NA_real_, ncol(vids))
  ok <- !is.na(vids[1, ]) & !is.na(vids[2, ])
  if (!any(ok)) {
    return(res)
  }
  vids <- vids[, ok, drop = FALSE]
  ids <- get_edge_ids(graph, c(vids))
  # `get_edge_ids()` returns 0 for a pair without an edge.
  ids[ids == 0] <- NA
  if (any_multiple(graph)) {
    # `get_edge_ids()` may return any of the parallel edges.
    found <- which(!is.na(ids))
    parallel <- found[count_multiple_impl(graph, eids = ids[found]) > 1]
    if (length(parallel) > max(100, ecount(graph) / 1000)) {
      # One pass over all edges is faster than many lookups.
      ids[parallel] <- es_pair_match(
        graph,
        vids[, parallel, drop = FALSE],
        seq_len(ecount(graph))
      )
    } else {
      ids[parallel] <- vapply(
        parallel,
        function(k) {
          min(get_all_eids_between_impl(
            graph,
            from = vids[1, k],
            to = vids[2, k]
          ))
        },
        numeric(1)
      )
    }
  }
  res[ok] <- ids
  res
}

# Find the first edge in `edges`, a vector of edge IDs, that connects each of
# the vertex pairs in `vids`, as returned by `es_pair_vids()`.
# Returns positions in `edges`, `NA` where there is no such edge.
es_pair_match <- function(graph, vids, edges) {
  res <- rep(NA_integer_, ncol(vids))
  ok <- !is.na(vids[1, ]) & !is.na(vids[2, ])
  if (!any(ok) || length(edges) == 0) {
    return(res)
  }
  if (
    length(edges) == ecount(graph) && identical(edges, seq_len(ecount(graph)))
  ) {
    el <- as_edgelist(graph, names = FALSE)
  } else {
    el <- ends(graph, edges = edges, names = FALSE)
  }
  edge_keys <- es_pair_key(el[, 1], el[, 2], vcount(graph))
  from <- vids[1, ok]
  to <- vids[2, ok]
  if (is_directed(graph)) {
    res[ok] <- match(es_pair_key(from, to, vcount(graph)), edge_keys)
  } else {
    keys <- es_pair_key(c(from, to), c(to, from), vcount(graph))
    if (length(from) == 1) {
      # `match()` scans linearly for a single value but hashes the table
      # for more, so two scans beat one hash for a single pair.
      both <- c(match(keys[[1]], edge_keys), match(keys[[2]], edge_keys))
    } else {
      # One call hashes `edge_keys` only once for both orientations.
      both <- match(keys, edge_keys)
    }
    res[ok] <- pmin(both[seq_along(from)], both[-seq_along(from)], na.rm = TRUE)
  }
  res
}

# Encode vertex pairs as single values so that `match()` can compare all
# pairs at once.
# A number is faster, but doubles represent `from * (n + 1) + to` exactly
# only while it stays below 2^53; with more vertices, use strings.
es_pair_key <- function(from, to, n) {
  if ((n + 1)^2 < 2^53) {
    from * (n + 1) + to
  } else {
    paste(from, to)
  }
}

# Turn `"from|to"` edge selectors, already split at the bar, into vertex IDs:
# a matrix with the `from` vertices in the first row and the `to` vertices in
# the second.
# The vertices are vertex names in a named graph and vertex IDs otherwise.
# Gives `NA` for a vertex that does not exist and for a selector that is not
# a pair.
es_pair_vids <- function(graph, split) {
  is_pair <- lengths(split) == 2
  if (all(is_pair)) {
    vertices <- unlist(split)
  } else {
    vertices <- matrix(NA_character_, nrow = 2, ncol = length(split))
    vertices[, is_pair] <- unlist(split[is_pair])
  }
  # One `match()` call for both ends hashes the vertex names only once.
  if (is_named(graph)) {
    vids <- match(vertices, vertex_attr(graph, "name"))
  } else {
    vids <- suppressWarnings(as.numeric(vertices))
    invalid <- vids < 1 | vids > vcount(graph) | vids != trunc(vids)
    vids[!is.na(vids) & invalid] <- NA
  }
  matrix(vids, nrow = 2)
}

is_igraph_vs <- function(x) {
  inherits(x, "igraph.vs")
}


is_igraph_es <- function(x) {
  inherits(x, "igraph.es")
}


parse_op_args <- function(..., what, is_fun, as_fun, check_graph = TRUE) {
  args <- list(...)

  if (!all(sapply(args, is_fun))) {
    cli::cli_abort("Not {what} sequence")
  }

  ## get the ids of all graphs
  graph_id <- sapply(args, get_vs_graph_id) %>%
    unique()

  graphs <- args %>%
    lapply(get_vs_graph) %>%
    drop_null()

  addresses <- graphs %>%
    sapply(function(x) x %&&% address(x)) %>%
    unique()

  # Graphs with different IDs usually are different objects too:
  # warn once, whichever check detects it (#1555).
  if (length(graph_id) != 1 || (check_graph && length(addresses) >= 2)) {
    kind <- sub("^an? ", "", what)
    cli::cli_warn(c(
      "Combining {kind} sequences from different graphs.",
      x = "This will not work in future igraph versions."
    ))
  }

  graph <- if (length(graphs)) graphs[[1]]

  args <- lapply(args, unclass)

  list(graph = graph, args = args, id = graph_id)
}


parse_vs_op_args <- function(...) {
  parse_op_args(
    ...,
    what = "a vertex",
    is_fun = is_igraph_vs,
    as_fun = as_igraph_vs
  )
}


parse_es_op_args <- function(...) {
  parse_op_args(
    ...,
    what = "an edge",
    is_fun = is_igraph_es,
    as_fun = as_igraph_es
  )
}


create_op_result <- function(parsed, result, class, args) {
  result <- add_vses_graph_ref(result, parsed$graph)
  class(result) <- class
  ## c() drops names for zero length vectors. Why???
  if (
    !length(result) &&
      any(sapply(args, function(x) !is.null(names(x))))
  ) {
    names(result) <- character()
  }
  result
}


#' Remove duplicate vertices from a vertex sequence
#'
#' @param x A vertex sequence.
#' @param incomparables a vector of values that cannot be compared.
#'   Passed to base function `duplicated`. See details there.
#' @param ... Passed to base function `duplicated()`.
#' @return A vertex sequence with the duplicate vertices removed.
#'
#' @method unique igraph.vs
#' @family vertex and edge sequence operations
#' @export
#' @examples
#' g <- make_(ring(10), with_vertex_(name = LETTERS[1:10]))
#' V(g)[1, 1:5, 1:10, 5:10]
#' V(g)[1, 1:5, 1:10, 5:10] %>% unique()
unique.igraph.vs <- function(x, incomparables = FALSE, ...) {
  x[!duplicated(x, incomparables = incomparables, ...)]
}


#' Remove duplicate edges from an edge sequence
#'
#' @param x An edge sequence.
#' @param incomparables a vector of values that cannot be compared.
#'   Passed to base function `duplicated`. See details there.
#' @param ... Passed to base function `duplicated()`.
#' @return An edge sequence with the duplicate vertices removed.
#'
#' @method unique igraph.es
#' @family vertex and edge sequence operations
#' @export
#' @examples
#' g <- make_(ring(10), with_vertex_(name = LETTERS[1:10]))
#' E(g)[1, 1:5, 1:10, 5:10]
#' E(g)[1, 1:5, 1:10, 5:10] %>% unique()
unique.igraph.es <- function(x, incomparables = FALSE, ...) {
  x[!duplicated(x, incomparables = incomparables, ...)]
}


#' Concatenate vertex sequences
#'
#' @param ... The vertex sequences to concatenate. They must
#'   refer to the same graph.
#' @param recursive Ignored, included for S3 compatibility with
#'   the base `c` function.
#' @return A vertex sequence, the input sequences concatenated.
#'
#' @method c igraph.vs
#' @family vertex and edge sequence operations
#' @export
#' @examples
#' g <- make_(ring(10), with_vertex_(name = LETTERS[1:10]))
#' c(V(g)[1], V(g)["A"], V(g)[1:4])
c.igraph.vs <- function(..., recursive = FALSE) {
  parsed <- parse_vs_op_args(...)
  res <- do_call(c, .args = parsed$args)
  create_op_result(parsed, res, "igraph.vs", list(...))
}


#' Concatenate edge sequences
#'
#' @param ... The edge sequences to concatenate. They must
#'   all refer to the same graph.
#' @param recursive Ignored, included for S3 compatibility with the
#'   base `c` function.
#' @return An edge sequence, the input sequences concatenated.
#'
#' @method c igraph.es
#' @family vertex and edge sequence operations
#' @export
#' @examples
#' g <- make_(ring(10), with_vertex_(name = LETTERS[1:10]))
#' c(E(g)[1], E(g)["A|B"], E(g)[1:4])
c.igraph.es <- function(..., recursive = FALSE) {
  parsed <- parse_es_op_args(...)
  res <- do_call(c, .args = parsed$args)
  res <- create_op_result(parsed, res, "igraph.es", list(...))
  attr(res, "vnames") <- do_call(c, .args = lapply(list(...), attr, "vnames"))
  res
}


#' Union of vertex sequences
#'
#' @details
#' They must belong to the same graph. Note that this function has
#' \sQuote{set} semantics and the multiplicity of vertices is lost in the
#' result. (This is to match the behavior of the based `unique`
#' function.)
#'
#' @param ... The vertex sequences to take the union of.
#' @return A vertex sequence that contains all vertices in the given
#'   sequences, exactly once.
#'
#' @method union igraph.vs
#' @family vertex and edge sequence operations
#' @export
#' @examples
#' g <- make_(ring(10), with_vertex_(name = LETTERS[1:10]))
#' union(V(g)[1:6], V(g)[5:10])
union.igraph.vs <- function(...) {
  unique(c(...))
}


#' Union of edge sequences
#'
#' @details
#' They must belong to the same graph. Note that this function has
#' \sQuote{set} semantics and the multiplicity of edges is lost in the
#' result. (This is to match the behavior of the based `unique`
#' function.)
#'
#' @param ... The edge sequences to take the union of.
#' @return An edge sequence that contains all edges in the given
#'   sequences, exactly once.
#'
#' @method union igraph.es
#' @family vertex and edge sequence operations
#' @export
#' @examples
#' g <- make_(ring(10), with_vertex_(name = LETTERS[1:10]))
#' union(E(g)[1:6], E(g)[5:9], E(g)["A|J"])
union.igraph.es <- union.igraph.vs


#' Intersection of vertex sequences
#'
#' @details
#' They must belong to the same graph. Note that this function has
#' \sQuote{set} semantics and the multiplicity of vertices is lost in the
#' result.
#'
#' @param ... The vertex sequences to take the intersection of.
#' @return A vertex sequence that contains vertices that appear in all
#'   given sequences, each vertex exactly once.
#'
#' @method intersection igraph.vs
#' @family vertex and edge sequence operations
#' @export
#' @examples
#' g <- make_(ring(10), with_vertex_(name = LETTERS[1:10]))
#' intersection(E(g)[1:6], E(g)[5:9])
intersection.igraph.vs <- function(...) {
  ifun <- function(x, y) {
    unique(y[match(as.vector(x), y, 0L)])
  }
  Reduce(ifun, list(...))
}


#' Intersection of edge sequences
#'
#' @details
#' They must belong to the same graph. Note that this function has
#' \sQuote{set} semantics and the multiplicity of edges is lost in the
#' result.
#'
#' @param ... The edge sequences to take the intersection of.
#' @return An edge sequence that contains edges that appear in all
#'   given sequences, each edge exactly once.
#'
#' @method intersection igraph.es
#' @family vertex and edge sequence operations
#' @export
#' @examples
#' g <- make_(ring(10), with_vertex_(name = LETTERS[1:10]))
#' intersection(E(g)[1:6], E(g)[5:9])
intersection.igraph.es <- intersection.igraph.vs


#' Difference of vertex sequences
#'
#' @details
#' They must belong to the same graph. Note that this function has
#' \sQuote{set} semantics and the multiplicity of vertices is lost in the
#' result.
#'
#' @param big The \sQuote{big} vertex sequence.
#' @param small The \sQuote{small} vertex sequence.
#' @param ... Ignored, included for S3 signature compatibility.
#' @return A vertex sequence that contains only vertices that are part of
#'   `big`, but not part of `small`.
#'
#' @method difference igraph.vs
#' @family vertex and edge sequence operations
#' @export
#' @examples
#' g <- make_(ring(10), with_vertex_(name = LETTERS[1:10]))
#' difference(V(g), V(g)[6:10])
difference.igraph.vs <- function(big, small, ...) {
  if (!length(big)) {
    big
  } else {
    big[match(big, small, 0L) == 0L]
  }
}


#' Difference of edge sequences
#'
#' @details
#' They must belong to the same graph. Note that this function has
#' \sQuote{set} semantics and the multiplicity of edges is lost in the
#' result.
#'
#' @param big The \sQuote{big} edge sequence.
#' @param small The \sQuote{small} edge sequence.
#' @param ... Ignored, included for S3 signature compatibility.
#' @return An edge sequence that contains only edges that are part of
#'   `big`, but not part of `small`.
#'
#' @method difference igraph.es
#' @family vertex and edge sequence operations
#' @export
#' @examples
#' g <- make_(ring(10), with_vertex_(name = LETTERS[1:10]))
#' difference(V(g), V(g)[6:10])
difference.igraph.es <- difference.igraph.vs


#' Reverse the order in a vertex sequence
#'
#' @param x The vertex sequence to reverse.
#' @return The reversed vertex sequence.
#'
#' @method rev igraph.vs
#' @family vertex and edge sequence operations
#' @export
#' @examples
#' g <- make_(ring(10), with_vertex_(name = LETTERS[1:10]))
#' V(g) %>% rev()
rev.igraph.vs <- function(x) {
  x[rev(seq_along(x))]
}


#' Reverse the order in an edge sequence
#'
#' @param x The edge sequence to reverse.
#' @return The reversed edge sequence.
#'
#' @method rev igraph.es
#' @family vertex and edge sequence operations
#' @export
#' @examples
#' g <- make_(ring(10), with_vertex_(name = LETTERS[1:10]))
#' E(g)
#' E(g) %>% rev()
rev.igraph.es <- rev.igraph.vs

#' Convert a vertex or edge sequence to an ordinary vector
#'
#' @details
#' For graphs without names, a numeric vector is returned, containing the
#' internal numeric vertex or edge IDs.
#'
#' For graphs with names, and vertex sequences, the vertex names are
#' returned in a character vector.
#'
#' For graphs with names and edge sequences, a character vector is
#' returned, with the \sQuote{bar} notation: `a|b` means an edge from
#' vertex `a` to vertex `b`.
#'
#' @param seq The vertex or edge sequence.
#' @return A character or numeric vector, see details below.
#'
#' @export
#' @examples
#' g <- make_ring(10)
#' as_ids(V(g))
#' as_ids(E(g))
#'
#' V(g)$name <- letters[1:10]
#' as_ids(V(g))
#' as_ids(E(g))
#' @family vertex and edge sequences
as_ids <- function(seq) {
  UseMethod("as_ids")
}

#' @method as_ids igraph.vs
#' @rdname as_ids
#' @export
as_ids.igraph.vs <- function(seq) {
  names(seq) %||% as.vector(seq)
}

#' @method as_ids igraph.es
#' @rdname as_ids
#' @export
as_ids.igraph.es <- function(seq) {
  attr(seq, "vnames") %||% as.vector(seq)
}

#' Permute the vertices of a graph
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `permute.vertices()` was renamed to [permute()] to create a more
#' consistent API.
#' @inheritParams permute
#' @keywords internal
#' @export
permute.vertices <- function(graph, permutation) {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "permute.vertices()", "permute()")
  permute(graph = graph, permutation = permutation)
} # nocov end

#   IGraph R package
#   Copyright (C) 2006-2012  Gabor Csardi <csardi.gabor@gmail.com>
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

#' @export
graph.get.isomorphisms.vf2 <- function(
  graph1,
  graph2,
  vertex.color1,
  vertex.color2,
  edge.color1,
  edge.color2
) {
  colors <- vf2_color_codes(
    graph1,
    graph2,
    if (missing(vertex.color1)) missing_arg() else vertex.color1,
    if (missing(vertex.color2)) missing_arg() else vertex.color2,
    if (missing(edge.color1)) missing_arg() else edge.color1,
    if (missing(edge.color2)) missing_arg() else edge.color2
  )
  res <- get_isomorphisms_vf2_impl(
    graph1 = graph1,
    graph2 = graph2,
    vertex_color1 = colors$vertex_color1,
    vertex_color2 = colors$vertex_color2,
    edge_color1 = colors$edge_color1,
    edge_color2 = colors$edge_color2
  )

  # The C function returns each mapping from `graph2` to `graph1`, as the
  # `graph1` vertex ID of each `graph2` vertex.
  # Every mapping is a permutation, so order() inverts it into the mapping
  # from `graph1` to `graph2` that isomorphisms() documents.
  lapply(res, function(.x) V(graph2)[order(.x)])
}

#' @export
graph.get.subisomorphisms.vf2 <- function(
  graph1,
  graph2,
  vertex.color1,
  vertex.color2,
  edge.color1,
  edge.color2
) {
  colors <- vf2_color_codes(
    graph1,
    graph2,
    if (missing(vertex.color1)) missing_arg() else vertex.color1,
    if (missing(vertex.color2)) missing_arg() else vertex.color2,
    if (missing(edge.color1)) missing_arg() else edge.color1,
    if (missing(edge.color2)) missing_arg() else edge.color2
  )
  res <- get_subisomorphisms_vf2_impl(
    graph1 = graph1,
    graph2 = graph2,
    vertex_color1 = colors$vertex_color1,
    vertex_color2 = colors$vertex_color2,
    edge_color1 = colors$edge_color1,
    edge_color2 = colors$edge_color2
  )

  lapply(res, function(.x) V(graph1)[.x + 1])
}

#' @export
graph.isoclass.subgraph <- function(graph, vids) {
  # Argument checks
  ensure_igraph(graph)

  # Function call: isoclass_subgraph_impl() converts vids itself, as upstream
  # takes a vertex selector (krlmlr/igraph@2302f64).
  res <- isoclass_subgraph_impl(
    graph = graph,
    vids = vids
  )
  res
}

#' @rdname isomorphism_mapping
#' @inheritParams rlang::args_dots_empty
#' @export
graph.subisomorphic.lad <- function(
  pattern,
  target,
  ...,
  domains = NULL,
  induced = FALSE,
  map = TRUE,
  all.maps = FALSE,
  time.limit = Inf
) {
  # BEGIN GENERATED ARG_HANDLE: graph.subisomorphic.lad, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    .arg_forbidden <- base::intersect(base::names(base::sys.call()), base::c("t"))
    if (base::length(.arg_forbidden) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_forbidden)}} matches multiple formal arguments of {.fn graph.subisomorphic.lad}.", i = "Spell out the full argument name."))
    # Pre-3.0.0 signature: graph.subisomorphic.lad(pattern, target, domains, induced, map, all.maps, time.limit)
    .old_signature <- function(domains, induced, map, all.maps, time.limit, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn graph.subisomorphic.lad}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn graph.subisomorphic.lad}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(domains)) base::c(domains = "domains"),
        if (!base::missing(induced)) base::c(induced = "induced"),
        if (!base::missing(map)) base::c(map = "map"),
        if (!base::missing(all.maps)) base::c(all.maps = "all.maps"),
        if (!base::missing(time.limit)) base::c(time.limit = "time.limit")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(domains)) "domains",
      if (!base::missing(induced)) "induced",
      if (!base::missing(map)) "map",
      if (!base::missing(all.maps)) "all.maps",
      if (!base::missing(time.limit)) "time.limit"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("domains", "induced", "map", "all.maps", "time.limit")[base::pmatch(.arg_tags, base::c("domains", "induced", "map", "all.maps", "time.limit"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `graph.subisomorphic.lad()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  graph.subisomorphic.lad(", base::paste(base::c("pattern", "target", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    graph.subisomorphic.lad(", base::paste(base::c("pattern", "target", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  # Argument checks
  ensure_igraph(pattern)
  ensure_igraph(target)
  induced <- as.logical(induced)
  if (time.limit == Inf) {
    time.limit <- 0
  } else {
    time.limit <- as.numeric(time.limit)
  }
  map <- as.logical(map)
  all.maps <- as.logical(all.maps)
  if (!is.null(domains)) {
    if (!is.list(domains)) {
      cli::cli_abort(
        "{.arg domains} must be a list of vertex vectors from {.arg target}."
      )
    }
    if (length(domains) != vcount(pattern)) {
      cli::cli_abort(
        "{.arg domains} length and {.arg pattern} number of vertices must match."
      )
    }
    domains <- lapply(domains, function(x) as_igraph_vs(target, x) - 1)
  }

  on.exit(.Call(Rx_igraph_finalizer))
  # Function call
  res <- .Call(
    Rx_igraph_subisomorphic_lad,
    pattern,
    target,
    domains,
    induced,
    time.limit,
    map,
    all.maps
  )

  if (map) {
    res$map <- res$map + 1
    if (igraph_opt("add.vertex.names") && is_named(target)) {
      names(res$map) <- V(target)$name[res$map]
    }
  }
  if (all.maps) {
    res$maps <- lapply(res$maps, function(.x) V(target)[.x + 1])
  }

  res
}

## ----------------------------------------------------------------------
## NEW API

#' Decide if two graphs are isomorphic
#'
#' @section \sQuote{auto} method:
#' It tries to select the appropriate method based on the two graphs.
#' This is the algorithm it uses:
#' \enumerate{
#'   \item If the two graphs do not agree on their order and size
#'     (i.e. number of vertices and edges), then return `FALSE`.
#'   \item If the graphs have three or four vertices, then the
#'     \sQuote{direct} method is used.
#'   \item If the graphs are directed, then the \sQuote{vf2} method is
#'     used.
#'   \item Otherwise the \sQuote{bliss} method is used.
#' }
#'
#' @section \sQuote{direct} method:
#' This method only works on graphs with three or four vertices,
#' and it is based on a pre-calculated and stored table. It does not
#' have any extra arguments.
#'
#' @section \sQuote{vf2} method:
#' This method uses the VF2 algorithm by Cordella, Foggia et al., see
#' references below.
#'
#' Both graphs must be simple.
#' Graphs with self-loops are rejected with an error.
#' For performance reasons, multi-edges are not checked for.
#' It is your responsibility to ensure that neither graph has multi-edges, otherwise the results may be incorrect.
#' Use [any_multiple()] to test for them.
#'
#' To use VF2 on graphs with multi-edges or self-loops, convert both graphs with [simplify_and_colorize()] first.
#' This stores the edge and self-loop multiplicities in the `color` edge and vertex attributes, which VF2 uses by default.
#' All existing attributes, including colors, are discarded.
#' Alternatively, use the \sQuote{auto} method, which supports multi-edges and self-loops, but ignores colors.
#'
#' VF2 supports vertex and edge colors, and has the following extra arguments:
#' \describe{
#'     \item{vertex.color1, vertex.color2}{
#'       Optional vectors giving the colors of the vertices for colored graph isomorphism.
#'       Colors can be numbers, strings or factors; only equal colors match,
#'       and factors are compared by their labels.
#'       If they are not given, but the graph has a \dQuote{color} vertex attribute, then it will be used.
#'       If you want to ignore these attributes, then supply `NULL` for both of these arguments.
#'       See also examples below.
#'     }
#'     \item{edge.color1, edge.color2}{
#'       Optional vectors giving the colors of the edges for edge-colored (sub)graph isomorphism.
#'       Colors can be numbers, strings or factors; only equal colors match,
#'       and factors are compared by their labels.
#'       If they are not given, but the graph has a \dQuote{color} edge attribute, then it will be used.
#'       If you want to ignore these attributes, then supply `NULL` for both of these arguments.
#'     }
#'   }
#'
#' @section \sQuote{bliss} method:
#' Uses the BLISS algorithm by Junttila and Kaski, and it works for
#' undirected graphs. For both graphs the
#' [canonical_permutation()] and then the [permute()]
#' function is called to transfer them into canonical form; finally the
#' canonical forms are compared.
#' Extra arguments:
#' \describe{
#'     \item{sh}{
#'       Character constant, the heuristics to use in the BLISS algorithm for `graph1` and `graph2`. See the `sh` argument of [canonical_permutation()] for possible values.
#'     }
#'   }
#' `sh` defaults to \sQuote{fm}.
#'
#' @param graph1 The first graph.
#' @param graph2 The second graph.
#' @param algorithm The method to use. Possible values: \sQuote{auto},
#'   \sQuote{direct}, \sQuote{vf2}, \sQuote{bliss}. See their details
#'   below.
#' @param method `r lifecycle::badge("deprecated")` Use `algorithm` instead.
#' @param ... Additional arguments, passed to the various methods.
#' @return Logical scalar, `TRUE` if the graphs are isomorphic.
#'   [graph.isomorphic.vf2()] and [graph.isomorphic.bliss()] also return
#'   one mapping between the vertices of the two graphs, and
#'   [isomorphisms()] returns all of them.
#'
#' @aliases graph.isomorphic graph.isomorphic.34
#'
#' @references
#'  Tommi Junttila and Petteri Kaski: Engineering an Efficient Canonical
#'  Labeling Tool for Large and Sparse Graphs, *Proceedings of the
#'  Ninth Workshop on Algorithm Engineering and Experiments and the Fourth
#'  Workshop on Analytic Algorithms and Combinatorics.* 2007.
#'  \doi{10.1137/1.9781611972870.13}
#'
#'  LP Cordella,  P Foggia, C Sansone, and M Vento: An improved algorithm
#'  for matching large graphs, *Proc. of the 3rd IAPR TC-15 Workshop
#'  on Graph-based Representations in Pattern Recognition*, 149--159, 2001.
#'
#'  LP Cordella, P Foggia, C Sansone, and M Vento: A (sub)graph isomorphism
#'  algorithm for matching large graphs, *IEEE Transactions on Pattern Analysis
#'  and Machine Intelligence* 26(10):1367--1372, 2004.
#'  \doi{10.1109/TPAMI.2004.75}
#'
#' @export
#' @family graph isomorphism
#' @examples
#' # create some non-isomorphic graphs
#' g1 <- graph_from_isomorphism_class(3, 10, directed = TRUE)
#' g2 <- graph_from_isomorphism_class(3, 11, directed = TRUE)
#' isomorphic(g1, g2)
#'
#' # create two isomorphic graphs, by permuting the vertices of the first
#' g1 <- sample_pa(30, m = 2, directed = FALSE)
#' g2 <- permute(g1, sample(vcount(g1)))
#' # should be TRUE
#' isomorphic(g1, g2)
#' isomorphic(g1, g2, algorithm = "bliss")
#' isomorphic(g1, g2, algorithm = "vf2")
#'
#' # colored graph isomorphism
#' g1 <- make_ring(10)
#' g2 <- make_ring(10)
#' isomorphic(g1, g2)
#'
#' V(g1)$color <- rep(1:2, length = vcount(g1))
#' V(g2)$color <- rep(2:1, length = vcount(g2))
#' # consider colors by default
#' count_isomorphisms(g1, g2)
#' # ignore colors
#' count_isomorphisms(g1, g2,
#'   vertex.color1 = NULL,
#'   vertex.color2 = NULL
#' )
isomorphic <- function(
  graph1,
  graph2,
  algorithm = c(
    "auto",
    "direct",
    "vf2",
    "bliss"
  ),
  ...,
  method = deprecated()
) {
  if (lifecycle::is_present(method)) {
    if (!missing(algorithm)) {
      cli::cli_abort(c(
        "Argument {.arg algorithm} of {.fn isomorphic} was supplied more than once.",
        i = "It was also supplied via its legacy name {.arg method}."
      ))
    }
    lifecycle::deprecate_soft(
      "3.0.0",
      "isomorphic(method = )",
      "isomorphic(algorithm = )"
    )
    algorithm <- method
  }

  ensure_igraph(graph1)
  ensure_igraph(graph2)
  algorithm <- igraph_match_arg(algorithm)

  if (algorithm == "auto") {
    isomorphic_impl(
      graph1 = graph1,
      graph2 = graph2
    )
  } else if (algorithm == "direct") {
    isomorphic_impl(
      graph1 = graph1,
      graph2 = graph2
    )
  } else if (algorithm == "vf2") {
    graph.isomorphic.vf2(graph1, graph2, ...)$iso
  } else if (algorithm == "bliss") {
    graph.isomorphic.bliss(graph1, graph2, ...)$iso
  }
}

#' @rdname isomorphism_mapping
#' @inheritParams rlang::args_dots_empty
#' @export
graph.isomorphic.bliss <- function(
  graph1,
  graph2,
  ...,
  colors1 = NULL,
  colors2 = NULL,
  sh = c("fm", "f", "fs", "fl", "flm", "fsm")
) {
  # BEGIN GENERATED ARG_HANDLE: graph.isomorphic.bliss, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    .arg_ambiguous <- base::intersect(base::names(base::substitute(...())), base::c("c", "co", "col", "colo", "color", "colors"))
    if (base::length(.arg_ambiguous) > 0L) cli::cli_abort("Argument {.arg {(.arg_ambiguous[[1L]])}} matches multiple arguments of {.fn graph.isomorphic.bliss}.")
    # Pre-3.0.0 signature: graph.isomorphic.bliss(graph1, graph2, colors1, colors2, sh)
    .old_signature <- function(colors1, colors2, sh, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn graph.isomorphic.bliss}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn graph.isomorphic.bliss}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(colors1)) base::c(colors1 = "colors1"),
        if (!base::missing(colors2)) base::c(colors2 = "colors2"),
        if (!base::missing(sh)) base::c(sh = "sh")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(colors1)) "colors1",
      if (!base::missing(colors2)) "colors2",
      if (!base::missing(sh)) "sh"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("colors1", "colors2", "sh")[base::pmatch(.arg_tags, base::c("colors1", "colors2", "sh"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `graph.isomorphic.bliss()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  graph.isomorphic.bliss(", base::paste(base::c("graph1", "graph2", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    graph.isomorphic.bliss(", base::paste(base::c("graph1", "graph2", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  colors <- iso_color_codes(list(
    iso_colors(
      graph1,
      if (missing(colors1)) missing_arg() else colors1,
      vertex_attr_names,
      vertex_attr
    ),
    iso_colors(
      graph2,
      if (missing(colors2)) missing_arg() else colors2,
      vertex_attr_names,
      vertex_attr
    )
  ))
  isomorphic_bliss_impl(
    graph1 = graph1,
    graph2 = graph2,
    colors1 = colors[[1]],
    colors2 = colors[[2]],
    sh = sh
  )
}

#' Isomorphism tests that also return a mapping
#'
#' @description
#' These functions decide whether two graphs are isomorphic,
#' or whether one graph is isomorphic to a subgraph of another,
#' like [isomorphic()] and [subgraph_isomorphic()] do.
#' Unlike those, they return a list that also contains a mapping
#' between the vertices of the two graphs, if one exists.
#'
#' * `graph.isomorphic.vf2()` decides isomorphism with the VF2 algorithm.
#'   It supports vertex and edge colors.
#' * `graph.isomorphic.bliss()` decides isomorphism with the BLISS algorithm.
#'   It supports vertex colors.
#' * `graph.subisomorphic.vf2()` decides whether `graph2` is isomorphic
#'   to a subgraph of `graph1`, with the VF2 algorithm.
#'   It supports vertex and edge colors.
#' * `graph.subisomorphic.lad()` decides whether `pattern` is isomorphic
#'   to a subgraph of `target`, with the LAD algorithm.
#'   It can restrict the vertices each `pattern` vertex may be matched to,
#'   search for induced subgraphs, and return all mappings instead of one.
#'
#' Note the order of the graphs: `graph.subisomorphic.vf2()` takes the
#' larger graph first, `graph.subisomorphic.lad()` the smaller one.
#'
#' The VF2 functions support only simple graphs.
#' Graphs with self-loops are rejected with an error.
#' For performance reasons, multi-edges are not checked for.
#' It is your responsibility to ensure that neither graph has multi-edges, otherwise the results may be incorrect.
#' Use [any_multiple()] to test for them.
#'
#' To use VF2 on graphs with multi-edges or self-loops, convert both graphs with [simplify_and_colorize()] first.
#' This stores the edge and self-loop multiplicities in the `color` edge and vertex attributes, which VF2 uses by default.
#' All existing attributes, including colors, are discarded.
#' In subgraph searches, multiplicities must then match exactly: for example, a single edge in `graph2` does not match a double edge in `graph1`.
#'
#' To count or list all mappings, use [count_isomorphisms()],
#' [isomorphisms()], [count_subgraph_isomorphisms()] and
#' [subgraph_isomorphisms()].
#'
#' @param graph1,graph2 The two graphs.
#'   For `graph.subisomorphic.vf2()`, `graph1` is the larger graph and `graph2`
#'   the smaller one, which is searched for in `graph1`.
#' @param vertex.color1,vertex.color2 Optional vectors giving the
#'   vertex colors of `graph1` and `graph2`, for colored graph isomorphism.
#'   Colors can be numbers, strings or factors; only equal colors match,
#'   and factors are compared by their labels.
#'   If the argument is omitted, the \dQuote{color} vertex attribute
#'   of the graph is used, if there is one.
#'   Supply `NULL` explicitly for both to ignore vertex colors.
#' @param edge.color1,edge.color2 Optional vectors giving the edge
#'   colors of `graph1` and `graph2`, for edge-colored graph isomorphism.
#'   Colors can be numbers, strings or factors; only equal colors match,
#'   and factors are compared by their labels.
#'   If the argument is omitted, the \dQuote{color} edge attribute
#'   of the graph is used, if there is one.
#'   Supply `NULL` explicitly for both to ignore edge colors.
#' @param colors1,colors2 Optional vectors giving the vertex colors
#'   of `graph1` and `graph2`.
#'   They are used in the same way as `vertex.color1` and `vertex.color2`.
#' @param sh Character constant, the heuristic to use in the BLISS algorithm,
#'   for both graphs.
#'   See the `sh` argument of [canonical_permutation()] for the possible values.
#' @param pattern The smaller graph, which is searched for in `target`.
#' @param target The larger graph.
#' @param domains Matching restrictions, or `NULL` for none.
#'   A list of `target` vertex sets, given as numeric vertex IDs or vertex names.
#'   It has one element for each vertex of `pattern`,
#'   which gives the `target` vertices it may be matched to.
#' @param induced Logical scalar, whether to search for an induced subgraph.
#' @param map Logical scalar, whether to return one mapping in `map`.
#' @param all.maps Logical scalar, whether to return all mappings in `maps`.
#' @param time.limit CPU time limit for the LAD search, in seconds.
#'   `Inf` (the default) means no limit.
#'
#' @return A named list.
#'   For `graph.isomorphic.vf2()`, `graph.isomorphic.bliss()` and
#'   `graph.subisomorphic.vf2()`, it has the following elements:
#'   \describe{
#'     \item{iso}{Logical scalar, the result of the test.}
#'     \item{map12}{Numeric vector with one element for each vertex of
#'       `graph1`, giving the ID of the `graph2` vertex it is mapped to.
#'       For `graph.subisomorphic.vf2()`, vertices of `graph1` that are not
#'       part of the subgraph are mapped to zero.
#'       An empty vector if `iso` is `FALSE`.}
#'     \item{map21}{Numeric vector with one element for each vertex of
#'       `graph2`, giving the ID of the `graph1` vertex it is mapped to.
#'       An empty vector if `iso` is `FALSE`.}
#'   }
#'   `graph.isomorphic.bliss()` also returns `info1` and `info2`,
#'   statistics about the BLISS computation for the two graphs,
#'   as described for [canonical_permutation()].
#'
#'   For `graph.subisomorphic.lad()`, it has the following elements:
#'   \describe{
#'     \item{iso}{Logical scalar, the result of the test.}
#'     \item{map}{If `map` is `TRUE`, a numeric vector with one element
#'       for each vertex of `pattern`, giving the ID of the `target` vertex it
#'       is mapped to.
#'       It is named by the names of the `target` vertices if `target` has vertex
#'       names and the `add.vertex.names` option is `TRUE`,
#'       see [igraph_options()].
#'       An empty vector if `iso` is `FALSE`, and `NULL` if `map` is `FALSE`.}
#'     \item{maps}{If `all.maps` is `TRUE`, a list of all mappings,
#'       each a vertex sequence of `target`, in the order of the
#'       `pattern` vertices.
#'       `NULL` if `all.maps` is `FALSE`.}
#'   }
#'
#' @references
#'  LP Cordella,  P Foggia, C Sansone, and M Vento: An improved algorithm
#'  for matching large graphs, *Proc. of the 3rd IAPR TC-15 Workshop
#'  on Graph-based Representations in Pattern Recognition*, 149--159, 2001.
#'
#'  LP Cordella, P Foggia, C Sansone, and M Vento: A (sub)graph isomorphism
#'  algorithm for matching large graphs, *IEEE Transactions on Pattern Analysis
#'  and Machine Intelligence* 26(10):1367--1372, 2004.
#'  \doi{10.1109/TPAMI.2004.75}
#'
#'  Tommi Junttila and Petteri Kaski: Engineering an Efficient Canonical
#'  Labeling Tool for Large and Sparse Graphs, *Proceedings of the
#'  Ninth Workshop on Algorithm Engineering and Experiments and the Fourth
#'  Workshop on Analytic Algorithms and Combinatorics.* 2007.
#'  \doi{10.1137/1.9781611972870.13}
#'
#'  C. Solnon: AllDifferent-based Filtering for Subgraph Isomorphism,
#'  *Artificial Intelligence* 174(12-13):850--864, 2010.
#'  \doi{10.1016/j.artint.2010.05.002}
#'
#' @name isomorphism_mapping
#' @rdname isomorphism_mapping
#' @family graph isomorphism
#' @examples
#' # Isomorphism, with a mapping
#' g1 <- make_ring(5)
#' g2 <- permute(g1, c(3, 1, 5, 2, 4))
#' res <- graph.isomorphic.vf2(g1, g2)
#' res
#' # map12 maps g1 to g2: permuting g1 by it gives the same edges as g2
#' g1_mapped <- permute(g1, res$map12)
#' all(as_adjacency_matrix(g1_mapped, sparse = FALSE) ==
#'   as_adjacency_matrix(g2, sparse = FALSE))
#'
#' graph.isomorphic.bliss(g1, g2)[c("iso", "map12", "map21")]
#'
#' # Subgraph isomorphism: find a 4-cycle in a 3 x 3 grid
#' pattern <- make_ring(4)
#' target <- make_lattice(c(3, 3))
#' graph.subisomorphic.vf2(target, pattern)
#' res <- graph.subisomorphic.lad(pattern, target)
#' res$map
#'
#' # All mappings, restricted to those that map pattern vertex 1 to vertex 5
#' domains <- c(list(5), rep(list(V(target)), 3))
#' graph.subisomorphic.lad(pattern, target, domains = domains, all.maps = TRUE)$maps
#' @inheritParams rlang::args_dots_empty
#' @export
graph.isomorphic.vf2 <- function(
  graph1,
  graph2,
  ...,
  vertex.color1 = NULL,
  vertex.color2 = NULL,
  edge.color1 = NULL,
  edge.color2 = NULL
) {
  # BEGIN GENERATED ARG_HANDLE: graph.isomorphic.vf2, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    .arg_ambiguous <- base::intersect(base::names(base::substitute(...())), base::c("v", "ve", "ver", "vert", "verte", "vertex", "vertex.", "vertex.c", "vertex.co", "vertex.col", "vertex.colo", "vertex.color", "e", "ed", "edg", "edge", "edge.", "edge.c", "edge.co", "edge.col", "edge.colo", "edge.color"))
    if (base::length(.arg_ambiguous) > 0L) cli::cli_abort("Argument {.arg {(.arg_ambiguous[[1L]])}} matches multiple arguments of {.fn graph.isomorphic.vf2}.")
    # Pre-3.0.0 signature: graph.isomorphic.vf2(graph1, graph2, vertex.color1, vertex.color2, edge.color1, edge.color2)
    .old_signature <- function(vertex.color1, vertex.color2, edge.color1, edge.color2, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn graph.isomorphic.vf2}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn graph.isomorphic.vf2}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(vertex.color1)) base::c(vertex.color1 = "vertex.color1"),
        if (!base::missing(vertex.color2)) base::c(vertex.color2 = "vertex.color2"),
        if (!base::missing(edge.color1)) base::c(edge.color1 = "edge.color1"),
        if (!base::missing(edge.color2)) base::c(edge.color2 = "edge.color2")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(vertex.color1)) "vertex.color1",
      if (!base::missing(vertex.color2)) "vertex.color2",
      if (!base::missing(edge.color1)) "edge.color1",
      if (!base::missing(edge.color2)) "edge.color2"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("vertex.color1", "vertex.color2", "edge.color1", "edge.color2")[base::pmatch(.arg_tags, base::c("vertex.color1", "vertex.color2", "edge.color1", "edge.color2"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `graph.isomorphic.vf2()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  graph.isomorphic.vf2(", base::paste(base::c("graph1", "graph2", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    graph.isomorphic.vf2(", base::paste(base::c("graph1", "graph2", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  colors <- vf2_color_codes(
    graph1,
    graph2,
    if (missing(vertex.color1)) missing_arg() else vertex.color1,
    if (missing(vertex.color2)) missing_arg() else vertex.color2,
    if (missing(edge.color1)) missing_arg() else edge.color1,
    if (missing(edge.color2)) missing_arg() else edge.color2
  )
  isomorphic_vf2_impl(
    graph1 = graph1,
    graph2 = graph2,
    vertex_color1 = colors$vertex_color1,
    vertex_color2 = colors$vertex_color2,
    edge_color1 = colors$edge_color1,
    edge_color2 = colors$edge_color2
  )
}
#' @rdname isomorphism_mapping
#' @inheritParams rlang::args_dots_empty
#' @export
graph.subisomorphic.vf2 <- function(
  graph1,
  graph2,
  ...,
  vertex.color1 = NULL,
  vertex.color2 = NULL,
  edge.color1 = NULL,
  edge.color2 = NULL
) {
  # BEGIN GENERATED ARG_HANDLE: graph.subisomorphic.vf2, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    .arg_ambiguous <- base::intersect(base::names(base::substitute(...())), base::c("v", "ve", "ver", "vert", "verte", "vertex", "vertex.", "vertex.c", "vertex.co", "vertex.col", "vertex.colo", "vertex.color", "e", "ed", "edg", "edge", "edge.", "edge.c", "edge.co", "edge.col", "edge.colo", "edge.color"))
    if (base::length(.arg_ambiguous) > 0L) cli::cli_abort("Argument {.arg {(.arg_ambiguous[[1L]])}} matches multiple arguments of {.fn graph.subisomorphic.vf2}.")
    # Pre-3.0.0 signature: graph.subisomorphic.vf2(graph1, graph2, vertex.color1, vertex.color2, edge.color1, edge.color2)
    .old_signature <- function(vertex.color1, vertex.color2, edge.color1, edge.color2, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn graph.subisomorphic.vf2}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn graph.subisomorphic.vf2}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(vertex.color1)) base::c(vertex.color1 = "vertex.color1"),
        if (!base::missing(vertex.color2)) base::c(vertex.color2 = "vertex.color2"),
        if (!base::missing(edge.color1)) base::c(edge.color1 = "edge.color1"),
        if (!base::missing(edge.color2)) base::c(edge.color2 = "edge.color2")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(vertex.color1)) "vertex.color1",
      if (!base::missing(vertex.color2)) "vertex.color2",
      if (!base::missing(edge.color1)) "edge.color1",
      if (!base::missing(edge.color2)) "edge.color2"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("vertex.color1", "vertex.color2", "edge.color1", "edge.color2")[base::pmatch(.arg_tags, base::c("vertex.color1", "vertex.color2", "edge.color1", "edge.color2"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `graph.subisomorphic.vf2()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  graph.subisomorphic.vf2(", base::paste(base::c("graph1", "graph2", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    graph.subisomorphic.vf2(", base::paste(base::c("graph1", "graph2", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  colors <- vf2_color_codes(
    graph1,
    graph2,
    if (missing(vertex.color1)) missing_arg() else vertex.color1,
    if (missing(vertex.color2)) missing_arg() else vertex.color2,
    if (missing(edge.color1)) missing_arg() else edge.color1,
    if (missing(edge.color2)) missing_arg() else edge.color2
  )
  subisomorphic_vf2_impl(
    graph1 = graph1,
    graph2 = graph2,
    vertex_color1 = colors$vertex_color1,
    vertex_color2 = colors$vertex_color2,
    edge_color1 = colors$edge_color1,
    edge_color2 = colors$edge_color2
  )
}

#' @export
#' @rdname isomorphic
is_isomorphic_to <- isomorphic


#' Decide if a graph is subgraph isomorphic to another one
#'
#' @section \sQuote{auto} method:
#' This method currently selects \sQuote{lad}, always, as it seems
#' to be superior on most graphs.
#'
#' @section \sQuote{lad} method:
#' This is the LAD algorithm by Solnon, see the reference below. It has
#' the following extra arguments:
#' \describe{
#'     \item{domains}{
#'       Matching restrictions.
#'       It must be a list of `target` vertex sets, given as numeric vertex IDs or symbolic vertex names.
#'       The length of the list must be `vcount(pattern)` and for each vertex in `pattern`
#'       it gives the allowed matching vertices in `target`.
#'       Defaults to `NULL`.
#'     }
#'     \item{induced}{
#'       Logical scalar, whether to search for an induced subgraph.
#'       It is `FALSE` by default.
#'     }
#'     \item{time.limit}{
#'       The processor time limit for the computation, in seconds.
#'       It defaults to `Inf`, which means no limit.
#'     }
#'   }
#'
#' @section \sQuote{vf2} method:
#' This method uses the VF2 algorithm by Cordella, Foggia et al., see
#' references below.
#'
#' Both graphs must be simple.
#' Graphs with self-loops are rejected with an error.
#' For performance reasons, multi-edges are not checked for.
#' It is your responsibility to ensure that neither graph has multi-edges, otherwise the results may be incorrect.
#' Use [any_multiple()] to test for them.
#'
#' To use VF2 on graphs with multi-edges or self-loops, convert both graphs with [simplify_and_colorize()] first.
#' This stores the edge and self-loop multiplicities in the `color` edge and vertex attributes, which VF2 uses by default.
#' All existing attributes, including colors, are discarded.
#' In subgraph searches, multiplicities must then match exactly: for example, a single edge in `pattern` does not match a double edge in `target`.
#'
#' VF2 supports vertex and edge colors, and has the following extra arguments:
#' \describe{
#'     \item{vertex.color1, vertex.color2}{
#'       Optional vectors giving the colors of the vertices for colored graph isomorphism.
#'       Colors can be numbers, strings or factors; only equal colors match,
#'       and factors are compared by their labels.
#'       If they are not given, but the graph has a \dQuote{color} vertex attribute, then it will be used.
#'       If you want to ignore these attributes, then supply `NULL` for both of these arguments.
#'       See also examples below.
#'     }
#'     \item{edge.color1, edge.color2}{
#'       Optional vectors giving the colors of the edges for edge-colored (sub)graph isomorphism.
#'       Colors can be numbers, strings or factors; only equal colors match,
#'       and factors are compared by their labels.
#'       If they are not given, but the graph has a \dQuote{color} edge attribute, then it will be used.
#'       If you want to ignore these attributes, then supply `NULL` for both of these arguments.
#'     }
#'   }
#' `vertex.color1` and `edge.color1` belong to `target`,
#' and `vertex.color2` and `edge.color2` to `pattern`.
#'
#' @param pattern The smaller graph, it might be directed or
#'   undirected. Undirected graphs are treated as directed graphs with
#'   mutual edges.
#' @param target The bigger graph, it might be directed or
#'   undirected. Undirected graphs are treated as directed graphs with
#'   mutual edges.
#' @param algorithm The method to use. Possible values: \sQuote{auto},
#'   \sQuote{lad}, \sQuote{vf2}. See their details below.
#' @param method `r lifecycle::badge("deprecated")` Use `algorithm` instead.
#' @param ... Additional arguments, passed to the various methods.
#' @return Logical scalar, `TRUE` if the `pattern` is
#'   isomorphic to a (possibly induced) subgraph of `target`.
#'   [graph.subisomorphic.lad()] and [graph.subisomorphic.vf2()] also return
#'   one mapping between the vertices of `pattern` and `target`,
#'   and [subgraph_isomorphisms()] returns all of them.
#'
#' @references
#'  LP Cordella,  P Foggia, C Sansone, and M Vento: An improved algorithm
#'  for matching large graphs, *Proc. of the 3rd IAPR TC-15 Workshop
#'  on Graph-based Representations in Pattern Recognition*, 149--159, 2001.
#'
#'  LP Cordella, P Foggia, C Sansone, and M Vento: A (sub)graph isomorphism
#'  algorithm for matching large graphs, *IEEE Transactions on Pattern Analysis
#'  and Machine Intelligence* 26(10):1367--1372, 2004.
#'  \doi{10.1109/TPAMI.2004.75}
#'
#'  C. Solnon: AllDifferent-based Filtering for Subgraph Isomorphism,
#'  *Artificial Intelligence* 174(12-13):850--864, 2010.
#'  \doi{10.1016/j.artint.2010.05.002}
#'
#' @export
#' @family graph isomorphism
#' @examples
#' # A LAD example
#' pattern <- make_graph(
#'   ~ 1:2:3:4:5,
#'   1 - 2:5, 2 - 1:5:3, 3 - 2:4, 4 - 3:5, 5 - 4:2:1
#' )
#' target <- make_graph(
#'   ~ 1:2:3:4:5:6:7:8:9,
#'   1 - 2:5:7, 2 - 1:5:3, 3 - 2:4, 4 - 3:5:6:8:9,
#'   5 - 1:2:4:6:7, 6 - 7:5:4:9, 7 - 1:5:6,
#'   8 - 4:9, 9 - 6:4:8
#' )
#' domains <- list(
#'   `1` = c(1, 3, 9), `2` = c(5, 6, 7, 8), `3` = c(2, 4, 6, 7, 8, 9),
#'   `4` = c(1, 3, 9), `5` = c(2, 4, 8, 9)
#' )
#' subgraph_isomorphisms(pattern, target)
#' subgraph_isomorphisms(pattern, target, induced = TRUE)
#' subgraph_isomorphisms(pattern, target, domains = domains)
#'
#' # Directed LAD example
#' pattern <- make_graph(~ 1:2:3, 1 -+ 2:3)
#' dring <- make_ring(10, directed = TRUE)
#' subgraph_isomorphic(pattern, dring)
subgraph_isomorphic <- function(
  pattern,
  target,
  algorithm = c("auto", "lad", "vf2"),
  ...,
  method = deprecated()
) {
  if (lifecycle::is_present(method)) {
    if (!missing(algorithm)) {
      cli::cli_abort(c(
        "Argument {.arg algorithm} of {.fn subgraph_isomorphic} was supplied more than once.",
        i = "It was also supplied via its legacy name {.arg method}."
      ))
    }
    lifecycle::deprecate_soft(
      "3.0.0",
      "subgraph_isomorphic(method = )",
      "subgraph_isomorphic(algorithm = )"
    )
    algorithm <- method
  }

  algorithm <- igraph_match_arg(algorithm)

  if (algorithm == "auto") {
    algorithm <- "lad"
  }

  if (algorithm == "lad") {
    graph.subisomorphic.lad(
      pattern,
      target,
      map = FALSE,
      all.maps = FALSE,
      ...
    )$iso
  } else if (algorithm == "vf2") {
    graph.subisomorphic.vf2(target, pattern, ...)$iso
  }
}


#' @export
#' @rdname subgraph_isomorphic
is_subgraph_isomorphic_to <- subgraph_isomorphic


#' Count the number of isomorphic mappings between two graphs
#'
#' @details
#' Both graphs must be simple.
#' Graphs with self-loops are rejected with an error.
#' For performance reasons, multi-edges are not checked for.
#' It is your responsibility to ensure that neither graph has multi-edges, otherwise the results may be incorrect.
#' Use [any_multiple()] to test for them.
#'
#' To use VF2 on graphs with multi-edges or self-loops, convert both graphs with [simplify_and_colorize()] first.
#' This stores the edge and self-loop multiplicities in the `color` edge and vertex attributes, which VF2 uses by default.
#' All existing attributes, including colors, are discarded.
#'
#' @param graph1 The first graph. Must be simple.
#' @param graph2 The second graph. Must be simple.
#' @param algorithm Currently only \sQuote{vf2} is supported, see
#'   [isomorphic()] for details about it and extra arguments.
#' @param method `r lifecycle::badge("deprecated")` Use `algorithm` instead.
#' @param ... Passed to the individual methods.
#' @return Number of isomorphic mappings between the two graphs.
#'
#' @aliases graph.count.isomorphisms.vf2
#'
#' @references
#'  LP Cordella,  P Foggia, C Sansone, and M Vento: An improved algorithm
#'  for matching large graphs, *Proc. of the 3rd IAPR TC-15 Workshop
#'  on Graph-based Representations in Pattern Recognition*, 149--159, 2001.
#'
#'  LP Cordella, P Foggia, C Sansone, and M Vento: A (sub)graph isomorphism
#'  algorithm for matching large graphs, *IEEE Transactions on Pattern Analysis
#'  and Machine Intelligence* 26(10):1367--1372, 2004.
#'  \doi{10.1109/TPAMI.2004.75}
#'
#' @export
#' @family graph isomorphism
#' @examples
#' # colored graph isomorphism
#' g1 <- make_ring(10)
#' g2 <- make_ring(10)
#' isomorphic(g1, g2)
#'
#' V(g1)$color <- rep(1:2, length = vcount(g1))
#' V(g2)$color <- rep(2:1, length = vcount(g2))
#' # consider colors by default
#' count_isomorphisms(g1, g2)
#' # ignore colors
#' count_isomorphisms(g1, g2,
#'   vertex.color1 = NULL,
#'   vertex.color2 = NULL
#' )
count_isomorphisms <- function(
  graph1,
  graph2,
  algorithm = "vf2",
  ...,
  method = deprecated()
) {
  if (lifecycle::is_present(method)) {
    if (!missing(algorithm)) {
      cli::cli_abort(c(
        "Argument {.arg algorithm} of {.fn count_isomorphisms} was supplied more than once.",
        i = "It was also supplied via its legacy name {.arg method}."
      ))
    }
    lifecycle::deprecate_soft(
      "3.0.0",
      "count_isomorphisms(method = )",
      "count_isomorphisms(algorithm = )"
    )
    algorithm <- method
  }

  algorithm <- igraph_match_arg(algorithm)

  if (algorithm == "vf2") {
    graph.count.isomorphisms.vf2(graph1, graph2, ...)
  }
}

#' @inheritParams rlang::args_dots_empty
#' @export
graph.count.isomorphisms.vf2 <- function(
  graph1,
  graph2,
  ...,
  vertex.color1 = NULL,
  vertex.color2 = NULL,
  edge.color1 = NULL,
  edge.color2 = NULL
) {
  # BEGIN GENERATED ARG_HANDLE: graph.count.isomorphisms.vf2, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    .arg_ambiguous <- base::intersect(base::names(base::substitute(...())), base::c("v", "ve", "ver", "vert", "verte", "vertex", "vertex.", "vertex.c", "vertex.co", "vertex.col", "vertex.colo", "vertex.color", "e", "ed", "edg", "edge", "edge.", "edge.c", "edge.co", "edge.col", "edge.colo", "edge.color"))
    if (base::length(.arg_ambiguous) > 0L) cli::cli_abort("Argument {.arg {(.arg_ambiguous[[1L]])}} matches multiple arguments of {.fn graph.count.isomorphisms.vf2}.")
    # Pre-3.0.0 signature: graph.count.isomorphisms.vf2(graph1, graph2, vertex.color1, vertex.color2, edge.color1, edge.color2)
    .old_signature <- function(vertex.color1, vertex.color2, edge.color1, edge.color2, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn graph.count.isomorphisms.vf2}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn graph.count.isomorphisms.vf2}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(vertex.color1)) base::c(vertex.color1 = "vertex.color1"),
        if (!base::missing(vertex.color2)) base::c(vertex.color2 = "vertex.color2"),
        if (!base::missing(edge.color1)) base::c(edge.color1 = "edge.color1"),
        if (!base::missing(edge.color2)) base::c(edge.color2 = "edge.color2")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(vertex.color1)) "vertex.color1",
      if (!base::missing(vertex.color2)) "vertex.color2",
      if (!base::missing(edge.color1)) "edge.color1",
      if (!base::missing(edge.color2)) "edge.color2"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("vertex.color1", "vertex.color2", "edge.color1", "edge.color2")[base::pmatch(.arg_tags, base::c("vertex.color1", "vertex.color2", "edge.color1", "edge.color2"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `graph.count.isomorphisms.vf2()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  graph.count.isomorphisms.vf2(", base::paste(base::c("graph1", "graph2", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    graph.count.isomorphisms.vf2(", base::paste(base::c("graph1", "graph2", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  colors <- vf2_color_codes(
    graph1,
    graph2,
    if (missing(vertex.color1)) missing_arg() else vertex.color1,
    if (missing(vertex.color2)) missing_arg() else vertex.color2,
    if (missing(edge.color1)) missing_arg() else edge.color1,
    if (missing(edge.color2)) missing_arg() else edge.color2
  )
  count_isomorphisms_vf2_impl(
    graph1 = graph1,
    graph2 = graph2,
    vertex_color1 = colors$vertex_color1,
    vertex_color2 = colors$vertex_color2,
    edge_color1 = colors$edge_color1,
    edge_color2 = colors$edge_color2
  )
}

#' Count the isomorphic mappings between a graph and the subgraphs of
#' another graph
#'
#' @section \sQuote{lad} method:
#' This is the LAD algorithm by Solnon, see the reference below. It has
#' the following extra arguments:
#' \describe{
#'     \item{domains}{
#'       Matching restrictions.
#'       It must be a list of `target` vertex sets, given as numeric vertex IDs or symbolic vertex names.
#'       The length of the list must be `vcount(pattern)` and for each vertex in `pattern`
#'       it gives the allowed matching vertices in `target`.
#'       Defaults to `NULL`.
#'     }
#'     \item{induced}{
#'       Logical scalar, whether to search for an induced subgraph. It is `FALSE` by default.
#'     }
#'     \item{time.limit}{
#'       The processor time limit for the computation, in seconds. It defaults to `Inf`, which means no limit.
#'     }
#'   }
#'
#' @section \sQuote{vf2} method:
#' This method uses the VF2 algorithm by Cordella, Foggia et al., see
#' references below.
#'
#' Both graphs must be simple.
#' Graphs with self-loops are rejected with an error.
#' For performance reasons, multi-edges are not checked for.
#' It is your responsibility to ensure that neither graph has multi-edges, otherwise the results may be incorrect.
#' Use [any_multiple()] to test for them.
#'
#' To use VF2 on graphs with multi-edges or self-loops, convert both graphs with [simplify_and_colorize()] first.
#' This stores the edge and self-loop multiplicities in the `color` edge and vertex attributes, which VF2 uses by default.
#' All existing attributes, including colors, are discarded.
#' In subgraph searches, multiplicities must then match exactly: for example, a single edge in `pattern` does not match a double edge in `target`.
#'
#' VF2 supports vertex and edge colors, and has the following extra arguments:
#' \describe{
#'     \item{vertex.color1, vertex.color2}{
#'       Optional vectors giving the colors of the vertices for colored graph isomorphism.
#'       Colors can be numbers, strings or factors; only equal colors match,
#'       and factors are compared by their labels.
#'       If they are not given, but the graph has a \dQuote{color} vertex attribute, then it will be used.
#'       If you want to ignore these attributes, then supply `NULL` for both of these arguments.
#'       See also examples below.
#'     }
#'     \item{edge.color1, edge.color2}{
#'       Optional vectors giving the colors of the edges for edge-colored (sub)graph isomorphism.
#'       Colors can be numbers, strings or factors; only equal colors match,
#'       and factors are compared by their labels.
#'       If they are not given, but the graph has a \dQuote{color} edge attribute, then it will be used.
#'       If you want to ignore these attributes, then supply `NULL` for both of these arguments.
#'     }
#'   }
#' `vertex.color1` and `edge.color1` belong to `target`,
#' and `vertex.color2` and `edge.color2` to `pattern`.
#'
#' @param pattern The smaller graph, it might be directed or
#'   undirected. Undirected graphs are treated as directed graphs with
#'   mutual edges.
#' @param target The bigger graph, it might be directed or
#'   undirected. Undirected graphs are treated as directed graphs with
#'   mutual edges.
#' @param algorithm The method to use. Possible values:
#'   \sQuote{lad}, \sQuote{vf2}. See their details below.
#' @param method `r lifecycle::badge("deprecated")` Use `algorithm` instead.
#' @param ... Additional arguments, passed to the various methods.
#' @return Logical scalar, `TRUE` if the `pattern` is
#'   isomorphic to a (possibly induced) subgraph of `target`.
#'
#' @aliases graph.count.subisomorphisms.vf2
#'
#' @references
#'  LP Cordella,  P Foggia, C Sansone, and M Vento: An improved algorithm
#'  for matching large graphs, *Proc. of the 3rd IAPR TC-15 Workshop
#'  on Graph-based Representations in Pattern Recognition*, 149--159, 2001.
#'
#'  LP Cordella, P Foggia, C Sansone, and M Vento: A (sub)graph isomorphism
#'  algorithm for matching large graphs, *IEEE Transactions on Pattern Analysis
#'  and Machine Intelligence* 26(10):1367--1372, 2004.
#'  \doi{10.1109/TPAMI.2004.75}
#'
#'  C. Solnon: AllDifferent-based Filtering for Subgraph Isomorphism,
#'  *Artificial Intelligence* 174(12-13):850--864, 2010.
#'  \doi{10.1016/j.artint.2010.05.002}
#'
#' @export
#' @family graph isomorphism
count_subgraph_isomorphisms <- function(
  pattern,
  target,
  algorithm = c("lad", "vf2"),
  ...,
  method = deprecated()
) {
  if (lifecycle::is_present(method)) {
    if (!missing(algorithm)) {
      cli::cli_abort(c(
        "Argument {.arg algorithm} of {.fn count_subgraph_isomorphisms} was supplied more than once.",
        i = "It was also supplied via its legacy name {.arg method}."
      ))
    }
    lifecycle::deprecate_soft(
      "3.0.0",
      "count_subgraph_isomorphisms(method = )",
      "count_subgraph_isomorphisms(algorithm = )"
    )
    algorithm <- method
  }

  algorithm <- igraph_match_arg(algorithm)

  if (algorithm == "lad") {
    length(graph.subisomorphic.lad(pattern, target, all.maps = TRUE, ...)$maps)
  } else if (algorithm == "vf2") {
    graph.count.subisomorphisms.vf2(target, pattern, ...)
  }
}

#' @inheritParams rlang::args_dots_empty
#' @export
graph.count.subisomorphisms.vf2 <- function(
  graph1,
  graph2,
  ...,
  vertex.color1 = NULL,
  vertex.color2 = NULL,
  edge.color1 = NULL,
  edge.color2 = NULL
) {
  # BEGIN GENERATED ARG_HANDLE: graph.count.subisomorphisms.vf2, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    .arg_ambiguous <- base::intersect(base::names(base::substitute(...())), base::c("v", "ve", "ver", "vert", "verte", "vertex", "vertex.", "vertex.c", "vertex.co", "vertex.col", "vertex.colo", "vertex.color", "e", "ed", "edg", "edge", "edge.", "edge.c", "edge.co", "edge.col", "edge.colo", "edge.color"))
    if (base::length(.arg_ambiguous) > 0L) cli::cli_abort("Argument {.arg {(.arg_ambiguous[[1L]])}} matches multiple arguments of {.fn graph.count.subisomorphisms.vf2}.")
    # Pre-3.0.0 signature: graph.count.subisomorphisms.vf2(graph1, graph2, vertex.color1, vertex.color2, edge.color1, edge.color2)
    .old_signature <- function(vertex.color1, vertex.color2, edge.color1, edge.color2, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn graph.count.subisomorphisms.vf2}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn graph.count.subisomorphisms.vf2}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(vertex.color1)) base::c(vertex.color1 = "vertex.color1"),
        if (!base::missing(vertex.color2)) base::c(vertex.color2 = "vertex.color2"),
        if (!base::missing(edge.color1)) base::c(edge.color1 = "edge.color1"),
        if (!base::missing(edge.color2)) base::c(edge.color2 = "edge.color2")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(vertex.color1)) "vertex.color1",
      if (!base::missing(vertex.color2)) "vertex.color2",
      if (!base::missing(edge.color1)) "edge.color1",
      if (!base::missing(edge.color2)) "edge.color2"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("vertex.color1", "vertex.color2", "edge.color1", "edge.color2")[base::pmatch(.arg_tags, base::c("vertex.color1", "vertex.color2", "edge.color1", "edge.color2"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `graph.count.subisomorphisms.vf2()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  graph.count.subisomorphisms.vf2(", base::paste(base::c("graph1", "graph2", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    graph.count.subisomorphisms.vf2(", base::paste(base::c("graph1", "graph2", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  colors <- vf2_color_codes(
    graph1,
    graph2,
    if (missing(vertex.color1)) missing_arg() else vertex.color1,
    if (missing(vertex.color2)) missing_arg() else vertex.color2,
    if (missing(edge.color1)) missing_arg() else edge.color1,
    if (missing(edge.color2)) missing_arg() else edge.color2
  )
  count_subisomorphisms_vf2_impl(
    graph1 = graph1,
    graph2 = graph2,
    vertex_color1 = colors$vertex_color1,
    vertex_color2 = colors$vertex_color2,
    edge_color1 = colors$edge_color1,
    edge_color2 = colors$edge_color2
  )
}

# The callback paths of isomorphisms() and subgraph_isomorphisms() take the
# colors from `...`; reject anything else, as the collector paths do.
check_vf2_color_dots <- function(dots, call = rlang::caller_env()) {
  known <- c("vertex.color1", "vertex.color2", "edge.color1", "edge.color2")
  dot_names <- rlang::names2(dots)
  dot_names[dot_names == ""] <- "<unnamed>"
  bad <- setdiff(dot_names, known)
  if (length(bad) > 0) {
    cli::cli_abort("Unused argument{?s}: {.arg {bad}}.", call = call)
  }
}

# Colors are only compared for equality, but the C core takes integers.
# Character and factor colors, common because plot() uses the same `color`
# attributes, become integer codes shared by all vectors in `colors`, so that
# equal values get equal codes in both graphs. The codes follow the sorted
# values (in the C locale), so results do not depend on the session.
# Numeric and logical colors, and the factor of a single graph, keep their
# codes as before. When the two graphs mix numbers with strings or factors,
# all colors are compared as text, so 1 matches "1". `NULL` entries (no
# colors) stay `NULL`.
iso_color_codes <- function(colors, call = rlang::caller_env()) {
  present <- !vapply(colors, is.null, logical(1))
  values <- colors[present]
  if (any(vapply(values, anyNA, logical(1)))) {
    cli::cli_abort("Colors must not contain missing values.", call = call)
  }
  keeps_codes <- function(x) is.numeric(x) || is.logical(x)
  if (all(vapply(values, keeps_codes, logical(1)))) {
    return(colors)
  }
  if (length(colors) == 1 && is.factor(values[[1]])) {
    return(colors)
  }
  values <- lapply(values, as.character)
  codes <- sort(unique(unlist(values)), method = "radix")
  colors[present] <- lapply(values, match, codes)
  colors
}

# Colors not given fall back to the "color" attribute of the graph, as in
# the _impl() functions; `NULL` ignores colors.
iso_colors <- function(graph, colors, attr_names, attr) {
  if (!rlang::is_missing(colors)) {
    return(colors)
  }
  if ("color" %in% attr_names(graph)) attr(graph, "color") else NULL
}

# Resolves and codes the vertex and edge colors of a VF2 call.
vf2_color_codes <- function(
  graph1,
  graph2,
  vertex.color1,
  vertex.color2,
  edge.color1,
  edge.color2,
  call = rlang::caller_env()
) {
  vertex <- iso_color_codes(
    list(
      iso_colors(graph1, vertex.color1, vertex_attr_names, vertex_attr),
      iso_colors(graph2, vertex.color2, vertex_attr_names, vertex_attr)
    ),
    call = call
  )
  edge <- iso_color_codes(
    list(
      iso_colors(graph1, edge.color1, edge_attr_names, edge_attr),
      iso_colors(graph2, edge.color2, edge_attr_names, edge_attr)
    ),
    call = call
  )
  list(
    vertex_color1 = vertex[[1]],
    vertex_color2 = vertex[[2]],
    edge_color1 = edge[[1]],
    edge_color2 = edge[[2]]
  )
}

#' Calculate all isomorphic mappings between the vertices of two graphs
#'
#' @details
#' Both graphs must be simple.
#' Graphs with self-loops are rejected with an error.
#' For performance reasons, multi-edges are not checked for.
#' It is your responsibility to ensure that neither graph has multi-edges, otherwise the results may be incorrect.
#' Use [any_multiple()] to test for them.
#'
#' To use VF2 on graphs with multi-edges or self-loops, convert both graphs with [simplify_and_colorize()] first.
#' This stores the edge and self-loop multiplicities in the `color` edge and vertex attributes, which VF2 uses by default.
#' All existing attributes, including colors, are discarded.
#'
#' @param graph1 The first graph. Must be simple.
#' @param graph2 The second graph. Must be simple.
#' @param algorithm Currently only \sQuote{vf2} is supported, see
#'   [isomorphic()] for details about it and extra arguments.
#' @param method `r lifecycle::badge("deprecated")` Use `algorithm` instead.
#' @param ... Extra arguments, passed to the various methods.
#' @param callback Optional callback function to call for each isomorphism found.
#'   If provided, the function should accept two arguments: `map12` (integer vector
#'   mapping vertex IDs from graph1 to graph2, 1-based indexing) and `map21`
#'   (integer vector mapping vertex IDs from graph2 to graph1, 1-based indexing).
#'   The function should return `FALSE` to continue the search or `TRUE` to stop it.
#'   If `NULL` (the default), all isomorphisms are collected and returned as a list.
#'   Only supported for `algorithm = "vf2"`.
#'
#'   **Important limitation:** Callback functions must NOT call any igraph
#'   functions (including simple queries like `vcount()` or `ecount()`). Doing
#'   so will cause R to crash due to reentrancy issues. Extract
#'   any needed graph information before calling the function with a callback, or
#'   use collector mode (the default) and process results afterward.
#' @return If `callback` is `NULL`, returns a list of vertex sequences, corresponding
#'   to all mappings from the first graph to the second:
#'   the `i`-th element of each is the vertex of `graph2` that vertex `i` of `graph1` maps to,
#'   the same mapping as `map12` in the callback.
#'   If `callback` is provided, returns `NULL` invisibly.
#'
#' @aliases graph.get.isomorphisms.vf2
#'
#' @references
#'  LP Cordella,  P Foggia, C Sansone, and M Vento: An improved algorithm
#'  for matching large graphs, *Proc. of the 3rd IAPR TC-15 Workshop
#'  on Graph-based Representations in Pattern Recognition*, 149--159, 2001.
#'
#'  LP Cordella, P Foggia, C Sansone, and M Vento: A (sub)graph isomorphism
#'  algorithm for matching large graphs, *IEEE Transactions on Pattern Analysis
#'  and Machine Intelligence* 26(10):1367--1372, 2004.
#'  \doi{10.1109/TPAMI.2004.75}
#'
#' @export
#' @family graph isomorphism
isomorphisms <- function(
  graph1,
  graph2,
  algorithm = "vf2",
  ...,
  callback = NULL,
  method = deprecated()
) {
  if (lifecycle::is_present(method)) {
    if (!missing(algorithm)) {
      cli::cli_abort(c(
        "Argument {.arg algorithm} of {.fn isomorphisms} was supplied more than once.",
        i = "It was also supplied via its legacy name {.arg method}."
      ))
    }
    lifecycle::deprecate_soft(
      "3.0.0",
      "isomorphisms(method = )",
      "isomorphisms(algorithm = )"
    )
    algorithm <- method
  }

  algorithm <- igraph_match_arg(algorithm)

  if (algorithm != "vf2") {
    cli::cli_abort(
      "Only {.arg algorithm} = {.val vf2} is currently supported."
    )
  }

  if (is.null(callback)) {
    graph.get.isomorphisms.vf2(graph1, graph2, ...)
  } else {
    ensure_igraph(graph1)
    ensure_igraph(graph2)

    # Colors not given fall back to the "color" attributes in
    # vf2_color_codes(), and an explicit `NULL` ignores them, as in the
    # collector path.
    dots <- list(...)
    check_vf2_color_dots(dots)
    color_arg <- function(name) {
      if (name %in% names(dots)) dots[[name]] else missing_arg()
    }
    colors <- vf2_color_codes(
      graph1,
      graph2,
      color_arg("vertex.color1"),
      color_arg("vertex.color2"),
      color_arg("edge.color1"),
      color_arg("edge.color2")
    )

    get_isomorphisms_vf2_callback_closure_impl(
      graph1 = graph1,
      graph2 = graph2,
      vertex_color1 = colors$vertex_color1,
      vertex_color2 = colors$vertex_color2,
      edge_color1 = colors$edge_color1,
      edge_color2 = colors$edge_color2,
      callback = callback
    )
    invisible(NULL)
  }
}


#' All isomorphic mappings between a graph and subgraphs of another graph
#'
#' @section \sQuote{lad} method:
#' This is the LAD algorithm by Solnon, see the reference below. It has
#' the following extra arguments:
#' \describe{
#'     \item{domains}{
#'       Matching restrictions.
#'       It must be a list of `target` vertex sets, given as numeric vertex IDs or symbolic vertex names.
#'       The length of the list must be `vcount(pattern)` and for each vertex in `pattern`
#'       it gives the allowed matching vertices in `target`.
#'       Defaults to `NULL`.
#'     }
#'     \item{induced}{
#'       Logical scalar, whether to search for an induced subgraph.
#'       It is `FALSE` by default.
#'     }
#'     \item{time.limit}{
#'       The processor time limit for the computation, in seconds.
#'       It defaults to `Inf`, which means no limit.
#'     }
#'   }
#'
#' @section \sQuote{vf2} method:
#' This method uses the VF2 algorithm by Cordella, Foggia et al., see
#' references below.
#'
#' Both graphs must be simple.
#' Graphs with self-loops are rejected with an error.
#' For performance reasons, multi-edges are not checked for.
#' It is your responsibility to ensure that neither graph has multi-edges, otherwise the results may be incorrect.
#' Use [any_multiple()] to test for them.
#'
#' To use VF2 on graphs with multi-edges or self-loops, convert both graphs with [simplify_and_colorize()] first.
#' This stores the edge and self-loop multiplicities in the `color` edge and vertex attributes, which VF2 uses by default.
#' All existing attributes, including colors, are discarded.
#' In subgraph searches, multiplicities must then match exactly: for example, a single edge in `pattern` does not match a double edge in `target`.
#'
#' VF2 supports vertex and edge colors, and has the following extra arguments:
#' \describe{
#'     \item{vertex.color1, vertex.color2}{
#'       Optional vectors giving the colors of the vertices for colored graph isomorphism.
#'       Colors can be numbers, strings or factors; only equal colors match,
#'       and factors are compared by their labels.
#'       If they are not given, but the graph has a \dQuote{color} vertex attribute, then it will be used.
#'       If you want to ignore these attributes, then supply `NULL` for both of these arguments.
#'       See also examples below.
#'     }
#'     \item{edge.color1, edge.color2}{
#'       Optional vectors giving the colors of the edges for edge-colored (sub)graph isomorphism.
#'       Colors can be numbers, strings or factors; only equal colors match,
#'       and factors are compared by their labels.
#'       If they are not given, but the graph has a \dQuote{color} edge attribute, then it will be used.
#'       If you want to ignore these attributes, then supply `NULL` for both of these arguments.
#'     }
#'   }
#' `vertex.color1` and `edge.color1` belong to `target`,
#' and `vertex.color2` and `edge.color2` to `pattern`.
#'
#' @param pattern The smaller graph, it might be directed or
#'   undirected. Undirected graphs are treated as directed graphs with
#'   mutual edges.
#' @param target The bigger graph, it might be directed or
#'   undirected. Undirected graphs are treated as directed graphs with
#'   mutual edges.
#' @param algorithm The method to use. Possible values: \sQuote{auto},
#'   \sQuote{lad}, \sQuote{vf2}. See their details below.
#' @param method `r lifecycle::badge("deprecated")` Use `algorithm` instead.
#' @param ... Additional arguments, passed to the various methods.
#' @param callback Optional callback function to call for each subisomorphism found.
#'   If provided, the function should accept two arguments: `map12` (integer vector
#'   mapping vertex IDs from pattern to target, 1-based indexing) and `map21`
#'   (integer vector mapping vertex IDs from target to pattern, 1-based indexing,
#'   with 0 for target vertices outside the mapped subgraph).
#'   The function should return `FALSE` to continue the search or `TRUE` to stop it.
#'   If `NULL` (the default), all subisomorphisms are collected and returned as a list.
#'   Only supported for `algorithm = "vf2"`.
#'
#'   **Important limitation:** Callback functions must NOT call any igraph
#'   functions (including simple queries like `vcount()` or `ecount()`). Doing
#'   so will cause R to crash due to reentrancy issues. Extract
#'   any needed graph information before calling the function with a callback, or
#'   use collector mode (the default) and process results afterward.
#' @return If `callback` is `NULL`, returns a list of vertex sequences, corresponding
#'   to all mappings from the pattern graph to the target graph:
#'   the `i`-th element of each is the vertex of `target` that vertex `i` of `pattern` maps to,
#'   the same mapping as `map12` in the callback.
#'   If `callback` is provided, returns `NULL` invisibly.
#'
#' @aliases graph.get.subisomorphisms.vf2
#'
#' @references
#'  LP Cordella,  P Foggia, C Sansone, and M Vento: An improved algorithm
#'  for matching large graphs, *Proc. of the 3rd IAPR TC-15 Workshop
#'  on Graph-based Representations in Pattern Recognition*, 149--159, 2001.
#'
#'  LP Cordella, P Foggia, C Sansone, and M Vento: A (sub)graph isomorphism
#'  algorithm for matching large graphs, *IEEE Transactions on Pattern Analysis
#'  and Machine Intelligence* 26(10):1367--1372, 2004.
#'  \doi{10.1109/TPAMI.2004.75}
#'
#'  C. Solnon: AllDifferent-based Filtering for Subgraph Isomorphism,
#'  *Artificial Intelligence* 174(12-13):850--864, 2010.
#'  \doi{10.1016/j.artint.2010.05.002}
#'
#' @export
#' @family graph isomorphism
subgraph_isomorphisms <- function(
  pattern,
  target,
  algorithm = c("lad", "vf2"),
  ...,
  callback = NULL,
  method = deprecated()
) {
  if (lifecycle::is_present(method)) {
    if (!missing(algorithm)) {
      cli::cli_abort(c(
        "Argument {.arg algorithm} of {.fn subgraph_isomorphisms} was supplied more than once.",
        i = "It was also supplied via its legacy name {.arg method}."
      ))
    }
    lifecycle::deprecate_soft(
      "3.0.0",
      "subgraph_isomorphisms(method = )",
      "subgraph_isomorphisms(algorithm = )"
    )
    algorithm <- method
  }

  algorithm <- igraph_match_arg(algorithm)

  if (!is.null(callback) && algorithm != "vf2") {
    cli::cli_abort(
      "Callback parameter is only supported for {.arg algorithm} = {.val vf2}."
    )
  }

  if (algorithm == "lad") {
    graph.subisomorphic.lad(pattern, target, all.maps = TRUE, ...)$maps
  } else if (algorithm == "vf2") {
    if (is.null(callback)) {
      graph.get.subisomorphisms.vf2(target, pattern, ...)
    } else {
      ensure_igraph(pattern)
      ensure_igraph(target)

      # As in the collector path, `target` is graph1 and `pattern` is graph2:
      # VF2 searches graph1 for subgraphs isomorphic to graph2.
      # So `vertex.color1` and `edge.color1` belong to `target`.
      # Colors not given fall back to the "color" attributes in
      # vf2_color_codes(), and an explicit `NULL` ignores them.
      dots <- list(...)
      check_vf2_color_dots(dots)
      color_arg <- function(name) {
        if (name %in% names(dots)) dots[[name]] else missing_arg()
      }
      colors <- vf2_color_codes(
        target,
        pattern,
        color_arg("vertex.color1"),
        color_arg("vertex.color2"),
        color_arg("edge.color1"),
        color_arg("edge.color2")
      )

      # The C callback receives the mapping from `target` to `pattern` first;
      # swap them so that `map12` maps `pattern` to `target`, as documented.
      get_subisomorphisms_vf2_callback_closure_impl(
        graph1 = target,
        graph2 = pattern,
        vertex_color1 = colors$vertex_color1,
        vertex_color2 = colors$vertex_color2,
        edge_color1 = colors$edge_color1,
        edge_color2 = colors$edge_color2,
        callback = if (is.function(callback)) {
          function(map12, map21) callback(map21, map12)
        } else {
          callback
        }
      )
      invisible(NULL)
    }
  }
}


#' Isomorphism class of a graph
#'
#' The isomorphism class is a non-negative integer number.
#' Graphs (with the same number of vertices) having the same isomorphism
#' class are isomorphic and isomorphic graphs always have the same
#' isomorphism class. Currently it can handle directed graphs with 3 or 4
#' vertices and undirected graphs with 3 to 6 vertices.
#'
#' @param graph The input graph.
#' @param vertices Optionally a vertex sequence. If not missing, then an
#'   induced subgraph of the input graph, consisting of this vertices, is used.
#' @param v `r lifecycle::badge("deprecated")` Use `vertices` instead.
#' @return An integer number.
#'
#' @aliases graph.isoclass graph.isoclass.subgraph
#'
#' @export
#' @family graph isomorphism
#' @examples
#' # create some non-isomorphic graphs
#' g1 <- graph_from_isomorphism_class(3, 10, directed = TRUE)
#' g2 <- graph_from_isomorphism_class(3, 11, directed = TRUE)
#' isomorphism_class(g1)
#' isomorphism_class(g2)
#' isomorphic(g1, g2)
isomorphism_class <- function(graph, vertices, v = deprecated()) {
  if (lifecycle::is_present(v)) {
    if (!missing(vertices)) {
      cli::cli_abort(c(
        "Argument {.arg vertices} of {.fn isomorphism_class} was supplied more than once.",
        i = "It was also supplied via its legacy name {.arg v}."
      ))
    }
    lifecycle::deprecate_soft(
      "3.0.0",
      "isomorphism_class(v = )",
      "isomorphism_class(vertices = )"
    )
    vertices <- v
  }

  if (missing(vertices)) {
    graph.isoclass(graph)
  } else {
    graph.isoclass.subgraph(graph, vertices)
  }
}

#' @export
graph.isoclass <- function(graph) {
  isoclass_impl(
    graph = graph
  )
}

#' Create a graph from an isomorphism class
#'
#' The isomorphism class is a non-negative integer number.
#' Graphs (with the same number of vertices) having the same isomorphism
#' class are isomorphic and isomorphic graphs always have the same
#' isomorphism class. Currently it can handle directed graphs with 3 or 4
#' vertices and undirected graphd with 3 to 6 vertices.
#'
#' @param size The number of vertices in the graph.
#' @param number The isomorphism class.
#' @inheritParams rlang::args_dots_empty
#' @param directed Whether to create a directed graph (the default).
#' @return An igraph object, the graph of the given size, directedness
#'   and isomorphism class.
#'
#' @family graph isomorphism
#' @export
graph_from_isomorphism_class <- function(
  size,
  number,
  ...,
  directed = TRUE
) {
  # BEGIN GENERATED ARG_HANDLE: graph_from_isomorphism_class, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: graph_from_isomorphism_class(size, number, directed)
    .old_signature <- function(directed, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn graph_from_isomorphism_class}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn graph_from_isomorphism_class}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(directed)) base::c(directed = "directed")
      ))
    }
    .arg_given <- base::c(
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
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("directed")[base::pmatch(.arg_tags, base::c("directed"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `graph_from_isomorphism_class()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  graph_from_isomorphism_class(", base::paste(base::c("size", "number", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    graph_from_isomorphism_class(", base::paste(base::c("size", "number", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  if (missing(directed)) {
    warn_directed_default("graph_from_isomorphism_class")
  }

  isoclass_create_impl(
    size = size,
    number = number,
    directed = directed
  )
}


#' Canonical permutation of a graph
#'
#' The canonical permutation brings every isomorphic graphs into the same
#' (labeled) graph.
#'
#' `canonical_permutation()` computes a permutation which brings the graph
#' into canonical form, as defined by the BLISS algorithm.  All isomorphic
#' graphs have the same canonical form.
#'
#' See the paper below for the details about BLISS. This and more information
#' is available at <https://users.aalto.fi/~tjunttil/bliss/>.
#'
#' The possible values for the `sh` argument are:
#' \describe{
#'     \item{"f"}{
#'       First non-singleton cell.
#'     }
#'     \item{"fl"}{
#'       First largest non-singleton cell.
#'     }
#'     \item{"fs"}{
#'       First smallest non-singleton cell.
#'     }
#'     \item{"fm"}{
#'       First maximally non-trivially connectec non-singleton cell.
#'     }
#'     \item{"flm"}{
#'       Largest maximally non-trivially connected non-singleton cell.
#'     }
#'     \item{"fsm"}{
#'       Smallest maximally non-trivially connected non-singleton cell.
#'     }
#'   }
#' See the paper in references for details
#' about these.
#'
#' @param graph The input graph, treated as undirected.
#' @param colors The colors of the individual vertices of the graph; only
#'   vertices having the same color are allowed to match each other in an
#'   automorphism. When omitted, igraph uses the `color` attribute of the
#'   vertices, or, if there is no such vertex attribute, it simply assumes that
#'   all vertices have the same color. Pass NULL explicitly if the graph has a
#'   `color` vertex attribute but you do not want to use it.
#'   Colors can be numbers, strings or factors.
#' @inheritParams rlang::args_dots_empty
#' @param sh Type of the heuristics to use for the BLISS algorithm. See details
#'   for possible values.
#' @return A list with the following members:
#'   \describe{
#'     \item{labeling}{
#'       The canonical permutation which takes the input graph into canonical form.
#'       A numeric vector, the first element is the new label of vertex 0, the second element for vertex 1, etc.
#'     }
#'     \item{info}{
#'       Some information about the BLISS computation. A named list with the following members:
#'         \describe{
#'           \item{"nof_nodes"}{
#'             The number of nodes in the search tree.
#'           }
#'           \item{"nof_leaf_nodes"}{
#'             The number of leaf nodes in the search tree.
#'           }
#'           \item{"nof_bad_nodes"}{
#'             Number of bad nodes.
#'           }
#'           \item{"nof_canupdates"}{
#'             Number of canrep updates.
#'           }
#'           \item{"max_level"}{
#'             Maximum level.
#'           }
#'           \item{"group_size"}{
#'             The size of the automorphism group of the input graph, as a string.
#'             The string representation is necessary because the group size
#'             can easily exceed values that are exactly representable in floating point.
#'           }
#'         }
#'     }
#'   }
#' @author Tommi Junttila for BLISS, Gabor Csardi
#' \email{csardi.gabor@@gmail.com} for the igraph and R interfaces.
#' @seealso [permute()] to apply a permutation to a graph,
#' [isomorphic()] for deciding graph isomorphism, possibly
#' based on canonical labels.
#' @references Tommi Junttila and Petteri Kaski: Engineering an Efficient
#' Canonical Labeling Tool for Large and Sparse Graphs, *Proceedings of
#' the Ninth Workshop on Algorithm Engineering and Experiments and the Fourth
#' Workshop on Analytic Algorithms and Combinatorics.* 2007.
#' @keywords graphs
#' @examples
#'
#' ## Calculate the canonical form of a random graph
#' g1 <- sample_gnm(10, 20)
#' cp1 <- canonical_permutation(g1)
#' cf1 <- permute(g1, cp1$labeling)
#'
#' ## Do the same with a random permutation of it
#' g2 <- permute(g1, sample(vcount(g1)))
#' cp2 <- canonical_permutation(g2)
#' cf2 <- permute(g2, cp2$labeling)
#'
#' ## Check that they are the same
#' el1 <- as_edgelist(cf1)
#' el2 <- as_edgelist(cf2)
#' el1 <- el1[order(el1[, 1], el1[, 2]), ]
#' el2 <- el2[order(el2[, 1], el2[, 2]), ]
#' all(el1 == el2)
#' @family graph isomorphism
#' @export
canonical_permutation <- function(
  graph,
  colors = NULL,
  ...,
  sh = c("fm", "f", "fs", "fl", "flm", "fsm")
) {
  # BEGIN GENERATED ARG_HANDLE: canonical_permutation, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: canonical_permutation(graph, colors, sh)
    .old_signature <- function(sh, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn canonical_permutation}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn canonical_permutation}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(sh)) base::c(sh = "sh")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(sh)) "sh"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("sh")[base::pmatch(.arg_tags, base::c("sh"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `canonical_permutation()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  canonical_permutation(", base::paste(base::c("graph", "colors", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    canonical_permutation(", base::paste(base::c("graph", "colors", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  colors <- iso_color_codes(list(
    iso_colors(
      graph,
      if (missing(colors)) missing_arg() else colors,
      vertex_attr_names,
      vertex_attr
    )
  ))[[1]]
  res <- canonical_permutation_impl(
    graph = graph,
    colors = colors,
    sh = sh
  )
  # Upstream (igraph@7a768e6) returns the labeling the other way round, as the
  # old ID of each new vertex; `labeling` stays the new ID of each old vertex,
  # the permutation permute() takes.
  res$labeling <- order(res$labeling)
  res
}


#' Permute the vertices of a graph
#'
#' Create a new graph, by permuting vertex IDs.
#'
#' This function creates a new graph from the input graph by permuting its
#' vertices according to the specified mapping. Call this function with the
#' output of [canonical_permutation()] to create the canonical form
#' of a graph.
#'
#' `permute()` keeps all graph, vertex and edge attributes of the graph.
#'
#' @param graph The input graph, it can directed or undirected.
#' @param permutation A numeric vector giving the permutation to apply. The
#'   first element is the new ID of vertex 1, etc. Every number between one and
#'   `vcount(graph)` must appear exactly once.
#' @return A new graph object.
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @seealso [canonical_permutation()]
#' @keywords graphs
#' @examples
#'
#' # Random permutation of a random graph
#' g <- sample_gnm(20, 50)
#' g2 <- permute(g, sample(vcount(g)))
#' isomorphic(g, g2)
#'
#' # Permutation keeps all attributes
#' g$name <- "Random graph, Gnm, 20, 50"
#' V(g)$name <- letters[1:vcount(g)]
#' E(g)$weight <- sample(1:5, ecount(g), replace = TRUE)
#' g2 <- permute(g, sample(vcount(g)))
#' isomorphic(g, g2)
#' g2$name
#' V(g2)$name
#' E(g2)$weight
#' all(sort(E(g2)$weight) == sort(E(g)$weight))
#' @export
#' @family functions for manipulating graph structure
permute <- function(graph, permutation) {
  ensure_igraph(graph)
  check_permutation(permutation, vcount(graph))

  # Upstream (igraph@7a768e6) reads the permutation as the old ID of each new
  # vertex; `permutation` stays the new ID of each old vertex, so it is
  # inverted here, after the check above has made sure it is a permutation.
  inverse <- numeric(length(permutation))
  inverse[permutation] <- seq_along(permutation)
  permute_vertices_impl(
    graph = graph,
    permutation = inverse
  )
}

#' @export
graph.isomorphic <- function(graph1, graph2) {
  isomorphic_impl(
    graph1 = graph1,
    graph2 = graph2
  )
}

#' Number of automorphisms
#'
#' Calculate the number of automorphisms of a graph, i.e. the number of
#' isomorphisms to itself.
#'
#' An automorphism of a graph is a permutation of its vertices which brings the
#' graph into itself.
#'
#' This function calculates the number of automorphism of a graph using the
#' BLISS algorithm. See also the BLISS homepage at
#' <https://users.aalto.fi/~tjunttil/bliss/>. If you need the
#' automorphisms themselves, use [automorphism_group()] to obtain
#' a compact representation of the automorphism group.
#'
#' @param graph The input graph, it is treated as undirected.
#' @param colors The colors of the individual vertices of the graph; only
#'   vertices having the same color are allowed to match each other in an
#'   automorphism. When omitted, igraph uses the `color` attribute of the
#'   vertices, or, if there is no such vertex attribute, it simply assumes that
#'   all vertices have the same color. Pass NULL explicitly if the graph has a
#'   `color` vertex attribute but you do not want to use it.
#'   Colors can be numbers, strings or factors.
#' @inheritParams rlang::args_dots_empty
#' @param sh The splitting heuristics for the BLISS algorithm. Possible values
#'   are:
#'   \sQuote{`f`}:
#'     first non-singleton cell,
#'   \sQuote{`fl`}:
#'     first largest non-singleton cell,
#'   \sQuote{`fs`}:
#'     first smallest non-singleton cell,
#'   \sQuote{`fm`}:
#'     first maximally non-trivially connected
#'     non-singleton cell,
#'   \sQuote{`flm`}:
#'     first largest maximally
#'     non-trivially connected non-singleton cell,
#'   \sQuote{`fsm`}:
#'     first smallest maximally non-trivially connected non-singleton cell.
#' @return A named list with the following members:
#'   \describe{
#'     \item{group_size}{
#'       The size of the automorphism group of the input graph, as a string.
#'       This number is exact if igraph was compiled with the GMP library, and approximate otherwise.
#'     }
#'     \item{nof_nodes}{
#'       The number of nodes in the search tree.
#'     }
#'     \item{nof_leaf_nodes}{
#'       The number of leaf nodes in the search tree.
#'     }
#'     \item{nof_bad_nodes}{
#'       Number of bad nodes.
#'     }
#'     \item{nof_canupdates}{
#'       Number of canrep updates.
#'     }
#'     \item{max_level}{
#'       Maximum level.
#'     }
#'   }
#' @author Tommi Junttila (<https://users.aalto.fi/~tjunttil/>) for BLISS
#' and Gabor Csardi \email{csardi.gabor@@gmail.com} for the igraph glue code
#' and this manual page.
#' @seealso [canonical_permutation()], [permute()],
#' and [automorphism_group()] for a compact representation of all
#' automorphisms
#' @references Tommi Junttila and Petteri Kaski: Engineering an Efficient
#' Canonical Labeling Tool for Large and Sparse Graphs, *Proceedings of
#' the Ninth Workshop on Algorithm Engineering and Experiments and the Fourth
#' Workshop on Analytic Algorithms and Combinatorics.* 2007.
#' @keywords graphs
#' @examples
#'
#' ## A ring has n*2 automorphisms, you can "turn" it by 0-9 vertices
#' ## and each of these graphs can be "flipped"
#' g <- make_ring(10)
#' count_automorphisms(g)
#'
#' ## A full graph has n! automorphisms; however, we restrict the vertex
#' ## matching by colors, leading to only 4 automorphisms
#' g <- make_full_graph(4)
#' count_automorphisms(g, colors = c(1, 2, 1, 2))
#' @family graph automorphism
#' @export
count_automorphisms <- function(
  graph,
  colors = NULL,
  ...,
  sh = c("fm", "f", "fs", "fl", "flm", "fsm")
) {
  # BEGIN GENERATED ARG_HANDLE: count_automorphisms, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: count_automorphisms(graph, colors, sh)
    .old_signature <- function(sh, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn count_automorphisms}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn count_automorphisms}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(sh)) base::c(sh = "sh")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(sh)) "sh"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("sh")[base::pmatch(.arg_tags, base::c("sh"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `count_automorphisms()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  count_automorphisms(", base::paste(base::c("graph", "colors", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    count_automorphisms(", base::paste(base::c("graph", "colors", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  colors <- iso_color_codes(list(
    iso_colors(
      graph,
      if (missing(colors)) missing_arg() else colors,
      vertex_attr_names,
      vertex_attr
    )
  ))[[1]]
  count_automorphisms_impl(
    graph = graph,
    colors = colors,
    sh = sh
  )
}


#' Generating set of the automorphism group of a graph
#'
#' Compute the generating set of the automorphism group of a graph.
#'
#' An automorphism of a graph is a permutation of its vertices which brings the
#' graph into itself. The automorphisms of a graph form a group and there exists
#' a subset of this group (i.e. a set of permutations) such that every other
#' permutation can be expressed as a combination of these permutations. These
#' permutations are called the generating set of the automorphism group.
#'
#' This function calculates a possible generating set of the automorphism of
#' a graph using the BLISS algorithm. See also the BLISS homepage at
#' <https://users.aalto.fi/~tjunttil/bliss/>. The calculated
#' generating set is not necessarily minimal, and it may depend on the splitting
#' heuristics used by BLISS.
#'
#' @param graph The input graph, it is treated as undirected.
#' @param colors The colors of the individual vertices of the graph; only
#'   vertices having the same color are allowed to match each other in an
#'   automorphism. When omitted, igraph uses the `color` attribute of the
#'   vertices, or, if there is no such vertex attribute, it simply assumes that
#'   all vertices have the same color. Pass NULL explicitly if the graph has a
#'   `color` vertex attribute but you do not want to use it.
#'   Colors can be numbers, strings or factors.
#' @inheritParams rlang::args_dots_empty
#' @param sh The splitting heuristics for the BLISS algorithm. Possible values
#'   are:
#'   \sQuote{`f`}:
#'     first non-singleton cell,
#'   \sQuote{`fl`}:
#'     first largest non-singleton cell,
#'   \sQuote{`fs`}:
#'     first smallest non-singleton cell,
#'   \sQuote{`fm`}:
#'     first maximally non-trivially connected
#'     non-singleton cell,
#'   \sQuote{`flm`}:
#'     first largest maximally
#'     non-trivially connected non-singleton cell,
#'   \sQuote{`fsm`}:
#'     first smallest maximally non-trivially connected non-singleton cell.
#' @param details Specifies whether to provide additional details about the
#'   BLISS internals in the result.
#' @return When `details` is `FALSE`, a list of vertex permutations
#'   that form a generating set of the automorphism group of the input graph.
#'   When `details` is `TRUE`, a named list with two members:
#'   \describe{
#'     \item{generators}{
#'       Returns the generators themselves
#'     }
#'     \item{info}{
#'       Additional information about the BLISS internals.
#'       See [count_automorphisms()] for more details.
#'     }
#'   }
#' @author Tommi Junttila (<https://users.aalto.fi/~tjunttil/>) for BLISS,
#' Gabor Csardi \email{csardi.gabor@@gmail.com} for the igraph glue code and
#' Tamas Nepusz \email{ntamas@@gmail.com} for this manual page.
#' @seealso [canonical_permutation()], [permute()],
#' [count_automorphisms()]
#' @references Tommi Junttila and Petteri Kaski: Engineering an Efficient
#' Canonical Labeling Tool for Large and Sparse Graphs, *Proceedings of
#' the Ninth Workshop on Algorithm Engineering and Experiments and the Fourth
#' Workshop on Analytic Algorithms and Combinatorics.* 2007.
#' @keywords graphs
#' @examples
#'
#' ## A ring has n*2 automorphisms, and a possible generating set is one that
#' ## "turns" the ring by one vertex to the left or right
#' g <- make_ring(10)
#' automorphism_group(g)
#' @family graph automorphism
#' @export
automorphism_group <- function(
  graph,
  colors = NULL,
  ...,
  sh = c("fm", "f", "fs", "fl", "flm", "fsm"),
  details = FALSE
) {
  # BEGIN GENERATED ARG_HANDLE: automorphism_group, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: automorphism_group(graph, colors, sh, details)
    .old_signature <- function(sh, details, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn automorphism_group}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn automorphism_group}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(sh)) base::c(sh = "sh"),
        if (!base::missing(details)) base::c(details = "details")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(sh)) "sh",
      if (!base::missing(details)) "details"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("sh", "details")[base::pmatch(.arg_tags, base::c("sh", "details"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `automorphism_group()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  automorphism_group(", base::paste(base::c("graph", "colors", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    automorphism_group(", base::paste(base::c("graph", "colors", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  colors <- iso_color_codes(list(
    iso_colors(
      graph,
      if (missing(colors)) missing_arg() else colors,
      vertex_attr_names,
      vertex_attr
    )
  ))[[1]]
  automorphism_group_impl(
    graph = graph,
    colors = colors,
    sh = sh,
    details = details
  )
}

#' Transitive closure of a graph
#'
#' @description
#' `r lifecycle::badge("experimental")`
#'
#' Computes the transitive closure of a graph.
#' The resulting graph will have an edge from vertex \eqn{i} to vertex \eqn{j}
#' if \eqn{j} is reachable from \eqn{i} in the original graph.
#'
#' The transitive closure of a graph is a new graph where there is an edge
#' between any two vertices if there is a path between them in the original
#' graph.
#' For directed graphs, an edge from \eqn{i} to \eqn{j} is added if there is
#' a directed path from \eqn{i} to \eqn{j}.
#' For undirected graphs, this is equivalent to connecting all vertices that
#' are in the same connected component.
#'
#' @param graph The input graph.
#'   It can be directed or undirected.
#' @return A new graph object representing the transitive closure.
#'   The returned graph will have the same directedness as the input.
#' @author Fabio Zanini \email{fabio.zanini@@unsw.edu.au}
#' @seealso [distances()], [are_adjacent()]
#' @keywords graphs
#' @examples
#'
#' # Directed graph
#' g <- make_graph(c(1, 2, 2, 3, 3, 4), directed = TRUE)
#' tc <- transitive_closure(g)
#' # The closure has edges 1->2, 1->3, 1->4, 2->3, 2->4, 3->4
#' print_all(tc)
#'
#' # Undirected graph - connects all vertices in same component
#' g2 <- make_graph(c(1, 2, 3, 4), directed = FALSE)
#' tc2 <- transitive_closure(g2)
#' # Full graph on vertices 1, 2 and full graph on vertices 3, 4
#' print_all(tc2)
#' @family functions for manipulating graph structure
#' @export
transitive_closure <- function(graph) {
  transitive_closure_impl(
    graph = graph
  )
}

#' Find subgraph centrality scores of network positions
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `subgraph.centrality()` was renamed to [subgraph_centrality()] to create a more
#' consistent API.
#' @inheritParams subgraph_centrality
#' @keywords internal
#' @export
subgraph.centrality <- function(graph, diag = FALSE) {
  # nocov start
  lifecycle::deprecate_warn(
    "2.0.0",
    "subgraph.centrality()",
    "subgraph_centrality()"
  )
  subgraph_centrality(graph = graph, diag = diag)
} # nocov end

#' The Page Rank algorithm
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `page.rank()` was renamed to [page_rank()] to create a more
#' consistent API.
#' @inheritParams page_rank
#' @param algo `r lifecycle::badge("deprecated")` Use `algorithm` in
#'   [page_rank()] instead.
#' @param vids `r lifecycle::badge("deprecated")` Use `vertices` in
#'   [page_rank()] instead.
#' @keywords internal
#' @export
page.rank <- function(
  graph,
  algo = c("prpack", "arpack"),
  vids = V(graph),
  directed = TRUE,
  damping = 0.85,
  personalized = NULL,
  weights = NULL,
  options = NULL
) {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "page.rank()", "page_rank()")
  page_rank(
    graph = graph,
    algorithm = algo,
    vertices = vids,
    directed = directed,
    damping = damping,
    personalized = personalized,
    weights = weights,
    options = options
  )
} # nocov end

#' Kleinberg's hub and authority centrality scores.
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `hub.score()` was renamed to [hub_score()] to create a more
#' consistent API.
#' @inheritParams hub_score
#' @keywords internal
#' @export
hub.score <- function(
  graph,
  scale = TRUE,
  weights = NULL,
  options = arpack_defaults()
) {
  lifecycle::deprecate_stop("2.0.0", "hub.score()", "hits_scores()")
}

#' Strength or weighted vertex degree
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `graph.strength()` was renamed to [strength()] to create a more
#' consistent API.
#' @inheritParams strength
#' @keywords internal
#' @export
graph.strength <- function(
  graph,
  vids = V(graph),
  mode = c("all", "out", "in", "total"),
  loops = TRUE,
  weights = NULL
) {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "graph.strength()", "strength()")
  strength(
    graph = graph,
    vertices = vids,
    mode = mode,
    loops = loops,
    weights = weights
  )
} # nocov end

#' Find Eigenvector Centrality Scores of Network Positions
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `evcent()` was renamed to [eigen_centrality()] to create a more
#' consistent API.
#' @inheritParams eigen_centrality
#' @param scale `r lifecycle::badge("deprecated")` Ignored, with a warning:
#'   scores are always scaled so that the largest one is 1.
#' @keywords internal
#' @export
evcent <- function(
  graph,
  directed = FALSE,
  scale = deprecated(),
  weights = NULL,
  options = arpack_defaults()
) {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "evcent()", "eigen_centrality()")
  if (lifecycle::is_present(scale)) {
    lifecycle::deprecate_warn(
      "2.1.1",
      "evcent(scale)",
      details = "Scores are always scaled so that the largest one is 1."
    )
  }
  eigen_centrality(
    graph = graph,
    directed = directed,
    weights = weights,
    options = options
  )
} # nocov end

#' Vertex and edge betweenness centrality
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `edge.betweenness()` was renamed to [edge_betweenness()] to create a more
#' consistent API.
#' @inheritParams edge_betweenness
#' @keywords internal
#' @export
edge.betweenness <- function(
  graph,
  e = E(graph),
  directed = TRUE,
  weights = NULL,
  cutoff = -1
) {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "edge.betweenness()", "edge_betweenness()")
  edge_betweenness(
    graph = graph,
    e = e,
    directed = directed,
    weights = weights,
    cutoff = cutoff
  )
} # nocov end

#' Find Bonacich Power Centrality Scores of Network Positions
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `bonpow()` was renamed to [power_centrality()] to create a more
#' consistent API.
#' @inheritParams power_centrality
#' @param rescale `r lifecycle::badge("deprecated")` Use `normalized` in
#'   [power_centrality()] instead.
#' @keywords internal
#' @export
bonpow <- function(
  graph,
  nodes = V(graph),
  loops = FALSE,
  exponent = 1,
  rescale = FALSE,
  tol = 1e-7,
  sparse = TRUE
) {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "bonpow()", "power_centrality()")
  power_centrality(
    graph = graph,
    vertices = nodes,
    loops = loops,
    exponent = exponent,
    normalized = rescale,
    tol = tol,
    sparse = sparse
  )
} # nocov end

#' Find Bonacich alpha centrality scores of network positions
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `alpha.centrality()` was renamed to [alpha_centrality()] to create a more
#' consistent API.
#' @inheritParams alpha_centrality
#' @keywords internal
#' @export
alpha.centrality <- function(
  graph,
  nodes = V(graph),
  alpha = 1,
  loops = FALSE,
  exo = 1,
  weights = NULL,
  tol = 1e-7,
  sparse = TRUE
) {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "alpha.centrality()", "alpha_centrality()")
  alpha_centrality(
    graph = graph,
    vertices = nodes,
    alpha = alpha,
    loops = loops,
    exo = exo,
    weights = weights,
    tol = tol,
    sparse = sparse
  )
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

#' Vertex and edge betweenness centrality
#'
#' The vertex and edge betweenness are (roughly) defined by the number of
#' geodesics (shortest paths) going through a vertex or an edge.
#'
#' The vertex betweenness of vertex `v` is defined by
#'
#' \deqn{\sum_{i\ne j, i\ne v, j\ne v} g_{ivj}/g_{ij}}{sum( g_ivj / g_ij,
#' i!=j,i!=v,j!=v)}
#'
#' The edge betweenness of edge `e` is defined by
#'
#' \deqn{\sum_{i\ne j} g_{iej}/g_{ij}.}{sum( g_iej / g_ij, i!=j).}
#'
#' `betweenness()` calculates vertex betweenness, `edge_betweenness()`
#' calculates edge betweenness.
#'
#' Here \eqn{g_{ij}}{g_ij} is the total number of shortest paths between vertices
#' \eqn{i} and \eqn{j} while \eqn{g_{ivj}}{g_ivj} is the number of those shortest paths
#' which pass though vertex \eqn{v}.
#'
#' Both functions allow you to consider only paths of length `cutoff` or
#' smaller; this can be run for larger graphs, as the running time is not
#' quadratic (if `cutoff` is small). If `cutoff` is negative (the default),
#' then the function calculates the exact betweenness scores. Since igraph 1.6.0,
#' a `cutoff` value of zero is treated literally, i.e. paths of length larger
#' than zero are ignored.
#'
#' For calculating the betweenness a similar algorithm to the one proposed by
#' Brandes (see References) is used.
#'
#' @section Subset betweenness:
#' If `sources` or `targets` is given, only shortest paths that start at a
#' vertex in `sources` and end at a vertex in `targets` are counted. Omitting
#' one of them is the same as passing all vertices, so supplying all vertices
#' as both sources and targets gives the ordinary betweenness. Paths from
#' targets back to sources are not counted in directed graphs. When paths are
#' treated as undirected (undirected graphs or `directed = FALSE`), the result
#' is half of that for the directed graph in which each edge is replaced by a
#' mutual pair. Thus an unordered pair \eqn{\{s, t\}}{{s, t}} with both
#' vertices in both sets counts once, and any other pair counts half.
#' Subset betweenness has no `cutoff`; combining a finite non-negative `cutoff`
#' with `sources` or `targets` is an error.
#'
#' With `normalized = TRUE`, the subset betweenness of a vertex \eqn{v} is
#' divided by the number of ordered pairs \eqn{(s, t)} with \eqn{s} in
#' `sources`, \eqn{t} in `targets`, and \eqn{s}, \eqn{t} and \eqn{v} all
#' distinct. For edges, the pairs are those with \eqn{s \neq t}{s != t}. In
#' both cases, the pair count is halved when paths are treated as undirected
#' (undirected graphs or `directed = FALSE`). Normalized scores lie between 0
#' and 1. Vertices or
#' edges for which there are no such pairs get a score of 0.
#'
#' @param graph The graph to analyze.
#' @param vertices The vertices for which the vertex betweenness will be
#'   calculated. The default `NULL` selects all vertices.
#' @param v `r lifecycle::badge("deprecated")` Use `vertices` instead.
#' @inheritParams rlang::args_dots_empty
#' @param directed Logical, whether directed paths should be considered while
#'   determining the shortest paths.
#' @param weights Optional positive weight vector for calculating weighted
#'   betweenness. If the graph has a `weight` edge attribute, then this is
#'   used by default. Weights are used to calculate weighted shortest paths,
#'   so they are interpreted as distances.
#'   Set this to `NA` to ignore the `weight` edge attribute.
#'   See [is_weighted()] for how igraph functions use `weights`.
#' @param normalized Logical, whether to normalize the betweenness
#'   scores. If `TRUE`, then the score of each vertex is divided by the number
#'   of ordered or unordered pairs of other vertices in directed and undirected
#'   graphs, respectively. In an undirected graph,
#'   \deqn{B^n=\frac{2B}{(n-1)(n-2)},}{Bnorm=2 B / ((n-1)(n-2)),}
#'   where
#'   \eqn{B^n}{Bnorm} is the normalized, \eqn{B} the raw betweenness, and
#'   \eqn{n} is the number of vertices in the graph. Note that the same
#'   normalization factor is used even when setting a `cutoff` on the considered
#'   shortest path lengths, even though the number of vertex pairs reachable
#'   from each other may be less than \eqn{(n-1)(n-2)/2}. In graphs with fewer
#'   than three vertices, there are no such pairs and all normalized scores
#'   are zero.
#'
#'   For `edge_betweenness()`, the score of each edge is divided by the number
#'   of ordered vertex pairs, \eqn{n(n-1)}, or, when paths are treated as
#'   undirected (undirected graphs or `directed = FALSE`), by the number of
#'   unordered vertex pairs, \eqn{n(n-1)/2}. In graphs with a single vertex,
#'   all normalized scores are zero.
#'
#'   See the "Subset betweenness" section for the normalization used with
#'   `sources` or `targets`.
#' @param cutoff The maximum shortest path length to consider when calculating
#'   betweenness. If negative, then there is no such limit.
#' @param sources,targets The vertices at which the shortest paths start and
#'   end, respectively. The default `NULL` means all vertices. If either is
#'   given, subset betweenness is computed, see the "Subset betweenness"
#'   section. They must not contain duplicate vertices.
#' @return A numeric vector with the betweenness score for each vertex in
#'   `vertices` for `betweenness()`.
#'
#'   A numeric vector with the edge betweenness score for each edge in `edges`
#'   for `edge_betweenness()`.
#'
#' @note `edge_betweenness()` might give false values for graphs with
#' multiple edges.
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @seealso [closeness()], [degree()], [harmonic_centrality()]
#' @references Freeman, L.C. (1979). Centrality in Social Networks I:
#' Conceptual Clarification. *Social Networks*, 1, 215-239.
#' \doi{10.1016/0378-8733(78)90021-7}
#'
#' Ulrik Brandes, A Faster Algorithm for Betweenness Centrality. *Journal
#' of Mathematical Sociology* 25(2):163-177, 2001.
#' \doi{10.1080/0022250X.2001.9990249}
#' @family centrality
#' @export
#' @keywords graphs
#' @examples
#'
#' g <- sample_gnp(10, 3 / 10)
#' betweenness(g)
#' edge_betweenness(g)
#'
#' # Only count shortest paths between the first three vertices
#' betweenness(g, sources = 1:3, targets = 1:3)
#' edge_betweenness(g, sources = 1:3, targets = 1:3, normalized = TRUE)
#'
betweenness <- function(
  graph,
  vertices = NULL,
  ...,
  directed = TRUE,
  weights = NULL,
  normalized = FALSE,
  cutoff = -1,
  sources = NULL,
  targets = NULL,
  v = deprecated()
) {
  # BEGIN GENERATED ARG_HANDLE: betweenness, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (!base::missing(v)) {
    # Pre-3.0.0 signature: betweenness(graph, v, directed, weights, normalized, cutoff)
    .legacy_signature <- function(graph, v, directed, weights, normalized, cutoff, ...) {
      base::list(env = base::environment(), n_extra = ...length(), extra = base::as.character(base::names(base::substitute(...()))), recovered = base::c(
        if (!base::missing(graph)) base::c(graph = "graph"),
        if (!base::missing(v)) base::c(vertices = "v"),
        if (!base::missing(directed)) base::c(directed = "directed"),
        if (!base::missing(weights)) base::c(weights = "weights"),
        if (!base::missing(normalized)) base::c(normalized = "normalized"),
        if (!base::missing(cutoff)) base::c(cutoff = "cutoff")
      ))
    }
    .arg_call <- base::sys.call()
    .arg_call[[1L]] <- .legacy_signature
    .arg_handle <- base::eval(.arg_call, base::parent.frame())
    .arg_extra <- .arg_handle$extra
    if (.arg_handle$n_extra > base::sum(base::nzchar(.arg_extra))) cli::cli_abort("Too many arguments passed to {.fn betweenness}.")
    .arg_explicit <- base::c("graph", "vertices", "directed", "weights", "normalized", "cutoff", "sources", "targets", "v")[base::pmatch(.arg_extra, base::c("graph", "vertices", "directed", "weights", "normalized", "cutoff", "sources", "targets", "v"), duplicates.ok = TRUE)]
    if (base::anyNA(.arg_explicit)) cli::cli_abort("Unexpected argument passed to {.fn betweenness}: {.arg {(.arg_extra[base::is.na(.arg_explicit)])}}.")
    .arg_recovered <- .arg_handle$recovered
    .arg_names <- base::names(.arg_recovered)
    .arg_conflict <- base::intersect(.arg_names, .arg_explicit)
    if (base::length(.arg_conflict) > 0L) {
      .arg_conflict <- .arg_conflict[[1L]]
      .arg_via <- .arg_recovered[[.arg_conflict]]
      cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn betweenness} was supplied more than once.", i = if (base::is.element(.arg_via, base::names(.arg_call))) "It was also supplied via its legacy name {.arg {(.arg_via)}}." else "It was also passed by position, as {.arg {(.arg_via)}} of the old signature."))
    }
    for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
    if (!base::missing(v)) lifecycle::deprecate_soft("3.0.0", "betweenness(v = )", "betweenness(vertices = )")
    .arg_tail <- .arg_recovered[base::is.element(.arg_recovered, base::c("directed", "weights", "normalized", "cutoff"))]
    .arg_tail <- .arg_tail[!base::is.element(.arg_tail, base::names(.arg_call)) | base::names(.arg_tail) != .arg_tail]
    if (base::length(.arg_tail) > 0L) {
      .arg_shown <- base::ifelse(base::is.element(.arg_tail, base::names(.arg_call)), base::paste0(.arg_tail, " = "), .arg_tail)
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `betweenness()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  betweenness(", base::paste(base::c("graph", "vertices", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    betweenness(", base::paste(base::c("graph", "vertices", base::paste0(base::names(.arg_tail), " = ")), collapse = ", "), ")")
        )
      )
    }
  } else if (...length() > 0L) {
    # Pre-3.0.0 signature: betweenness(graph, v, directed, weights, normalized, cutoff)
    .old_signature <- function(directed, weights, normalized, cutoff, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn betweenness}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn betweenness}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(directed)) base::c(directed = "directed"),
        if (!base::missing(weights)) base::c(weights = "weights"),
        if (!base::missing(normalized)) base::c(normalized = "normalized"),
        if (!base::missing(cutoff)) base::c(cutoff = "cutoff")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(directed)) "directed",
      if (!base::missing(weights)) "weights",
      if (!base::missing(normalized)) "normalized",
      if (!base::missing(cutoff)) "cutoff"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("directed", "weights", "normalized", "cutoff")[base::pmatch(.arg_tags, base::c("directed", "weights", "normalized", "cutoff"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `betweenness()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  betweenness(", base::paste(base::c("graph", "vertices", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    betweenness(", base::paste(base::c("graph", "vertices", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  if (is.null(vertices)) {
    vertices <- V(graph)
  }

  if (!is.null(sources) || !is.null(targets)) {
    check_subset_cutoff(cutoff)
    sources <- subset_betweenness_vs(graph, sources, "sources")
    targets <- subset_betweenness_vs(graph, targets, "targets")
    return(betweenness_subset_impl(
      graph = graph,
      weights = weights,
      sources = sources,
      targets = targets,
      vids = vertices,
      directed = directed,
      normalized = normalized
    ))
  }

  betweenness_cutoff_impl(
    graph = graph,
    vids = vertices,
    directed = directed,
    weights = weights,
    normalized = normalized,
    cutoff = cutoff
  )
}

#' @rdname betweenness
#' @param edges The edges for which the edge betweenness will be calculated.
#'   The default `NULL` selects all edges.
#' @param e `r lifecycle::badge("deprecated")` Use `edges` instead.
#' @inheritParams rlang::args_dots_empty
#' @export
edge_betweenness <- function(
  graph,
  edges = NULL,
  ...,
  directed = TRUE,
  weights = NULL,
  normalized = FALSE,
  cutoff = -1,
  sources = NULL,
  targets = NULL,
  e = deprecated()
) {
  # BEGIN GENERATED ARG_HANDLE: edge_betweenness, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (!base::missing(e)) {
    # Pre-3.0.0 signature: edge_betweenness(graph, e, directed, weights, cutoff)
    .legacy_signature <- function(graph, e, directed, weights, cutoff, ...) {
      base::list(env = base::environment(), n_extra = ...length(), extra = base::as.character(base::names(base::substitute(...()))), recovered = base::c(
        if (!base::missing(graph)) base::c(graph = "graph"),
        if (!base::missing(e)) base::c(edges = "e"),
        if (!base::missing(directed)) base::c(directed = "directed"),
        if (!base::missing(weights)) base::c(weights = "weights"),
        if (!base::missing(cutoff)) base::c(cutoff = "cutoff")
      ))
    }
    .arg_call <- base::sys.call()
    .arg_call[[1L]] <- .legacy_signature
    .arg_handle <- base::eval(.arg_call, base::parent.frame())
    .arg_extra <- .arg_handle$extra
    if (.arg_handle$n_extra > base::sum(base::nzchar(.arg_extra))) cli::cli_abort("Too many arguments passed to {.fn edge_betweenness}.")
    .arg_explicit <- base::c("graph", "edges", "directed", "weights", "normalized", "cutoff", "sources", "targets", "e")[base::pmatch(.arg_extra, base::c("graph", "edges", "directed", "weights", "normalized", "cutoff", "sources", "targets", "e"), duplicates.ok = TRUE)]
    if (base::anyNA(.arg_explicit)) cli::cli_abort("Unexpected argument passed to {.fn edge_betweenness}: {.arg {(.arg_extra[base::is.na(.arg_explicit)])}}.")
    .arg_recovered <- .arg_handle$recovered
    .arg_names <- base::names(.arg_recovered)
    .arg_conflict <- base::intersect(.arg_names, .arg_explicit)
    if (base::length(.arg_conflict) > 0L) {
      .arg_conflict <- .arg_conflict[[1L]]
      .arg_via <- .arg_recovered[[.arg_conflict]]
      cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn edge_betweenness} was supplied more than once.", i = if (base::is.element(.arg_via, base::names(.arg_call))) "It was also supplied via its legacy name {.arg {(.arg_via)}}." else "It was also passed by position, as {.arg {(.arg_via)}} of the old signature."))
    }
    for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
    if (!base::missing(e)) lifecycle::deprecate_soft("3.0.0", "edge_betweenness(e = )", "edge_betweenness(edges = )")
    .arg_tail <- .arg_recovered[base::is.element(.arg_recovered, base::c("directed", "weights", "cutoff"))]
    .arg_tail <- .arg_tail[!base::is.element(.arg_tail, base::names(.arg_call)) | base::names(.arg_tail) != .arg_tail]
    if (base::length(.arg_tail) > 0L) {
      .arg_shown <- base::ifelse(base::is.element(.arg_tail, base::names(.arg_call)), base::paste0(.arg_tail, " = "), .arg_tail)
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `edge_betweenness()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  edge_betweenness(", base::paste(base::c("graph", "edges", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    edge_betweenness(", base::paste(base::c("graph", "edges", base::paste0(base::names(.arg_tail), " = ")), collapse = ", "), ")")
        )
      )
    }
  } else if (...length() > 0L) {
    # Pre-3.0.0 signature: edge_betweenness(graph, e, directed, weights, cutoff)
    .old_signature <- function(directed, weights, cutoff, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn edge_betweenness}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn edge_betweenness}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(directed)) base::c(directed = "directed"),
        if (!base::missing(weights)) base::c(weights = "weights"),
        if (!base::missing(cutoff)) base::c(cutoff = "cutoff")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(directed)) "directed",
      if (!base::missing(weights)) "weights",
      if (!base::missing(cutoff)) "cutoff"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("directed", "weights", "cutoff")[base::pmatch(.arg_tags, base::c("directed", "weights", "cutoff"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `edge_betweenness()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  edge_betweenness(", base::paste(base::c("graph", "edges", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    edge_betweenness(", base::paste(base::c("graph", "edges", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  if (is.null(edges)) {
    edges <- E(graph)
  }

  edges <- as_igraph_es(graph, edges)

  if (!is.null(sources) || !is.null(targets)) {
    check_subset_cutoff(cutoff)
    sources <- subset_betweenness_vs(graph, sources, "sources")
    targets <- subset_betweenness_vs(graph, targets, "targets")
    return(edge_betweenness_subset_impl(
      graph = graph,
      weights = weights,
      sources = sources,
      targets = targets,
      eids = edges,
      directed = directed,
      normalized = normalized
    ))
  }

  res <- edge_betweenness_cutoff_impl(
    graph = graph,
    directed = directed,
    weights = weights,
    normalized = normalized,
    cutoff = cutoff
  )
  res[as.numeric(edges)]
}

check_subset_cutoff <- function(cutoff, call = rlang::caller_env()) {
  if (!is.numeric(cutoff) || length(cutoff) != 1 || is.na(cutoff)) {
    cli::cli_abort(
      "{.arg cutoff} must be a single number, not {.obj_type_friendly {cutoff}}.",
      call = call
    )
  }
  if (is.finite(cutoff) && cutoff >= 0) {
    cli::cli_abort(
      c(
        "{.arg cutoff} cannot be combined with {.arg sources} or {.arg targets}.",
        i = "Subset betweenness considers shortest paths of any length."
      ),
      call = call
    )
  }
}

# Resolves `sources` or `targets` of subset betweenness, `NULL` meaning all
# vertices, and rejects duplicates, which the C core would report by
# zero-based vertex ID.
subset_betweenness_vs <- function(
  graph,
  vs,
  arg,
  call = rlang::caller_env()
) {
  if (is.null(vs)) {
    return(V(graph))
  }
  vs <- as_igraph_vs(graph, vs)
  dup <- anyDuplicated(vs)
  if (dup > 0) {
    vertex <- if (is_named(graph)) {
      V(graph)$name[vs[dup]]
    } else {
      as.numeric(vs[dup])
    }
    cli::cli_abort(
      "{.arg {arg}} must not contain duplicate vertices, found {.val {vertex}} more than once.",
      call = call
    )
  }
  vs
}

#' Closeness centrality of vertices
#'
#' Closeness centrality measures how many steps are required to access every other
#' vertex from a given vertex.
#'
#' The closeness centrality of a vertex is defined as the inverse of the
#' sum of distances to all the other vertices in the graph:
#'
#' \deqn{\frac{1}{\sum_{i\ne v} d_{vi}}}{1/sum( d(v,i), i != v)}
#'
#' If there is no (directed) path between vertex `v` and `i`, then
#' `i` is omitted from the calculation. If no other vertices are reachable
#' from `v`, then its closeness is returned as NaN.
#'
# " You may use the \code{cutoff} argument to consider only paths of length
#' `cutoff` or smaller. This can be run for larger graphs, as the running
#' time is not quadratic (if `cutoff` is small). If `cutoff` is
#' negative (which is the default), then the function calculates the exact
#' closeness scores. Since igraph 1.6.0, a `cutoff` value of zero is treated
#' literally, i.e. path with a length greater than zero are ignored.
#'
#' Closeness centrality is meaningful only for connected graphs. In disconnected
#' graphs, consider using the harmonic centrality with
#' [harmonic_centrality()]
#'
#' @param graph The graph to analyze.
#' @param vertices The vertices for which closeness will be calculated.
#'   The default `NULL` selects all vertices.
#' @param vids `r lifecycle::badge("deprecated")` Use `vertices` instead.
#' @inheritParams rlang::args_dots_empty
#' @param mode Character string, defined the types of the paths used for
#'   measuring the distance in directed graphs. \dQuote{in} measures the paths
#'   *to* a vertex, \dQuote{out} measures paths *from* a vertex,
#'   *all* uses undirected paths. This argument is ignored for undirected
#'   graphs.
#' @param normalized Logical, whether to calculate the normalized
#'   closeness, i.e. the inverse average distance to all reachable vertices.
#'   The non-normalized closeness is the inverse of the sum of distances to
#'   all reachable vertices.
#' @param weights Optional positive weight vector for calculating weighted
#'   closeness. If the graph has a `weight` edge attribute, then this is
#'   used by default. Weights are used for calculating weighted shortest
#'   paths, so they are interpreted as distances.
#'   Set this to `NA` to ignore the `weight` edge attribute.
#' @param cutoff The maximum path length to consider when calculating the
#'   closeness. If zero or negative then there is no such limit.
#' @return Numeric vector with the closeness values of all the vertices in
#'   `vertices`.
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @references Freeman, L.C. (1979). Centrality in Social Networks I:
#' Conceptual Clarification. *Social Networks*, 1, 215-239.
#' @family centrality
#' @export
#' @keywords graphs
#' @examples
#'
#' g <- make_ring(10)
#' g2 <- make_star(10, mode = "in")
#' closeness(g)
#' closeness(g2, mode = "in")
#' closeness(g2, mode = "out")
#' closeness(g2, mode = "all")
#'
closeness <- function(
  graph,
  vertices = NULL,
  ...,
  mode = c("out", "in", "all", "total"),
  weights = NULL,
  normalized = FALSE,
  cutoff = -1,
  vids = deprecated()
) {
  # BEGIN GENERATED ARG_HANDLE: closeness, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (!base::missing(vids)) {
    # Pre-3.0.0 signature: closeness(graph, vids, mode, weights, normalized, cutoff)
    .legacy_signature <- function(graph, vids, mode, weights, normalized, cutoff, ...) {
      base::list(env = base::environment(), n_extra = ...length(), extra = base::as.character(base::names(base::substitute(...()))), recovered = base::c(
        if (!base::missing(graph)) base::c(graph = "graph"),
        if (!base::missing(vids)) base::c(vertices = "vids"),
        if (!base::missing(mode)) base::c(mode = "mode"),
        if (!base::missing(weights)) base::c(weights = "weights"),
        if (!base::missing(normalized)) base::c(normalized = "normalized"),
        if (!base::missing(cutoff)) base::c(cutoff = "cutoff")
      ))
    }
    .arg_call <- base::sys.call()
    .arg_call[[1L]] <- .legacy_signature
    .arg_handle <- base::eval(.arg_call, base::parent.frame())
    .arg_extra <- .arg_handle$extra
    if (.arg_handle$n_extra > base::sum(base::nzchar(.arg_extra))) cli::cli_abort("Too many arguments passed to {.fn closeness}.")
    .arg_explicit <- base::c("graph", "vertices", "mode", "weights", "normalized", "cutoff", "vids")[base::pmatch(.arg_extra, base::c("graph", "vertices", "mode", "weights", "normalized", "cutoff", "vids"), duplicates.ok = TRUE)]
    if (base::anyNA(.arg_explicit)) cli::cli_abort("Unexpected argument passed to {.fn closeness}: {.arg {(.arg_extra[base::is.na(.arg_explicit)])}}.")
    .arg_recovered <- .arg_handle$recovered
    .arg_names <- base::names(.arg_recovered)
    .arg_conflict <- base::intersect(.arg_names, .arg_explicit)
    if (base::length(.arg_conflict) > 0L) {
      .arg_conflict <- .arg_conflict[[1L]]
      .arg_via <- .arg_recovered[[.arg_conflict]]
      cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn closeness} was supplied more than once.", i = if (base::is.element(.arg_via, base::names(.arg_call))) "It was also supplied via its legacy name {.arg {(.arg_via)}}." else "It was also passed by position, as {.arg {(.arg_via)}} of the old signature."))
    }
    for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
    if (!base::missing(vids)) lifecycle::deprecate_soft("3.0.0", "closeness(vids = )", "closeness(vertices = )")
    .arg_tail <- .arg_recovered[base::is.element(.arg_recovered, base::c("mode", "weights", "normalized", "cutoff"))]
    .arg_tail <- .arg_tail[!base::is.element(.arg_tail, base::names(.arg_call)) | base::names(.arg_tail) != .arg_tail]
    if (base::length(.arg_tail) > 0L) {
      .arg_shown <- base::ifelse(base::is.element(.arg_tail, base::names(.arg_call)), base::paste0(.arg_tail, " = "), .arg_tail)
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `closeness()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  closeness(", base::paste(base::c("graph", "vertices", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    closeness(", base::paste(base::c("graph", "vertices", base::paste0(base::names(.arg_tail), " = ")), collapse = ", "), ")")
        )
      )
    }
  } else if (...length() > 0L) {
    .arg_forbidden <- base::intersect(base::names(base::sys.call()), base::c("v"))
    if (base::length(.arg_forbidden) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_forbidden)}} matches multiple formal arguments of {.fn closeness}.", i = "Spell out the full argument name."))
    # Pre-3.0.0 signature: closeness(graph, vids, mode, weights, normalized, cutoff)
    .old_signature <- function(mode, weights, normalized, cutoff, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn closeness}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn closeness}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(mode)) base::c(mode = "mode"),
        if (!base::missing(weights)) base::c(weights = "weights"),
        if (!base::missing(normalized)) base::c(normalized = "normalized"),
        if (!base::missing(cutoff)) base::c(cutoff = "cutoff")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(mode)) "mode",
      if (!base::missing(weights)) "weights",
      if (!base::missing(normalized)) "normalized",
      if (!base::missing(cutoff)) "cutoff"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("mode", "weights", "normalized", "cutoff")[base::pmatch(.arg_tags, base::c("mode", "weights", "normalized", "cutoff"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `closeness()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  closeness(", base::paste(base::c("graph", "vertices", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    closeness(", base::paste(base::c("graph", "vertices", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  if (is.null(vertices)) {
    vertices <- V(graph)
  }

  closeness_cutoff_impl(
    graph = graph,
    vids = vertices,
    mode = mode,
    weights = weights,
    normalized = normalized,
    cutoff = cutoff
  )$res
}

#' @rdname arpack
#' @family arpack
#' @export
arpack_defaults <- function() {
  list(
    bmat = "I",
    n = 0,
    which = "XX",
    nev = 1,
    tol = 0.0,
    ncv = 3,
    ldv = 0,
    ishift = 1,
    maxiter = 3000,
    nb = 1,
    mode = 1,
    start = 0,
    sigma = 0.0,
    sigmai = 0.0
  )
}

#' ARPACK eigenvector calculation
#'
#' Interface to the ARPACK library for calculating eigenvectors of sparse
#' matrices
#'
#' @details
#' ARPACK is a library for solving large scale eigenvalue problems.  The
#' package is designed to compute a few eigenvalues and corresponding
#' eigenvectors of a general \eqn{n} by \eqn{n} matrix \eqn{A}. It is most
#' appropriate for large sparse or structured matrices \eqn{A} where structured
#' means that a matrix-vector product `w <- Av` requires order \eqn{n}
#' rather than the usual order \eqn{n^2} floating point operations.
#'
#' This function is an interface to ARPACK. igraph does not contain all ARPACK
#' routines, only the ones dealing with symmetric and non-symmetric eigenvalue
#' problems using double precision real numbers.
#'
#' The eigenvalue calculation in ARPACK (in the simplest case) involves the
#' calculation of the \eqn{Av} product where \eqn{A} is the matrix we work with
#' and \eqn{v} is an arbitrary vector. The function supplied in the `fun`
#' argument is expected to perform this product. If the product can be done
#' efficiently, e.g. if the matrix is sparse, then `arpack()` is usually
#' able to calculate the eigenvalues very quickly.
#'
#' @details
#' The `options` argument specifies what kind of calculation to perform.
#' It is a list with the following members, they correspond directly to ARPACK
#' parameters. On input it has the following fields:
#'   \describe{
#'     \item{bmat}{
#'       Character constant, possible values:
#'       \sQuote{`I`}, standard eigenvalue problem, \eqn{Ax=\lambda x}{A*x=lambda*x}; and
#'       \sQuote{`G`}, generalized eigenvalue problem, \eqn{Ax=\lambda B x}{A*x=lambda B*x}.
#'       Currently only \sQuote{`I`} is supported.
#'     }
#'     \item{n}{
#'       Numeric scalar. The dimension of the eigenproblem.
#'       You only need to set this if you call [arpack()] directly.
#'       (I.e. not needed for [eigen_centrality()], [page_rank()], etc.)
#'     }
#'     \item{which}{
#'       Specify which eigenvalues/vectors to compute,
#'       character constant with exactly two characters.
#'       Possible values for symmetric input matrices:
#'         \describe{
#'           \item{"LA"}{
#'             Compute `nev` largest (algebraic) eigenvalues.
#'           }
#'           \item{"SA"}{
#'             Compute `nev` smallest (algebraic) eigenvalues.
#'           }
#'           \item{"LM"}{
#'             Compute `nev` largest (in magnitude) eigenvalues.
#'           }
#'           \item{"SM"}{
#'             Compute `nev` smallest (in magnitude) eigenvalues.
#'           }
#'           \item{"BE"}{
#'             Compute `nev` eigenvalues, half from each end of the spectrum.
#'             When `nev` is odd, compute one more from the high end than from the low end.
#'           }
#'         }
#'       Possible values for non-symmetric input matrices:
#'         \describe{
#'           \item{"LM"}{
#'             Compute `nev` eigenvalues of largest magnitude.
#'           }
#'           \item{"SM"}{
#'             Compute `nev` eigenvalues of smallest magnitude.
#'           }
#'           \item{"LR"}{
#'             Compute `nev` eigenvalues of largest real part.
#'           }
#'           \item{"SR"}{
#'             Compute `nev` eigenvalues of smallest real part.
#'           }
#'           \item{"LI"}{
#'             Compute `nev` eigenvalues of largest imaginary part.
#'           }
#'           \item{"SI"}{
#'             Compute `nev` eigenvalues of smallest imaginary part.
#'           }
#'         }
#'       This parameter is sometimes overwritten by the various functions,
#'       e.g. [page_rank()] always sets \sQuote{`LM`}.
#'     }
#'     \item{nev}{
#'       Numeric scalar. The number of eigenvalues to be computed.
#'     }
#'     \item{tol}{
#'       Numeric scalar. Stopping criterion:
#'       the relative accuracy of the Ritz value is considered acceptable
#'       if its error is less than `tol` times its estimated value.
#'       If this is set to zero then machine precision is used.
#'     }
#'     \item{ncv}{
#'       Number of Lanczos vectors to be generated.
#'     }
#'     \item{ldv}{
#'       Numberic scalar. It should be set to zero in the current implementation.
#'     }
#'     \item{ishift}{
#'       Either zero or one.
#'       If zero then the shifts are provided by the user via reverse communication.
#'       If one then exact shifts with respect to the reduced tridiagonal matrix \eqn{T}.
#'       Please always set this to one.
#'     }
#'     \item{maxiter}{
#'       Maximum number of Arnoldi update iterations allowed.
#'     }
#'     \item{nb}{
#'       Blocksize to be used in the recurrence. Please always leave this on the default value, one.
#'     }
#'     \item{mode}{
#'       The type of the eigenproblem to be solved.  Possible values if the input matrix is symmetric:
#'         \describe{
#'           \item{1}{
#'             \eqn{Ax=\lambda x}{A*x=lambda*x}, \eqn{A} is symmetric.
#'           }
#'           \item{2}{
#'             \eqn{Ax=\lambda Mx}{A*x=lambda*M*x}, \eqn{A} is symmetric, \eqn{M} is symmetric positive definite.
#'           }
#'           \item{3}{
#'             \eqn{Kx=\lambda Mx}{K*x=lambda*M*x}, \eqn{K} is symmetric, \eqn{M} is symmetric positive semi-definite.
#'           }
#'           \item{4}{
#'             \eqn{Kx=\lambda KGx}{K*x=lambda*KG*x}, \eqn{K} is symmetric positive semi-definite, \eqn{KG} is symmetric indefinite.
#'           }
#'           \item{5}{
#'             \eqn{Ax=\lambda Mx}{A*x=lambda*M*x}, \eqn{A} is symmetric, \eqn{M} is symmetric positive semi-definite. (Cayley transformed mode.)
#'           }
#'         }
#'       Please note that only `mode==1` was tested and other values might not work properly.
#'       Possible values if the input matrix is not symmetric:
#'         \describe{
#'           \item{1}{
#'             \eqn{Ax=\lambda x}{A*x=lambda*x}.
#'           }
#'           \item{2}{
#'             \eqn{Ax=\lambda Mx}{A*x=lambda*M*x}, \eqn{M} is symmetric positive definite.
#'           }
#'           \item{3}{
#'             \eqn{Ax=\lambda Mx}{A*x=lambda*M*x}, \eqn{M} is symmetric semi-definite.
#'           }
#'           \item{4}{
#'             \eqn{Ax=\lambda Mx}{A*x=lambda*M*x}, \eqn{M} is symmetric semi-definite.
#'           }
#'         }
#'         Please note that only `mode==1` was tested and other values might not work properly.
#'     }
#'     \item{start}{
#'       Not used currently. Later it be used to set a starting vector.
#'     }
#'     \item{sigma}{
#'       Not used currently.
#'     }
#'     \item{sigmai}{
#'       Not use currently.
#'     }
#'   }
#'
#' @details:
#'   On output the following additional fields are added:
#'
#'   \describe{
#'     \item{info}{
#'       Error flag of ARPACK. Possible values:
#'         \describe{
#'           \item{0}{
#'             Normal exit.
#'           }
#'           \item{1}{
#'             Maximum number of iterations taken.
#'           }
#'           \item{3}{
#'             No shifts could be applied during a cycle
#'             of the implicitly restarted Arnoldi iteration.
#'             One possibility is to increase the size of `ncv` relative to `nev`.
#'           }
#'         }
#'       ARPACK can return more error conditions than these,
#'       but they are converted to regular igraph errors.
#'     }
#'     \item{iter}{
#'       Number of Arnoldi iterations taken.
#'     }
#'     \item{nconv}{
#'       Number of \dQuote{converged} Ritz values.
#'       This represents the number of Ritz values that satisfy the convergence critetion.
#'     }
#'     \item{numop}{
#'       Total number of matrix-vector multiplications.
#'     }
#'     \item{numopb}{
#'       Not used currently.
#'     }
#'     \item{numreo}{
#'       Total number of steps of re-orthogonalization.
#'     }
#'   }
#'
#' Please see the ARPACK documentation for additional details.
#'
#' @aliases arpack arpack-options arpack.unpack.complex
#' @aliases arpack_defaults
#' @param func The function to perform the matrix-vector multiplication. ARPACK
#'   requires to perform these by the user. The function gets the vector \eqn{x}
#'   as the first argument, and it should return \eqn{Ax}, where \eqn{A} is the
#'   \dQuote{input matrix}. (The input matrix is never given explicitly.) The
#'   second argument is `extra`.
#' @param extra Extra argument to supply to `func`.
#' @param sym Logical, whether the input matrix is symmetric. Always
#'   supply `TRUE` here if it is, since it can speed up the computation.
#' @param options Options to ARPACK, a named list to overwrite some of the
#'   default option values. See details below.
#' @param env The environment in which `func` will be evaluated.
#' @param complex Whether to convert the eigenvectors returned by ARPACK into R
#'   complex vectors. By default this is not done for symmetric problems (these
#'   only have real eigenvectors/values), but only non-symmetric ones. If you
#'   have a non-symmetric problem, but you're sure that the results will be real,
#'   then supply `FALSE` here.
#' @return A named list with the following members:
#'   \describe{
#'     \item{values}{
#'       Numeric vector, the desired eigenvalues.
#'     }
#'     \item{vectors}{
#'       Numeric matrix, the desired eigenvectors as columns.
#'       If `complex=TRUE` (the default for non-symmetric problems), then the matrix is complex.
#'     }
#'     \item{options}{
#'       A named list with the supplied `options`
#'       and some information about the performed calculation,
#'       including an ARPACK exit code.
#'       See the details above.
#'     }
#'   }
#' @author Rich Lehoucq, Kristi Maschhoff, Danny Sorensen, Chao Yang for
#' ARPACK, Gabor Csardi \email{csardi.gabor@@gmail.com} for the R interface.
#' @seealso [eigen_centrality()], [page_rank()],
#' [hub_score()], [cluster_leading_eigen()] are some of the
#' functions in igraph that use ARPACK.
#' @references D.C. Sorensen, Implicit Application of Polynomial Filters in a
#' k-Step Arnoldi Method. *SIAM J. Matr. Anal. Apps.*, 13 (1992), pp
#' 357-385.
#'
#' R.B. Lehoucq, Analysis and Implementation of an Implicitly Restarted Arnoldi
#' Iteration. *Rice University Technical Report* TR95-13, Department of
#' Computational and Applied Mathematics.
#'
#' B.N. Parlett & Y. Saad, Complex Shift and Invert Strategies for Real
#' Matrices. *Linear Algebra and its Applications*, vol 88/89, pp 575-595,
#' (1987).
#' @keywords graphs
#' @examples
#'
#' # Identity matrix
#' f <- function(x, extra = NULL) x
#' arpack(f, options = list(n = 10, nev = 2, ncv = 4), sym = TRUE)
#'
#' # Graph laplacian of a star graph (undirected), n>=2
#' # Note that this is a linear operation
#' f <- function(x, extra = NULL) {
#'   y <- x
#'   y[1] <- (length(x) - 1) * x[1] - sum(x[-1])
#'   for (i in 2:length(x)) {
#'     y[i] <- x[i] - x[1]
#'   }
#'   y
#' }
#'
#' arpack(f, options = list(n = 10, nev = 1, ncv = 3), sym = TRUE)
#'
#' # double check
#' eigen(laplacian_matrix(make_star(10, mode = "undirected")))
#'
#' ## First three eigenvalues of the adjacency matrix of a graph
#' ## We need the 'Matrix' package for this
#' @examplesIf rlang::is_installed("Matrix")
#' library("Matrix")
#' set.seed(42)
#' g <- sample_gnp(1000, 5 / 1000)
#' M <- as_adjacency_matrix(g, sparse = TRUE)
#' f2 <- function(x, extra = NULL) {
#'   cat(".")
#'   as.vector(M %*% x)
#' }
#' baev <- arpack(
#'   f2,
#'   sym = TRUE,
#'   options = list(
#'     n = vcount(g),
#'     nev = 3,
#'     ncv = 8,
#'     which = "LM",
#'     maxiter = 2000
#'   )
#' )
#' @family arpack
#' @export
arpack <- function(
  func,
  extra = NULL,
  sym = FALSE,
  options = arpack_defaults(),
  env = parent.frame(),
  complex = !sym
) {
  if (is.function(options)) {
    lifecycle::deprecate_stop(
      "1.6.0",
      "arpack(options = 'must be a list')",
      details = c(
        "`arpack_defaults()` is now a function, use `options = arpack_defaults()` instead of `options = arpack_defaults`."
      )
    )
  }

  if (!is.list(options) || !rlang::is_named2(options)) {
    cli::cli_abort("{.arg options} must be a named list")
  }

  defaults <- arpack_defaults()
  if (!all(names(options) %in% names(defaults))) {
    unknown_options <- setdiff(names(options), names(defaults))
    cli::cli_abort(
      "Can't use unkown ARPACK {cli::qty(unknown_options)} option{?s}:
      {toString(unknown_options)}"
    )
  }

  options <- modify_list(defaults, options)

  if (sym && complex) {
    complex <- FALSE
    cli::cli_warn("Symmetric matrix, setting {.arg complex} to {.code FALSE}.")
  }

  on.exit(.Call(Rx_igraph_finalizer))
  res <- .Call(Rx_igraph_arpack, func, extra, options, env, sym)

  if (complex) {
    rew <- arpack.unpack.complex(
      res$vectors,
      res$values,
      min(res$options$nev, res$options$nconv)
    )
    res$vectors <- rew$vectors
    res$values <- rew$values

    res$values <- apply(res$values, 1, function(x) x[1] + x[2] * 1i)
    dim(res$vectors) <- c(nrow(res$vectors) * 2, ncol(res$vectors) / 2)
    res$vectors <- apply(res$vectors, 2, function(x) {
      l <- length(x) / 2
      x[1:l] + x[(l + 1):length(x)] * 1i
    })
  } else {
    if (is.matrix(res$values)) {
      if (!all(res$values[, 2] == 0)) {
        cli::cli_warn("Dropping imaginary parts of eigenvalues.")
      }
      res$values <- res$values[, 1]
    }
    res$vectors <- res$vectors[, seq_along(res$values)]
  }

  res
}

arpack.unpack.complex <- function(vectors, values, nev) {
  # Argument checks
  vectors[] <- as.numeric(vectors)
  values[] <- as.numeric(values)
  nev <- as.numeric(nev)

  on.exit(.Call(Rx_igraph_finalizer))
  # Function call
  res <- .Call(Rx_igraph_arpack_unpack_complex, vectors, values, nev)

  res
}


#' Find subgraph centrality scores of network positions
#'
#' Subgraph centrality of a vertex measures the number of subgraphs a vertex
#' participates in, weighting them according to their size.
#'
#' The subgraph centrality of a vertex is defined as the number of closed walks
#' originating at the vertex, where longer walks are downweighted by the
#' factorial of their length.
#'
#' Currently the calculation is performed by explicitly calculating all
#' eigenvalues and eigenvectors of the adjacency matrix of the graph. This
#' effectively means that the measure can only be calculated for small graphs.
#'
#' @param graph The input graph. It will be treated as undirected.
#' @inheritParams rlang::args_dots_empty
#' @param weights Numeric vector giving edge weights, `NULL` or `NA`.
#'   The default, `NA`, ignores edge weights, unlike in most other functions.
#'   If it is `NULL` and the graph has a `weight` edge attribute, then that
#'   attribute is used.
#'   With weights, the calculation uses the weighted adjacency matrix, so each
#'   closed walk counts with the product of the weights of its edges.
#'   The vertex ranking is not invariant to scaling the weights.
#' @param diag Logical, whether to include the diagonal of the adjacency
#'   matrix in the analysis. Giving `FALSE` here effectively eliminates the
#'   loops edges from the graph before the calculation. With `TRUE`, a loop
#'   counts twice on the diagonal, as in [as_adjacency_matrix()].
#' @return A numeric vector, the subgraph centrality scores of the vertices.
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com} based on the Matlab
#' code by Ernesto Estrada
#' @seealso [eigen_centrality()], [page_rank()]
#' @references Ernesto Estrada, Juan A. Rodriguez-Velazquez: Subgraph
#' centrality in Complex Networks. *Physical Review E* 71, 056103 (2005).
#' @family centrality
#' @export
#' @keywords graphs
#' @examples
#'
#' g <- sample_pa(100, m = 4, dir = FALSE)
#' sc <- subgraph_centrality(g)
#' cor(degree(g), sc)
#'
subgraph_centrality <- function(
  graph,
  ...,
  weights = NA,
  diag = FALSE
) {
  # BEGIN GENERATED ARG_HANDLE: subgraph_centrality, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: subgraph_centrality(graph, diag)
    .old_signature <- function(diag, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn subgraph_centrality}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn subgraph_centrality}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(diag)) base::c(diag = "diag")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(diag)) "diag"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("diag")[base::pmatch(.arg_tags, base::c("diag"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `subgraph_centrality()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  subgraph_centrality(", base::paste(base::c("graph", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    subgraph_centrality(", base::paste(base::c("graph", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  ensure_igraph(graph)
  # eigen() rejects the 0 x 0 adjacency matrix of the null graph
  if (vcount(graph) == 0) {
    return(numeric())
  }

  # A loop of an undirected graph counts twice, as in as_adjacency_matrix()
  A <- as_adjacency_matrix(graph, weights = weights, loops = "twice")
  if (!diag) {
    diag(A) <- 0
  }
  # Ignore edge directions in directed graphs
  if (is_directed(graph)) {
    A <- A + Matrix::t(A)
  }
  # This calls lapack and creates a dense matrix, but accepts the sparse matrix A
  # We can choose to convert A to a dense matrix right away, but it doesn't matter
  eig <- eigen(A, symmetric = TRUE)
  res <- as.vector(eig$vectors^2 %*% exp(eig$values))
  if (igraph_opt("add.vertex.names") && is_named(graph)) {
    names(res) <- vertex_attr(graph, "name")
  }
  res
}


#' Eigenvalues and eigenvectors of the adjacency matrix of a graph
#'
#' Calculate selected eigenvalues and eigenvectors of a (supposedly sparse)
#' graph.
#'
#' The `which` argument is a list and it specifies which eigenvalues and
#' corresponding eigenvectors to calculate: There are eight options:
#' \enumerate{ \item Eigenvalues with the largest magnitude. Set `pos` to
#' `LM`, and `howmany` to the number of eigenvalues you want.  \item
#' Eigenvalues with the smallest magnitude. Set `pos` to `SM` and
#' `howmany` to the number of eigenvalues you want.  \item Largest
#' eigenvalues. Set `pos` to `LA` and `howmany` to the number of
#' eigenvalues you want.  \item Smallest eigenvalues. Set `pos` to
#' `SA` and `howmany` to the number of eigenvalues you want.  \item
#' Eigenvalues from both ends of the spectrum. Set `pos` to `BE` and
#' `howmany` to the number of eigenvalues you want. If `howmany` is
#' odd, then one more eigenvalue is returned from the larger end.  \item
#' Selected eigenvalues. This is not (yet) implemented currently.  \item
#' Eigenvalues in an interval. This is not (yet) implemented.  \item All
#' eigenvalues. This is not implemented yet. The standard `eigen` function
#' does a better job at this, anyway.  }
#'
#' Note that ARPACK might be unstable for graphs with multiple components, e.g.
#' graphs with isolate vertices.
#'
#' @aliases spectrum igraph.eigen.default
#' @param graph The input graph, can be directed or undirected.
#' @param algorithm The algorithm to use. Currently only `arpack` is
#'   implemented, which uses the ARPACK solver. See also [arpack()].
#' @param which A list to specify which eigenvalues and eigenvectors to
#'   calculate. By default the leading (i.e. largest magnitude) eigenvalue and
#'   the corresponding eigenvector is calculated.
#' @param options Options for the ARPACK solver. See
#'   [arpack_defaults()].
#' @return Depends on the algorithm used.
#'
#'   For `arpack` a list with three entries is returned:
#'   \describe{
#'     \item{options}{
#'       See the return value for `arpack()` for a complete description.
#'     }
#'     \item{values}{
#'       Numeric vector, the eigenvalues.
#'     }
#'     \item{vectors}{
#'       Numeric matrix, with the eigenvectors as columns.
#'     }
#'   }
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @seealso [as_adjacency_matrix()] to create a (sparse) adjacency matrix.
#' @keywords graphs
#' @examples
#'
#' ## Small example graph, leading eigenvector by default
#' kite <- make_graph("Krackhardt_kite")
#' spectrum(kite)[c("values", "vectors")]
#'
#' ## Double check
#' eigen(as_adjacency_matrix(kite, sparse = FALSE))$vectors[, 1]
#'
#' ## Should be the same as 'eigen_centrality' (but rescaled)
#' cor(eigen_centrality(kite)$vector, spectrum(kite)$vectors)
#'
#' ## Smallest eigenvalues
#' spectrum(kite, which = list(pos = "SM", howmany = 2))$values
#'
#' @family centrality
#' @export
spectrum <- function(
  graph,
  algorithm = c(
    "arpack",
    "auto",
    "lapack",
    "comp_auto",
    "comp_lapack",
    "comp_arpack"
  ),
  which = list(),
  options = arpack_defaults()
) {
  if (is.function(options)) {
    lifecycle::deprecate_stop(
      "1.6.0",
      "spectrum(options = 'must be a list')",
      details = c(
        "`arpack_defaults()` is now a function, use `options = arpack_defaults()` instead of `options = arpack_defaults`."
      )
    )
  }

  eigen_adjacency_impl(
    graph = graph,
    algorithm = algorithm,
    which = which,
    options = options
  )
}

eigen_defaults <- function() {
  list(
    pos = "LM",
    howmany = 1L,
    il = -1L,
    iu = -1L,
    vl = -Inf,
    vu = Inf,
    vestimate = 0L,
    balance = "none"
  )
}

#' Eigenvector centrality of vertices
#'
#' Eigenvector centrality measures the importance of a vertex based on the
#' importance of its neighbors: the score of each vertex is proportional to the
#' sum of the scores of its neighbors.
#'
#' Connections to high-scoring vertices contribute more to the score of a vertex
#' than connections to low-scoring ones. Vertices thus tend to have high scores
#' when they are connected to many vertices which are, in turn, connected to many
#' others, as in large cliques and other dense parts of the graph.
#'
#' The centralities \eqn{c_i} satisfy
#' \deqn{\lambda c_j = \sum_i w_{ij} c_i,}{lambda c_j = sum_i w_ij c_i,}
#' where \eqn{w_{ij}}{w_ij} is the total weight of the edges from vertex \eqn{i}
#' to vertex \eqn{j}, or the number of these edges if the graph is not weighted.
#' In other words, they form an eigenvector of the adjacency matrix. The one that
#' belongs to the largest eigenvalue \eqn{\lambda} is used, as it is guaranteed to
#' have no negative elements when the weights are not negative. The scores are
#' scaled so that the largest one is 1.
#'
#' In undirected graphs, self-loops are counted *twice* in the adjacency matrix,
#' as each has *two* endpoints connected to the same vertex. In directed graphs,
#' they are counted once.
#'
#' With `mode = "out"`, the left eigenvector of the adjacency matrix is
#' calculated, as in the formula above. `mode = "in"` uses the right
#' eigenvector instead.
#'
#' Eigenvector centrality is meaningful only for (strongly) connected graphs.
#' Undirected graphs that are not connected should be decomposed into connected
#' components, and the eigenvector centrality calculated for each separately.
#' This function does not directly verify that the graph is connected. If it is
#' not, in the undirected case the scores of all but one component will typically
#' be zeros. A warning is given when some scores are nearly zero.
#'
#' When working with directed graphs, consider [hits_scores()] as well. Hub
#' and authority scores are different measures, based on similar ideas, and are
#' often a better choice for directed graphs, which are frequently not strongly
#' connected.
#'
#' The adjacency matrix of a directed acyclic graph or of a graph without edges
#' has no positive eigenvalues, therefore eigenvector centrality is not
#' meaningful for these graphs. igraph gives a warning and returns an eigenvalue
#' of zero in such cases. In a graph without edges, all scores will be 1. In a
#' directed acyclic graph, the scores will be 1 for vertices without outgoing
#' edges (`mode = "out"`) or without incoming edges (`mode = "in"`), and 0
#' for the others.
#'
#' Eigenvector centrality was developed for non-negative edge weights. The
#' calculation is carried out with negative weights as well, but a warning is
#' given, and some scores may be negative.
#'
#' @param graph Graph to be analyzed.
#' @inheritParams rlang::args_dots_empty
#' @param mode Character string, how to treat edge directions in directed
#'   graphs. `"out"` follows them: the centrality of a vertex is proportional
#'   to the sum of centralities of vertices pointing to it. `"all"` ignores
#'   them. `"in"` reverses them. It is ignored for undirected graphs.
#'   The default `"all"` is the behavior of the earlier default
#'   `directed = FALSE`; for directed graphs it will change to `"out"` in a
#'   later release, and relying on it gives a soft deprecation warning.
#' @param directed `r lifecycle::badge("deprecated")` Use `mode` instead:
#'   `directed = TRUE` is `mode = "out"`, `directed = FALSE` is `mode = "all"`.
#' @param scale `r lifecycle::badge("defunct")` Passing it is an error.
#' Normalization always takes place.
#' @param weights A numerical vector or `NULL`. This argument can be used
#'   to give edge weights for calculating the weighted eigenvector centrality of
#'   vertices. If this is `NULL` and the graph has a `weight` edge
#'   attribute then that is used. If `weights` is a numerical vector then it is
#'   used, even if the graph has a `weight` edge attribute. If this is
#'   `NA`, then no edge weights are used (even if the graph has a
#'   `weight` edge attribute). Note that if there are negative edge weights
#'   and the direction of the edges is considered, then the eigenvector might be
#'   complex. In this case only the real part is reported.
#'   This function interprets weights as connection strength. Higher
#'   weights spread the centrality better.
#' @param options A named list, to override some ARPACK options. See
#'   [arpack()] for details. `NULL` means [arpack_defaults()].
#' @return A named list with components:
#'   \describe{
#'     \item{vector}{
#'       A numeric vector containing the centrality scores, scaled so that the largest
#'       one is 1.
#'     }
#'     \item{value}{
#'       The eigenvalue that belongs to the centrality scores.
#'     }
#'     \item{options}{
#'       A named list, information about the underlying ARPACK computation. See [arpack()] for the details.
#'     }
#'   }
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com} and Carter T. Butts
#' (<https://www.faculty.uci.edu/profile/?facultyId=5057>) for the
#' manual page.
#' @references Bonacich, P.  (1987).  Power and Centrality: A Family of
#' Measures. *American Journal of Sociology*, 92, 1170-1182.
#' @keywords graphs
#' @examples
#'
#' karate <- make_graph("Zachary")
#' ec <- eigen_centrality(karate)
#' ec$value
#' plot(karate, vertex.size = 25 * ec$vector)
#'
#' # Compare incoming and outgoing directions
#' g <- make_graph(~ A -+ B -+ C -+ A, A -+ C, B -+ D -+ A, D -+ C)
#' eigen_centrality(g, mode = "out")$vector
#' eigen_centrality(g, mode = "in")$vector
#' @family centrality
#' @export
eigen_centrality <- function(
  graph,
  ...,
  mode = c("all", "out", "in", "total"),
  weights = NULL,
  options = NULL,
  directed = deprecated(),
  scale = deprecated()
) {
  # BEGIN GENERATED ARG_HANDLE: eigen_centrality, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: eigen_centrality(graph, directed, scale, weights, options)
    .old_signature <- function(directed, scale, weights, options, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn eigen_centrality}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn eigen_centrality}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(directed)) base::c(directed = "directed"),
        if (!base::missing(scale)) base::c(scale = "scale"),
        if (!base::missing(weights)) base::c(weights = "weights"),
        if (!base::missing(options)) base::c(options = "options")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(directed)) "directed",
      if (!base::missing(scale)) "scale",
      if (!base::missing(weights)) "weights",
      if (!base::missing(options)) "options"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("directed", "scale", "weights", "options")[base::pmatch(.arg_tags, base::c("directed", "scale", "weights", "options"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `eigen_centrality()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  eigen_centrality(", base::paste(base::c("graph", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    eigen_centrality(", base::paste(base::c("graph", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  if (is.null(options)) {
    options <- arpack_defaults()
  }
  if (is.function(options)) {
    lifecycle::deprecate_stop(
      "1.6.0",
      "eigen_centrality(options = 'must be a list')",
      details = c(
        "`arpack_defaults()` is now a function, use `options = arpack_defaults()` instead of `options = arpack_defaults`."
      )
    )
  }

  if (lifecycle::is_present(scale)) {
    if (isTRUE(scale)) {
      lifecycle::deprecate_stop(
        "2.1.1",
        "eigen_centrality(scale)",
        details = "eigen_centrality() will always behave as if scale=TRUE were used."
      )
    } else {
      lifecycle::deprecate_stop(
        "2.1.1",
        "eigen_centrality(scale = 'always as if TRUE')",
        details = "Normalization is always performed"
      )
    }
  }

  if (lifecycle::is_present(directed)) {
    mode <- directed_to_mode("eigen_centrality", directed, missing(mode))
  } else if (missing(mode)) {
    warn_mode_default(graph, "eigen_centrality")
  }

  eigenvector_centrality_impl(
    graph = graph,
    mode = mode,
    weights = weights,
    options = options
  )
}

#' Strength or weighted vertex degree
#'
#' Summing up the edge weights of the adjacent edges for each vertex.
#'
#'
#' @param graph The input graph.
#' @param vertices The vertices for which the strength will be calculated.
#'   The default `NULL` selects all vertices.
#' @param vids `r lifecycle::badge("deprecated")` Use `vertices` instead.
#' @inheritParams rlang::args_dots_empty
#' @param mode Character string, \dQuote{out} for out-degree, \dQuote{in} for
#'   in-degree or \dQuote{all} for the sum of the two. For undirected graphs this
#'   argument is ignored.
#' @inheritParams degree
#' @param weights Weight vector. If the graph has a `weight` edge
#'   attribute, then this is used by default. If the graph does not have a
#'   `weight` edge attribute and this argument is `NULL`, then a
#'   [degree()] is called. If this is `NA`, then no edge weights are used
#'   (even if the graph has a `weight` edge attribute).
#' @return A numeric vector giving the strength of the vertices.
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @seealso [degree()] for the unweighted version.
#' @references Alain Barrat, Marc Barthelemy, Romualdo Pastor-Satorras,
#' Alessandro Vespignani: The architecture of complex weighted networks, Proc.
#' Natl. Acad. Sci. USA 101, 3747 (2004)
#' @keywords graphs
#' @examples
#'
#' g <- make_star(10, mode = "in")
#' E(g)$weight <- seq(ecount(g))
#' strength(g, mode = "all")
#' strength(g, mode = "out")
#' strength(g, mode = "in")
#'
#' # No weights
#' g <- make_ring(10)
#' strength(g, mode = "all")
#' @family centrality
#' @export
strength <- function(
  graph,
  vertices = NULL,
  ...,
  mode = c("all", "out", "in", "total"),
  loops = TRUE,
  weights = NULL,
  vids = deprecated()
) {
  # BEGIN GENERATED ARG_HANDLE: strength, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (!base::missing(vids)) {
    # Pre-3.0.0 signature: strength(graph, vids, mode, loops, weights)
    .legacy_signature <- function(graph, vids, mode, loops, weights, ...) {
      base::list(env = base::environment(), n_extra = ...length(), extra = base::as.character(base::names(base::substitute(...()))), recovered = base::c(
        if (!base::missing(graph)) base::c(graph = "graph"),
        if (!base::missing(vids)) base::c(vertices = "vids"),
        if (!base::missing(mode)) base::c(mode = "mode"),
        if (!base::missing(loops)) base::c(loops = "loops"),
        if (!base::missing(weights)) base::c(weights = "weights")
      ))
    }
    .arg_call <- base::sys.call()
    .arg_call[[1L]] <- .legacy_signature
    .arg_handle <- base::eval(.arg_call, base::parent.frame())
    .arg_extra <- .arg_handle$extra
    if (.arg_handle$n_extra > base::sum(base::nzchar(.arg_extra))) cli::cli_abort("Too many arguments passed to {.fn strength}.")
    .arg_explicit <- base::c("graph", "vertices", "mode", "loops", "weights", "vids")[base::pmatch(.arg_extra, base::c("graph", "vertices", "mode", "loops", "weights", "vids"), duplicates.ok = TRUE)]
    if (base::anyNA(.arg_explicit)) cli::cli_abort("Unexpected argument passed to {.fn strength}: {.arg {(.arg_extra[base::is.na(.arg_explicit)])}}.")
    .arg_recovered <- .arg_handle$recovered
    .arg_names <- base::names(.arg_recovered)
    .arg_conflict <- base::intersect(.arg_names, .arg_explicit)
    if (base::length(.arg_conflict) > 0L) {
      .arg_conflict <- .arg_conflict[[1L]]
      .arg_via <- .arg_recovered[[.arg_conflict]]
      cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn strength} was supplied more than once.", i = if (base::is.element(.arg_via, base::names(.arg_call))) "It was also supplied via its legacy name {.arg {(.arg_via)}}." else "It was also passed by position, as {.arg {(.arg_via)}} of the old signature."))
    }
    for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
    if (!base::missing(vids)) lifecycle::deprecate_soft("3.0.0", "strength(vids = )", "strength(vertices = )")
    .arg_tail <- .arg_recovered[base::is.element(.arg_recovered, base::c("mode", "loops", "weights"))]
    .arg_tail <- .arg_tail[!base::is.element(.arg_tail, base::names(.arg_call)) | base::names(.arg_tail) != .arg_tail]
    if (base::length(.arg_tail) > 0L) {
      .arg_shown <- base::ifelse(base::is.element(.arg_tail, base::names(.arg_call)), base::paste0(.arg_tail, " = "), .arg_tail)
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `strength()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  strength(", base::paste(base::c("graph", "vertices", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    strength(", base::paste(base::c("graph", "vertices", base::paste0(base::names(.arg_tail), " = ")), collapse = ", "), ")")
        )
      )
    }
  } else if (...length() > 0L) {
    .arg_forbidden <- base::intersect(base::names(base::sys.call()), base::c("v"))
    if (base::length(.arg_forbidden) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_forbidden)}} matches multiple formal arguments of {.fn strength}.", i = "Spell out the full argument name."))
    # Pre-3.0.0 signature: strength(graph, vids, mode, loops, weights)
    .old_signature <- function(mode, loops, weights, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn strength}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn strength}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(mode)) base::c(mode = "mode"),
        if (!base::missing(loops)) base::c(loops = "loops"),
        if (!base::missing(weights)) base::c(weights = "weights")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(mode)) "mode",
      if (!base::missing(loops)) "loops",
      if (!base::missing(weights)) "weights"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("mode", "loops", "weights")[base::pmatch(.arg_tags, base::c("mode", "loops", "weights"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `strength()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  strength(", base::paste(base::c("graph", "vertices", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    strength(", base::paste(base::c("graph", "vertices", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  if (missing(mode)) {
    warn_mode_default(graph, "strength")
  }

  if (is.null(vertices)) {
    vertices <- V(graph)
  }

  strength_impl(
    graph = graph,
    vids = vertices,
    mode = mode,
    loops = loops,
    weights = weights
  )
}


#' Graph diversity
#'
#' Calculates a measure of diversity for all vertices.
#'
#' The diversity of a vertex is defined as the (scaled) Shannon entropy of the
#' weights of its incident edges:
#' \deqn{D(i)=\frac{H(i)}{\log k_i}}{D(i)=H(i)/log(k[i])}
#' and
#' \deqn{H(i)=-\sum_{j=1}^{k_i} p_{ij}\log p_{ij},}{H(i) =
#'   -sum(p[i,j] log(p[i,j]), j=1..k[i]),} where
#' \deqn{p_{ij}=\frac{w_{ij}}{\sum_{l=1}^{k_i}}V_{il},}{p[i,j] = w[i,j] /
#' sum(w[i,l], l=1..k[i]),} and \eqn{k_i}{k[i]} is the (total) degree of vertex
#' \eqn{i}, \eqn{w_{ij}}{w[i,j]} is the weight of the edge(s) between vertices
#' \eqn{i} and \eqn{j}.
#'
#' For vertices with degree less than two the function returns `NaN`.
#'
#' @param graph The input graph. Edge directions are ignored.
#' @inheritParams rlang::args_dots_empty
#' @param weights `NULL`, or the vector of edge weights to use for the
#'   computation. If `NULL`, then the \sQuote{weight} attibute is used. Note
#'   that this measure is not defined for unweighted graphs.
#'   Unlike in most other functions, `NA` is an error, and so is `NULL` for a
#'   graph without a `weight` edge attribute.
#' @param vertices The vertex IDs for which to calculate the measure.
#'   The default `NULL` selects all vertices.
#' @return A numeric vector, its length is the number of vertices.
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @references Nathan Eagle, Michael Macy and Rob Claxton: Network Diversity
#' and Economic Development, *Science* **328**, 1029--1031, 2010.
#' @keywords graphs
#' @examples
#'
#' g1 <- sample_gnp(20, 2 / 20)
#' g2 <- sample_gnp(20, 2 / 20)
#' g3 <- sample_gnp(20, 5 / 20)
#' E(g1)$weight <- 1
#' E(g2)$weight <- runif(ecount(g2))
#' E(g3)$weight <- runif(ecount(g3))
#' diversity(g1)
#' diversity(g2)
#' diversity(g3)
#' @family centrality
#' @export
diversity <- function(
  graph,
  ...,
  weights = NULL,
  vertices = NULL
) {
  # BEGIN GENERATED ARG_HANDLE: diversity, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: diversity(graph, weights, vids)
    .old_signature <- function(weights, vids, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn diversity}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn diversity}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(weights)) base::c(weights = "weights"),
        if (!base::missing(vids)) base::c(vertices = "vids")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(weights)) "weights"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      .arg_conflict <- base::intersect(.arg_names, base::c(
        if (!base::missing(vertices)) "vertices"
      ))
      if (base::length(.arg_conflict) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn diversity} was supplied more than once.", i = "Pass it exactly once, by its new name {.arg {(.arg_conflict)}}."))
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("weights", "vids")[base::pmatch(.arg_tags, base::c("weights", "vids"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `diversity()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  diversity(", base::paste(base::c("graph", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    diversity(", base::paste(base::c("graph", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  if (is.null(vertices)) {
    vertices <- V(graph)
  }

  diversity_impl(
    graph = graph,
    weights = weights,
    vids = vertices
  )
}


#' Kleinberg's hub and authority centrality scores.
#'
#' The hub scores of the vertices are defined as the principal eigenvector
#' of \eqn{A A^T}{A*t(A)}, where \eqn{A} is the adjacency matrix of the
#' graph.
#'
#' Similarly, the authority scores of the vertices are defined as the principal
#' eigenvector of \eqn{A^T A}{t(A)*A}, where \eqn{A} is the adjacency matrix of
#' the graph.
#'
#' For undirected matrices the adjacency matrix is symmetric and the hub
#' scores are the same as authority scores.
#'
#' @param graph The input graph.
#' @param normalized `r lifecycle::badge("superseded")` Logical, whether to scale
#'   the result to have a maximum score of one, which the C core now always does.
#'   With `FALSE`, the result vector is rescaled to unit length in the Euclidean norm,
#'   except for graphs without (nonzero) edges, where all scores stay one.
#' @param weights Optional positive weight vector for calculating weighted
#'   scores. If the graph has a `weight` edge attribute, then this is used
#'   by default. Pass `NA` to ignore the weight attribute. This function
#'   interprets edge weights as connection strengths. The weights of parallel
#'   edges are effectively added up.
#' @param options A named list, to override some ARPACK options. See
#'   [arpack()] for details. The default `NULL` uses [arpack_defaults()].
#' @param scale `r lifecycle::badge("deprecated")` Use `normalized` instead.
#' @inheritParams rlang::args_dots_empty
#' @return A named list with members:
#'   \describe{
#'     \item{hub}{
#'       The hub score of the vertices.
#'     }
#'     \item{authority}{
#'       The authority score of the vertices.
#'     }
#'     \item{value}{
#'       The corresponding eigenvalue of the calculated principal eigenvector.
#'     }
#'     \item{options}{
#'       Some information about the ARPACK computation, it has the same members as the `options` member returned by [arpack()], see that for documentation.
#'     }
#'   }
#' @seealso [eigen_centrality()] for eigenvector centrality,
#' [page_rank()] for the Page Rank scores. [arpack()] for
#' the underlining machinery of the computation.
#' @references J. Kleinberg. Authoritative sources in a hyperlinked
#' environment. *Proc. 9th ACM-SIAM Symposium on Discrete Algorithms*,
#' 1998. Extended version in *Journal of the ACM* 46(1999). Also appears
#' as IBM Research Report RJ 10076, May 1997.
#'
#' @export
#' @examples
#' ## An in-star
#' g <- make_star(10, mode = "in")
#' hits_scores(g)
#'
#' ## A ring
#' g2 <- make_ring(10)
#' hits_scores(g2)
#' @family centrality
hits_scores <- function(
  graph,
  ...,
  normalized = TRUE,
  weights = NULL,
  options = NULL,
  scale = deprecated()
) {
  rlang::check_dots_empty()

  if (lifecycle::is_present(scale)) {
    if (!missing(normalized)) {
      cli::cli_abort(c(
        "Argument {.arg normalized} of {.fn hits_scores} was supplied more than once.",
        i = "It was also supplied via its legacy name {.arg scale}."
      ))
    }
    lifecycle::deprecate_soft(
      "3.0.0",
      "hits_scores(scale = )",
      "hits_scores(normalized = )"
    )
    normalized <- scale
  }

  if (is.null(options)) {
    options <- arpack_defaults()
  }

  res <- hub_and_authority_scores_impl(
    graph = graph,
    weights = weights,
    options = options
  )

  # Upstream always scales the largest scores to one (krlmlr/igraph@fec442e):
  # without scaling, the scores are rescaled to unit length, as before,
  # except without (nonzero) edges, where all scores stay one.
  if (!isTRUE(normalized)) {
    lifecycle::signal_stage("superseded", "hits_scores(normalized)")
    if (is.finite(res$value) && res$value != 0) {
      res$hub <- res$hub / sqrt(sum(res$hub^2))
      res$authority <- res$authority / sqrt(sum(res$authority^2))
    }
  }

  res
}

#' @title Kleinberg's authority centrality scores.
#' @rdname hub_score
#' @param options A named list, to override some ARPACK options. See
#'   [arpack()] for details.
#' @export
authority_score <- function(
  graph,
  scale = TRUE,
  weights = NULL,
  options = arpack_defaults()
) {
  lifecycle::deprecate_warn("2.1.0", "authority_score()", "hits_scores()")
  if (is.function(options)) {
    lifecycle::deprecate_warn(
      "1.6.0",
      I("arpack_defaults"),
      "arpack_defaults()",
      details = c(
        "So the function arpack_defaults(), not an object called arpack_defaults."
      )
    )
    options <- arpack_defaults()
  }

  scores <- hits_scores(
    graph = graph,
    normalized = scale,
    weights = weights,
    options = options
  )
  scores$hub <- NULL
  rlang::set_names(scores, c("vector", "value", "options"))
}

#' @title Kleinberg's hub centrality scores.
#' @rdname hub_score
#' @param graph The input graph.
#' @param scale Logical, whether to scale the result to have a maximum
#'   score of one. If no scaling is used then the result vector has unit length
#'   in the Euclidean norm.
#' @param weights Optional positive weight vector for calculating weighted
#'   scores. If the graph has a `weight` edge attribute, then this is used
#'   by default.
#'   This function interprets edge weights as connection strengths. In the
#'   random surfer model, an edge with a larger weight is more likely to be
#'   selected by the surfer.
#' @param options A named list, to override some ARPACK options. See
#'   [arpack()] for details.
#' @family centrality
#' @export
hub_score <- function(
  graph,
  scale = TRUE,
  weights = NULL,
  options = arpack_defaults()
) {
  lifecycle::deprecate_warn("2.0.3", "hub_score()", "hits_scores()")
  if (is.function(options)) {
    lifecycle::deprecate_warn(
      "1.6.0",
      I("arpack_defaults"),
      "arpack_defaults()",
      details = c(
        "So the function arpack_defaults(), not an object called arpack_defaults."
      )
    )
    options <- arpack_defaults()
  }

  scores <- hits_scores(
    graph = graph,
    normalized = scale,
    weights = weights,
    options = options
  )
  scores$authority <- NULL
  rlang::set_names(scores, c("vector", "value", "options"))
}

#' The Page Rank algorithm
#'
#' Calculates the Google PageRank for the specified vertices.
#'
#' For the explanation of the PageRank algorithm, see the following webpage:
#' <http://infolab.stanford.edu/~backrub/google.html>, or the following
#' reference:
#'
#' Sergey Brin and Larry Page: The Anatomy of a Large-Scale Hypertextual Web
#' Search Engine. Proceedings of the 7th World-Wide Web Conference, Brisbane,
#' Australia, April 1998.
#'
#' The `page_rank()` function can use either the PRPACK library or ARPACK
#' (see [arpack()]) to perform the calculation.
#'
#' Please note that the PageRank of a given vertex depends on the PageRank of
#' all other vertices, so even if you want to calculate the PageRank for only
#' some of the vertices, all of them must be calculated. Requesting the
#' PageRank for only some of the vertices does not result in any performance
#' increase at all.
#'
#' @param graph The graph object.
#' @inheritParams rlang::args_dots_empty
#' @param algorithm Character scalar, which implementation to use to carry out the
#'   calculation. The default is `"prpack"`, which uses the PRPACK library
#'   (<https://github.com/dgleich/prpack>) to calculate PageRank scores
#'   by solving a set of linear equations. This is a new implementation in igraph
#'   version 0.7, and the suggested one, as it is the most stable and the fastest
#'   for all but small graphs.  `"arpack"` uses the ARPACK library, the
#'   default implementation from igraph version 0.5 until version 0.7. It computes
#'   PageRank scores by solving an eingevalue problem.
#' @param vertices The vertices of interest.
#'   The default `NULL` selects all vertices.
#' @param directed Logical, if true directed paths will be considered for
#'   directed graphs. It is ignored for undirected graphs.
#' @param damping The damping factor (\sQuote{d} in the original paper).
#' @param personalized Optional vector giving a probability distribution to
#'   calculate personalized PageRank. For personalized PageRank, the probability
#'   of jumping to a node when abandoning the random walk is not uniform, but it
#'   is given by this vector. The vector should contains an entry for each vertex
#'   and it will be rescaled to sum up to one.
#' @param weights A numerical vector or `NULL`. This argument can be used
#'   to give edge weights for calculating the weighted PageRank of vertices. If
#'   this is `NULL` and the graph has a `weight` edge attribute then
#'   that is used. If `weights` is a numerical vector then it used, even if
#'   the graph has a `weights` edge attribute. If this is `NA`, then no
#'   edge weights are used (even if the graph has a `weight` edge attribute.
#'   This function interprets edge weights as connection strengths. In the
#'   random surfer model, an edge with a larger weight is more likely to be
#'   selected by the surfer.
#'   See [is_weighted()] for how igraph functions use `weights`.
#' @param options A named list, to override some ARPACK options. See
#'   [arpack()] for details. This argument is ignored if the PRPACK
#'   implementation is used.
#' @return A named list with entries:
#'   \describe{
#'     \item{vector}{
#'       A numeric vector with the PageRank scores.
#'     }
#'     \item{value}{
#'       When using the ARPACK method, the eigenvalue corresponding to the eigenvector with the PageRank scores is returned here. It is expected to be exactly one, and can be used to check that ARPACK has successfully converged to the expected eingevector. When using the PRPACK method, it is always set to 1.0.
#'     }
#'     \item{options}{
#'       Some information about the underlying ARPACK calculation. See [arpack()] for details. This entry is `NULL` if not the ARPACK implementation was used.
#'     }
#'   }
#'
#' @author Tamas Nepusz \email{ntamas@@gmail.com} and Gabor Csardi
#' \email{csardi.gabor@@gmail.com}
#' @seealso Other centrality scores: [closeness()],
#' [betweenness()], [degree()]
#' @references Sergey Brin and Larry Page: The Anatomy of a Large-Scale
#' Hypertextual Web Search Engine. Proceedings of the 7th World-Wide Web
#' Conference, Brisbane, Australia, April 1998.
#' @keywords graphs
#' @examples
#'
#' g <- sample_gnp(20, 5 / 20, directed = TRUE)
#' page_rank(g)$vector
#'
#' g2 <- make_star(10, mode = "in")
#' page_rank(g2)$vector
#'
#' # Personalized PageRank
#' g3 <- make_ring(10)
#' page_rank(g3)$vector
#' reset <- seq(vcount(g3))
#' page_rank(g3, personalized = reset)$vector
#' @family centrality
#' @export
page_rank <- function(
  graph,
  ...,
  algorithm = c("prpack", "arpack"),
  vertices = NULL,
  directed = TRUE,
  damping = 0.85,
  personalized = NULL,
  weights = NULL,
  options = NULL
) {
  # BEGIN GENERATED ARG_HANDLE: page_rank, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    .arg_ambiguous <- base::intersect(base::names(base::substitute(...())), base::c("d"))
    if (base::length(.arg_ambiguous) > 0L) cli::cli_abort("Argument {.arg {(.arg_ambiguous[[1L]])}} matches multiple arguments of {.fn page_rank}.")
    # Pre-3.0.0 signature: page_rank(graph, algo, vids, directed, damping, personalized, weights, options)
    .old_signature <- function(algo, vids, directed, damping, personalized, weights, options, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn page_rank}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn page_rank}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(algo)) base::c(algorithm = "algo"),
        if (!base::missing(vids)) base::c(vertices = "vids"),
        if (!base::missing(directed)) base::c(directed = "directed"),
        if (!base::missing(damping)) base::c(damping = "damping"),
        if (!base::missing(personalized)) base::c(personalized = "personalized"),
        if (!base::missing(weights)) base::c(weights = "weights"),
        if (!base::missing(options)) base::c(options = "options")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(directed)) "directed",
      if (!base::missing(damping)) "damping",
      if (!base::missing(personalized)) "personalized",
      if (!base::missing(weights)) "weights",
      if (!base::missing(options)) "options"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      .arg_conflict <- base::intersect(.arg_names, base::c(
        if (!base::missing(algorithm)) "algorithm",
        if (!base::missing(vertices)) "vertices"
      ))
      if (base::length(.arg_conflict) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn page_rank} was supplied more than once.", i = "Pass it exactly once, by its new name {.arg {(.arg_conflict)}}."))
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("algo", "vids", "directed", "damping", "personalized", "weights", "options")[base::pmatch(.arg_tags, base::c("algo", "vids", "directed", "damping", "personalized", "weights", "options"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `page_rank()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  page_rank(", base::paste(base::c("graph", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    page_rank(", base::paste(base::c("graph", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  if (is.null(vertices)) {
    vertices <- V(graph)
  }

  personalized_pagerank_impl(
    graph = graph,
    algo = algorithm,
    vids = vertices,
    directed = directed,
    damping = damping,
    personalized = personalized,
    weights = weights,
    options = options
  )
}

#' Harmonic centrality of vertices
#'
#' The harmonic centrality of a vertex is the mean inverse distance to all other
#' vertices. The inverse distance to an unreachable vertex is considered to be zero.
#'
#' The `cutoff` argument can be used to restrict the calculation to paths
#' of length `cutoff` or smaller only; this can be used for larger graphs
#' to speed up the calculation. If `cutoff` is negative (which is the
#' default), then the function calculates the exact harmonic centrality scores.
#'
#' @param graph The graph to analyze.
#' @param vertices The vertices for which harmonic centrality will be
#'   calculated. The default `NULL` selects all vertices.
#' @param vids `r lifecycle::badge("deprecated")` Use `vertices` instead.
#' @inheritParams rlang::args_dots_empty
#' @param mode Character string, defining the types of the paths used for
#'   measuring the distance in directed graphs. \dQuote{out} follows paths along
#'   the edge directions only, \dQuote{in} traverses the edges in reverse, while
#'   \dQuote{all} ignores edge directions. This argument is ignored for undirected
#'   graphs.
#' @param normalized Logical, whether to calculate the normalized
#'   harmonic centrality. If true, the result is the mean inverse path length to
#'   other vertices, i.e. it is normalized by the number of vertices minus one.
#'   If false, the result is the sum of inverse path lengths to other vertices.
#' @param weights Optional positive weight vector for calculating weighted
#'   harmonic centrality. If the graph has a `weight` edge attribute, then
#'   this is used by default. Weights are used for calculating weighted shortest
#'   paths, so they are interpreted as distances.
#'   Set this to `NA` to ignore the `weight` edge attribute.
#' @param cutoff The maximum path length to consider when calculating the
#'   harmonic centrality. There is no such limit when the cutoff is negative. Note that
#'   zero cutoff means that only paths of at most length 0 are considered.
#' @return Numeric vector with the harmonic centrality scores of all the vertices in
#'   `vertices`.
#' @seealso [betweenness()], [closeness()]
#' @references M. Marchiori and V. Latora, Harmony in the small-world,
#' *Physica A* 285, pp. 539-546 (2000).
#' @family centrality
#' @export
#' @keywords graphs
#' @examples
#'
#' g <- make_ring(10)
#' g2 <- make_star(10, mode = "in")
#' harmonic_centrality(g)
#' harmonic_centrality(g2, mode = "in")
#' harmonic_centrality(g2, mode = "out")
#' harmonic_centrality(g %du% make_full_graph(5), mode = "all")
#'
harmonic_centrality <- function(
  graph,
  vertices = NULL,
  ...,
  mode = c("out", "in", "all", "total"),
  weights = NULL,
  normalized = FALSE,
  cutoff = -1,
  vids = deprecated()
) {
  # BEGIN GENERATED ARG_HANDLE: harmonic_centrality, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (!base::missing(vids)) {
    # Pre-3.0.0 signature: harmonic_centrality(graph, vids, mode, weights, normalized, cutoff)
    .legacy_signature <- function(graph, vids, mode, weights, normalized, cutoff, ...) {
      base::list(env = base::environment(), n_extra = ...length(), extra = base::as.character(base::names(base::substitute(...()))), recovered = base::c(
        if (!base::missing(graph)) base::c(graph = "graph"),
        if (!base::missing(vids)) base::c(vertices = "vids"),
        if (!base::missing(mode)) base::c(mode = "mode"),
        if (!base::missing(weights)) base::c(weights = "weights"),
        if (!base::missing(normalized)) base::c(normalized = "normalized"),
        if (!base::missing(cutoff)) base::c(cutoff = "cutoff")
      ))
    }
    .arg_call <- base::sys.call()
    .arg_call[[1L]] <- .legacy_signature
    .arg_handle <- base::eval(.arg_call, base::parent.frame())
    .arg_extra <- .arg_handle$extra
    if (.arg_handle$n_extra > base::sum(base::nzchar(.arg_extra))) cli::cli_abort("Too many arguments passed to {.fn harmonic_centrality}.")
    .arg_explicit <- base::c("graph", "vertices", "mode", "weights", "normalized", "cutoff", "vids")[base::pmatch(.arg_extra, base::c("graph", "vertices", "mode", "weights", "normalized", "cutoff", "vids"), duplicates.ok = TRUE)]
    if (base::anyNA(.arg_explicit)) cli::cli_abort("Unexpected argument passed to {.fn harmonic_centrality}: {.arg {(.arg_extra[base::is.na(.arg_explicit)])}}.")
    .arg_recovered <- .arg_handle$recovered
    .arg_names <- base::names(.arg_recovered)
    .arg_conflict <- base::intersect(.arg_names, .arg_explicit)
    if (base::length(.arg_conflict) > 0L) {
      .arg_conflict <- .arg_conflict[[1L]]
      .arg_via <- .arg_recovered[[.arg_conflict]]
      cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn harmonic_centrality} was supplied more than once.", i = if (base::is.element(.arg_via, base::names(.arg_call))) "It was also supplied via its legacy name {.arg {(.arg_via)}}." else "It was also passed by position, as {.arg {(.arg_via)}} of the old signature."))
    }
    for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
    if (!base::missing(vids)) lifecycle::deprecate_soft("3.0.0", "harmonic_centrality(vids = )", "harmonic_centrality(vertices = )")
    .arg_tail <- .arg_recovered[base::is.element(.arg_recovered, base::c("mode", "weights", "normalized", "cutoff"))]
    .arg_tail <- .arg_tail[!base::is.element(.arg_tail, base::names(.arg_call)) | base::names(.arg_tail) != .arg_tail]
    if (base::length(.arg_tail) > 0L) {
      .arg_shown <- base::ifelse(base::is.element(.arg_tail, base::names(.arg_call)), base::paste0(.arg_tail, " = "), .arg_tail)
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `harmonic_centrality()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  harmonic_centrality(", base::paste(base::c("graph", "vertices", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    harmonic_centrality(", base::paste(base::c("graph", "vertices", base::paste0(base::names(.arg_tail), " = ")), collapse = ", "), ")")
        )
      )
    }
  } else if (...length() > 0L) {
    .arg_forbidden <- base::intersect(base::names(base::sys.call()), base::c("v"))
    if (base::length(.arg_forbidden) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_forbidden)}} matches multiple formal arguments of {.fn harmonic_centrality}.", i = "Spell out the full argument name."))
    # Pre-3.0.0 signature: harmonic_centrality(graph, vids, mode, weights, normalized, cutoff)
    .old_signature <- function(mode, weights, normalized, cutoff, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn harmonic_centrality}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn harmonic_centrality}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(mode)) base::c(mode = "mode"),
        if (!base::missing(weights)) base::c(weights = "weights"),
        if (!base::missing(normalized)) base::c(normalized = "normalized"),
        if (!base::missing(cutoff)) base::c(cutoff = "cutoff")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(mode)) "mode",
      if (!base::missing(weights)) "weights",
      if (!base::missing(normalized)) "normalized",
      if (!base::missing(cutoff)) "cutoff"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("mode", "weights", "normalized", "cutoff")[base::pmatch(.arg_tags, base::c("mode", "weights", "normalized", "cutoff"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `harmonic_centrality()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  harmonic_centrality(", base::paste(base::c("graph", "vertices", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    harmonic_centrality(", base::paste(base::c("graph", "vertices", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  if (is.null(vertices)) {
    vertices <- V(graph)
  }

  harmonic_centrality_cutoff_impl(
    graph = graph,
    vids = vertices,
    mode = mode,
    weights = weights,
    normalized = normalized,
    cutoff = cutoff
  )
}


bonpow.dense <- function(
  graph,
  nodes = V(graph),
  loops = FALSE,
  exponent = 1,
  rescale = FALSE,
  tol = 1e-7,
  weights = NULL
) {
  ensure_igraph(graph)

  # A loop of an undirected graph counts twice, as in as_adjacency_matrix()
  d <- as_adjacency_matrix(
    graph,
    weights = weights,
    sparse = FALSE,
    loops = "twice"
  )
  if (!loops) {
    diag(d) <- 0
  }
  n <- vcount(graph)
  id <- matrix(0, nrow = n, ncol = n)
  diag(id) <- 1

  #  ev <- apply(solve(id-exponent*d,tol=tol)%*%d,1,sum)
  ev <- solve(id - exponent * d, tol = tol) %*% rowSums(d)
  if (rescale) {
    ev <- ev / sum(ev)
  } else {
    ev <- ev * sqrt(n / sum((ev)^2))
  }
  ev[as.numeric(nodes)]
}

bonpow.sparse <- function(
  graph,
  nodes = V(graph),
  loops = FALSE,
  exponent = 1,
  rescale = FALSE,
  tol = 1e-07,
  weights = NULL
) {
  vg <- vcount(graph)

  ## sparse adjacency matrix
  # Loops are dropped from the matrix, not the graph,
  # so that a `weights` vector still matches the edges of `graph`.
  d <- as_adjacency_matrix(
    graph,
    weights = weights,
    sparse = TRUE,
    loops = "twice"
  )
  if (!loops) {
    Matrix::diag(d) <- 0
  }

  ## sparse identity matrix
  id <- as(Matrix::Matrix(diag(vg), doDiag = FALSE), "generalMatrix")

  ## solve it
  ev <- Matrix::solve(id - exponent * d, Matrix::rowSums(d), tol = tol)

  if (rescale) {
    ev <- ev / sum(ev)
  } else {
    ev <- ev * sqrt(vcount(graph) / sum((ev)^2))
  }

  ev[as.numeric(nodes)]
}


#' Find Bonacich Power Centrality Scores of Network Positions
#'
#' `power_centrality()` takes a graph (`dat`) and returns the Boncich power
#' centralities of positions (selected by `vertices`).  The decay rate for
#' power contributions is specified by `exponent` (1 by default).
#'
#' Bonacich's power centrality measure is defined by
#' \eqn{C_{BP}\left(\alpha,\beta\right)=\alpha\left(\mathbf{I}-\beta\mathbf{A}\right)^{-1}\mathbf{A}\mathbf{1}}{C_BP(alpha,beta)=alpha
#' (I-beta A)^-1 A 1}, where \eqn{\beta}{beta} is an attenuation parameter (set
#' here by `exponent`) and \eqn{\mathbf{A}}{A} is the graph adjacency
#' matrix.  (The coefficient \eqn{\alpha}{alpha} acts as a scaling parameter,
#' and is set here (following Bonacich (1987)) such that the sum of squared
#' scores is equal to the number of vertices.  This allows 1 to be used as a
#' reference value for the ``middle'' of the centrality range.)  When
#' \eqn{\beta \rightarrow 1/\lambda_{\mathbf{A}1}}{beta -> 1/lambda_A1} (the reciprocal of the largest
#' eigenvalue of \eqn{\mathbf{A}}{A}), this is to within a constant multiple of
#' the familiar eigenvector centrality score; for other values of \eqn{\beta},
#' the behavior of the measure is quite different.  In particular, \eqn{\beta}
#' gives positive and negative weight to even and odd walks, respectively, as
#' can be seen from the series expansion
#' \eqn{C_{BP}\left(\alpha,\beta\right)=\alpha \sum_{k=0}^\infty \beta^k
#' \mathbf{A}^{k+1} \mathbf{1}}{C_BP(alpha,beta) = alpha sum( beta^k A^(k+1) 1,
#' k in 0..infinity )} which converges so long as
#' \eqn{|\beta| < 1/\lambda_{\mathbf{A}1}}{|beta| < 1/lambda_A1}.
#' The magnitude of \eqn{\beta}{beta} controls the influence of distant actors
#' on ego's centrality score, with larger magnitudes indicating slower rates of
#' decay.  (High rates, hence, imply a greater sensitivity to edge effects.)
#'
#' Interpretively, the Bonacich power measure corresponds to the notion that
#' the power of a vertex is recursively defined by the sum of the power of its
#' alters.  The nature of the recursion involved is then controlled by the
#' power exponent: positive values imply that vertices become more powerful as
#' their alters become more powerful (as occurs in cooperative relations),
#' while negative values imply that vertices become more powerful only as their
#' alters become *weaker* (as occurs in competitive or antagonistic
#' relations).  The magnitude of the exponent indicates the tendency of the
#' effect to decay across long walks; higher magnitudes imply slower decay.
#' One interesting feature of this measure is its relative instability to
#' changes in exponent magnitude (particularly in the negative case).  If your
#' theory motivates use of this measure, you should be very careful to choose a
#' decay parameter on a non-ad hoc basis.
#'
#' For directed networks, the Bonacich power measure can be understood as
#' similar to status in the network where higher status nodes have more edges
#' that point from them to others with status. Node A's centrality depends
#' on the centrality of all the nodes that A points toward, and their centrality
#' depends on the nodes they point toward, etc. Note, this means that a node
#' with an out-degree of 0 will have a Bonacich power centrality of 0 as they
#' do not point towards anyone. When using this with directed network it
#' is important to think about the edge direction and what it represents.
#'
#' @param graph the input graph.
#' @param vertices vertex sequence indicating which vertices are to be included
#'   in the calculation. The default `NULL` selects all vertices.
#' @param nodes `r lifecycle::badge("deprecated")` Use `vertices` instead.
#' @inheritParams rlang::args_dots_empty
#' @param loops Logical indicating whether or not the diagonal should be
#'   treated as valid data.  Set this true if and only if the data can contain
#'   loops.  `loops` is `FALSE` by default. With `TRUE`, a loop of an
#'   undirected graph counts twice on the diagonal, as in
#'   [as_adjacency_matrix()].
#' @param exponent exponent (decay rate) for the Bonacich power centrality
#'   score; can be negative
#' @param normalized if true, centrality scores are rescaled such that they sum to
#'   1.
#' @param tol tolerance for near-singularities during matrix inversion (see
#'   [Matrix::solve()])
#' @param sparse Logical, whether to use sparse matrices for the
#'   calculation. The \sQuote{Matrix} package is required for sparse matrix
#'   support
#' @inheritParams as_adjacency_matrix
#' @return A vector, containing the centrality scores.
#' @note This function was ported (i.e. copied) from the SNA package.
#' @section Warning : Singular adjacency matrices cause no end of headaches for
#' this algorithm; thus, the routine may fail in certain cases.  This will be
#' fixed when we get a better algorithm.
#' @author Carter T. Butts
#' (<https://www.faculty.uci.edu/profile/?facultyId=5057>), ported to
#' igraph by Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @seealso [eigen_centrality()] and [alpha_centrality()]
#' @references Bonacich, P.  (1972).  ``Factoring and Weighting Approaches to
#' Status Scores and Clique Identification.'' *Journal of Mathematical
#' Sociology*, 2, 113-120.
#'
#' Bonacich, P.  (1987).  ``Power and Centrality: A Family of Measures.''
#' *American Journal of Sociology*, 92, 1170-1182.
#' @keywords graphs
#' @family centrality
#' @export
#' @examples
#'
#' # Generate some test data from Bonacich, 1987:
#' g.c <- make_graph(c(1, 2, 1, 3, 2, 4, 3, 5), dir = FALSE)
#' g.d <- make_graph(c(1, 2, 1, 3, 1, 4, 2, 5, 3, 6, 4, 7), dir = FALSE)
#' g.e <- make_graph(c(1, 2, 1, 3, 1, 4, 2, 5, 2, 6, 3, 7, 3, 8, 4, 9, 4, 10), dir = FALSE)
#' g.f <- make_graph(
#'   c(1, 2, 1, 3, 1, 4, 2, 5, 2, 6, 2, 7, 3, 8, 3, 9, 3, 10, 4, 11, 4, 12, 4, 13),
#'   dir = FALSE
#' )
#' # Compute power centrality scores
#' for (e in seq(-0.5, 0.5, by = 0.1)) {
#'   print(round(power_centrality(g.c, exp = e)[c(1, 2, 4)], 2))
#' }
#'
#' for (e in seq(-0.4, 0.4, by = 0.1)) {
#'   print(round(power_centrality(g.d, exp = e)[c(1, 2, 5)], 2))
#' }
#'
#' for (e in seq(-0.4, 0.4, by = 0.1)) {
#'   print(round(power_centrality(g.e, exp = e)[c(1, 2, 5)], 2))
#' }
#'
#' for (e in seq(-0.4, 0.4, by = 0.1)) {
#'   print(round(power_centrality(g.f, exp = e)[c(1, 2, 5)], 2))
#' }
#'
power_centrality <- function(
  graph,
  vertices = NULL,
  ...,
  loops = FALSE,
  exponent = 1,
  normalized = FALSE,
  tol = 1e-7,
  sparse = TRUE,
  weights = NULL,
  nodes = deprecated()
) {
  # BEGIN GENERATED ARG_HANDLE: power_centrality, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (!base::missing(nodes)) {
    # Pre-3.0.0 signature: power_centrality(graph, nodes, loops, exponent, rescale, tol, sparse, weights)
    .legacy_signature <- function(graph, nodes, loops, exponent, rescale, tol, sparse, weights, ...) {
      base::list(env = base::environment(), n_extra = ...length(), extra = base::as.character(base::names(base::substitute(...()))), recovered = base::c(
        if (!base::missing(graph)) base::c(graph = "graph"),
        if (!base::missing(nodes)) base::c(vertices = "nodes"),
        if (!base::missing(loops)) base::c(loops = "loops"),
        if (!base::missing(exponent)) base::c(exponent = "exponent"),
        if (!base::missing(rescale)) base::c(normalized = "rescale"),
        if (!base::missing(tol)) base::c(tol = "tol"),
        if (!base::missing(sparse)) base::c(sparse = "sparse"),
        if (!base::missing(weights)) base::c(weights = "weights")
      ))
    }
    .arg_call <- base::sys.call()
    .arg_call[[1L]] <- .legacy_signature
    .arg_handle <- base::eval(.arg_call, base::parent.frame())
    .arg_extra <- .arg_handle$extra
    if (.arg_handle$n_extra > base::sum(base::nzchar(.arg_extra))) cli::cli_abort("Too many arguments passed to {.fn power_centrality}.")
    .arg_explicit <- base::c("graph", "vertices", "loops", "exponent", "normalized", "tol", "sparse", "weights", "nodes")[base::pmatch(.arg_extra, base::c("graph", "vertices", "loops", "exponent", "normalized", "tol", "sparse", "weights", "nodes"), duplicates.ok = TRUE)]
    if (base::anyNA(.arg_explicit)) cli::cli_abort("Unexpected argument passed to {.fn power_centrality}: {.arg {(.arg_extra[base::is.na(.arg_explicit)])}}.")
    .arg_recovered <- .arg_handle$recovered
    .arg_names <- base::names(.arg_recovered)
    .arg_conflict <- base::intersect(.arg_names, .arg_explicit)
    if (base::length(.arg_conflict) > 0L) {
      .arg_conflict <- .arg_conflict[[1L]]
      .arg_via <- .arg_recovered[[.arg_conflict]]
      cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn power_centrality} was supplied more than once.", i = if (base::is.element(.arg_via, base::names(.arg_call))) "It was also supplied via its legacy name {.arg {(.arg_via)}}." else "It was also passed by position, as {.arg {(.arg_via)}} of the old signature."))
    }
    for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
    if (!base::missing(nodes)) lifecycle::deprecate_soft("3.0.0", "power_centrality(nodes = )", "power_centrality(vertices = )")
    .arg_tail <- .arg_recovered[base::is.element(.arg_recovered, base::c("loops", "exponent", "rescale", "tol", "sparse", "weights"))]
    .arg_tail <- .arg_tail[!base::is.element(.arg_tail, base::names(.arg_call)) | base::names(.arg_tail) != .arg_tail]
    if (base::length(.arg_tail) > 0L) {
      .arg_shown <- base::ifelse(base::is.element(.arg_tail, base::names(.arg_call)), base::paste0(.arg_tail, " = "), .arg_tail)
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `power_centrality()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  power_centrality(", base::paste(base::c("graph", "vertices", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    power_centrality(", base::paste(base::c("graph", "vertices", base::paste0(base::names(.arg_tail), " = ")), collapse = ", "), ")")
        )
      )
    }
  } else if (...length() > 0L) {
    .arg_ambiguous <- base::intersect(base::names(base::substitute(...())), base::c("n", "no"))
    if (base::length(.arg_ambiguous) > 0L) cli::cli_abort("Argument {.arg {(.arg_ambiguous[[1L]])}} matches multiple arguments of {.fn power_centrality}.")
    # Pre-3.0.0 signature: power_centrality(graph, nodes, loops, exponent, rescale, tol, sparse, weights)
    .old_signature <- function(loops, exponent, rescale, tol, sparse, weights, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn power_centrality}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn power_centrality}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(loops)) base::c(loops = "loops"),
        if (!base::missing(exponent)) base::c(exponent = "exponent"),
        if (!base::missing(rescale)) base::c(normalized = "rescale"),
        if (!base::missing(tol)) base::c(tol = "tol"),
        if (!base::missing(sparse)) base::c(sparse = "sparse"),
        if (!base::missing(weights)) base::c(weights = "weights")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(loops)) "loops",
      if (!base::missing(exponent)) "exponent",
      if (!base::missing(tol)) "tol",
      if (!base::missing(sparse)) "sparse",
      if (!base::missing(weights)) "weights"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      .arg_conflict <- base::intersect(.arg_names, base::c(
        if (!base::missing(normalized)) "normalized"
      ))
      if (base::length(.arg_conflict) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn power_centrality} was supplied more than once.", i = "Pass it exactly once, by its new name {.arg {(.arg_conflict)}}."))
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("loops", "exponent", "rescale", "tol", "sparse", "weights")[base::pmatch(.arg_tags, base::c("loops", "exponent", "rescale", "tol", "sparse", "weights"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `power_centrality()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  power_centrality(", base::paste(base::c("graph", "vertices", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    power_centrality(", base::paste(base::c("graph", "vertices", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  if (is.null(vertices)) {
    vertices <- V(graph)
  }

  vertices <- as_igraph_vs(graph, vertices)
  if (sparse) {
    res <- bonpow.sparse(
      graph,
      vertices,
      loops,
      exponent,
      normalized,
      tol,
      weights = weights
    )
  } else {
    res <- bonpow.dense(
      graph,
      vertices,
      loops,
      exponent,
      normalized,
      tol,
      weights = weights
    )
  }

  if (igraph_opt("add.vertex.names") && is_named(graph)) {
    names(res) <- vertex_attr(graph, "name", vertices)
  }

  res
}

alpha.centrality.dense <- function(
  graph,
  nodes = V(graph),
  alpha = 1,
  loops = FALSE,
  exo = 1,
  weights = NULL,
  tol = 1e-7
) {
  ensure_igraph(graph)

  exo <- rep(exo, length.out = vcount(graph))
  exo <- matrix(exo, ncol = 1)

  # A loop of an undirected graph counts twice, as in as_adjacency_matrix()
  d <- t(as_adjacency_matrix(
    graph,
    weights = weights,
    sparse = FALSE,
    loops = "twice"
  ))
  if (!loops) {
    diag(d) <- 0
  }
  n <- vcount(graph)
  id <- matrix(0, nrow = n, ncol = n)
  diag(id) <- 1

  ev <- solve(id - alpha * d, tol = tol) %*% exo
  ev[as.numeric(nodes)]
}

alpha.centrality.sparse <- function(
  graph,
  nodes = V(graph),
  alpha = 1,
  loops = FALSE,
  exo = 1,
  weights = NULL,
  tol = 1e-7
) {
  ensure_igraph(graph)

  vc <- vcount(graph)

  # Loops are dropped from the matrix, not the graph,
  # so that a `weights` vector still matches the edges of `graph`.
  M <- Matrix::t(as_adjacency_matrix(
    graph,
    weights = weights,
    sparse = TRUE,
    loops = "twice"
  ))
  if (!loops) {
    Matrix::diag(M) <- 0
  }

  ## Create an identity matrix
  M2 <- Matrix::sparseMatrix(
    dims = c(vc, vc),
    i = 1:vc,
    j = 1:vc,
    x = rep(1, vc)
  )

  ## exo
  exo <- cbind(rep(exo, length.out = vc))

  ## Solve the equation
  M3 <- M2 - alpha * M
  r <- Matrix::solve(M3, tol = tol, exo)

  r[as.numeric(nodes)]
}


#' Find Bonacich alpha centrality scores of network positions
#'
#' `alpha_centrality()` calculates the alpha centrality of some (or all)
#' vertices in a graph.
#'
#' The alpha centrality measure can be considered as a generalization of
#' eigenvector centrality to directed graphs. It was proposed by Bonacich in
#' 2001 (see reference below).
#'
#' The alpha centrality of the vertices in a graph is defined as the solution
#' of the following matrix equation: \deqn{x=\alpha A^T x+e,}{x=alpha t(A)x+e,}
#' where \eqn{A}{A} is the (not necessarily symmetric) adjacency matrix of the
#' graph, \eqn{e}{e} is the vector of exogenous sources of status of the
#' vertices and \eqn{\alpha}{alpha} is the relative importance of the
#' endogenous versus exogenous factors.
#'
#' @param graph The input graph, can be directed or undirected. In undirected
#'   graphs, edges are treated as if they were reciprocal directed ones.
#' @param vertices Vertex sequence, the vertices for which the alpha centrality
#'   values are returned. The default `NULL` selects all vertices.
#'   (For technical reasons they will be calculated for all vertices, anyway.)
#' @param nodes `r lifecycle::badge("deprecated")` Use `vertices` instead.
#' @inheritParams rlang::args_dots_empty
#' @param alpha Parameter specifying the relative importance of endogenous
#'   versus exogenous factors in the determination of centrality. See details
#'   below.
#' @param loops Whether to keep loop edges in the calculation; `FALSE`
#'   eliminates them first. A loop of an undirected graph counts twice on the
#'   diagonal, as in [as_adjacency_matrix()].
#' @param exo The exogenous factors, in most cases this is either a constant --
#'   the same factor for every node, or a vector giving the factor for every
#'   vertex. Note that too long vectors will be truncated and too short vectors
#'   will be replicated to match the number of vertices.
#' @inheritParams as_adjacency_matrix
#' @param tol Tolerance for near-singularities during matrix inversion, see
#'   [Matrix::solve()].
#' @param sparse Logical, whether to use sparse matrices for the
#'   calculation. The \sQuote{Matrix} package is required for sparse matrix
#'   support
#' @return A numeric vector contaning the centrality scores for the selected
#'   vertices.
#' @section Warning: Singular adjacency matrices cause problems for this
#' algorithm, the routine may fail is certain cases.
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @seealso [eigen_centrality()] and [power_centrality()]
#' @references Bonacich, P. and Lloyd, P. (2001). ``Eigenvector-like
#' measures of centrality for asymmetric relations'' *Social Networks*,
#' 23, 191-201.
#' @family centrality
#' @export
#' @keywords graphs
#' @examples
#'
#' # The examples from Bonacich's paper
#' g.1 <- make_graph(c(1, 3, 2, 3, 3, 4, 4, 5), directed = TRUE)
#' g.2 <- make_graph(c(2, 1, 3, 1, 4, 1, 5, 1), directed = TRUE)
#' g.3 <- make_graph(c(1, 2, 2, 3, 3, 4, 4, 1, 5, 1), directed = TRUE)
#' alpha_centrality(g.1)
#' alpha_centrality(g.2)
#' alpha_centrality(g.3, alpha = 0.5)
#'
alpha_centrality <- function(
  graph,
  vertices = NULL,
  ...,
  alpha = 1,
  loops = FALSE,
  exo = 1,
  weights = NULL,
  tol = 1e-7,
  sparse = TRUE,
  nodes = deprecated()
) {
  # BEGIN GENERATED ARG_HANDLE: alpha_centrality, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (!base::missing(nodes)) {
    # Pre-3.0.0 signature: alpha_centrality(graph, nodes, alpha, loops, exo, weights, tol, sparse)
    .legacy_signature <- function(graph, nodes, alpha, loops, exo, weights, tol, sparse, ...) {
      base::list(env = base::environment(), n_extra = ...length(), extra = base::as.character(base::names(base::substitute(...()))), recovered = base::c(
        if (!base::missing(graph)) base::c(graph = "graph"),
        if (!base::missing(nodes)) base::c(vertices = "nodes"),
        if (!base::missing(alpha)) base::c(alpha = "alpha"),
        if (!base::missing(loops)) base::c(loops = "loops"),
        if (!base::missing(exo)) base::c(exo = "exo"),
        if (!base::missing(weights)) base::c(weights = "weights"),
        if (!base::missing(tol)) base::c(tol = "tol"),
        if (!base::missing(sparse)) base::c(sparse = "sparse")
      ))
    }
    .arg_call <- base::sys.call()
    .arg_call[[1L]] <- .legacy_signature
    .arg_handle <- base::eval(.arg_call, base::parent.frame())
    .arg_extra <- .arg_handle$extra
    if (.arg_handle$n_extra > base::sum(base::nzchar(.arg_extra))) cli::cli_abort("Too many arguments passed to {.fn alpha_centrality}.")
    .arg_explicit <- base::c("graph", "vertices", "alpha", "loops", "exo", "weights", "tol", "sparse", "nodes")[base::pmatch(.arg_extra, base::c("graph", "vertices", "alpha", "loops", "exo", "weights", "tol", "sparse", "nodes"), duplicates.ok = TRUE)]
    if (base::anyNA(.arg_explicit)) cli::cli_abort("Unexpected argument passed to {.fn alpha_centrality}: {.arg {(.arg_extra[base::is.na(.arg_explicit)])}}.")
    .arg_recovered <- .arg_handle$recovered
    .arg_names <- base::names(.arg_recovered)
    .arg_conflict <- base::intersect(.arg_names, .arg_explicit)
    if (base::length(.arg_conflict) > 0L) {
      .arg_conflict <- .arg_conflict[[1L]]
      .arg_via <- .arg_recovered[[.arg_conflict]]
      cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn alpha_centrality} was supplied more than once.", i = if (base::is.element(.arg_via, base::names(.arg_call))) "It was also supplied via its legacy name {.arg {(.arg_via)}}." else "It was also passed by position, as {.arg {(.arg_via)}} of the old signature."))
    }
    for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
    if (!base::missing(nodes)) lifecycle::deprecate_soft("3.0.0", "alpha_centrality(nodes = )", "alpha_centrality(vertices = )")
    .arg_tail <- .arg_recovered[base::is.element(.arg_recovered, base::c("alpha", "loops", "exo", "weights", "tol", "sparse"))]
    .arg_tail <- .arg_tail[!base::is.element(.arg_tail, base::names(.arg_call)) | base::names(.arg_tail) != .arg_tail]
    if (base::length(.arg_tail) > 0L) {
      .arg_shown <- base::ifelse(base::is.element(.arg_tail, base::names(.arg_call)), base::paste0(.arg_tail, " = "), .arg_tail)
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `alpha_centrality()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  alpha_centrality(", base::paste(base::c("graph", "vertices", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    alpha_centrality(", base::paste(base::c("graph", "vertices", base::paste0(base::names(.arg_tail), " = ")), collapse = ", "), ")")
        )
      )
    }
  } else if (...length() > 0L) {
    # Pre-3.0.0 signature: alpha_centrality(graph, nodes, alpha, loops, exo, weights, tol, sparse)
    .old_signature <- function(alpha, loops, exo, weights, tol, sparse, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn alpha_centrality}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn alpha_centrality}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(alpha)) base::c(alpha = "alpha"),
        if (!base::missing(loops)) base::c(loops = "loops"),
        if (!base::missing(exo)) base::c(exo = "exo"),
        if (!base::missing(weights)) base::c(weights = "weights"),
        if (!base::missing(tol)) base::c(tol = "tol"),
        if (!base::missing(sparse)) base::c(sparse = "sparse")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(alpha)) "alpha",
      if (!base::missing(loops)) "loops",
      if (!base::missing(exo)) "exo",
      if (!base::missing(weights)) "weights",
      if (!base::missing(tol)) "tol",
      if (!base::missing(sparse)) "sparse"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("alpha", "loops", "exo", "weights", "tol", "sparse")[base::pmatch(.arg_tags, base::c("alpha", "loops", "exo", "weights", "tol", "sparse"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `alpha_centrality()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  alpha_centrality(", base::paste(base::c("graph", "vertices", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    alpha_centrality(", base::paste(base::c("graph", "vertices", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  ensure_igraph(graph)
  # The sparse and dense solvers both fail on the 0 x 0 system of the null graph
  if (vcount(graph) == 0) {
    return(numeric())
  }

  if (is.null(vertices)) {
    vertices <- V(graph)
  }

  vertices <- as_igraph_vs(graph, vertices)
  if (sparse) {
    res <- alpha.centrality.sparse(
      graph,
      vertices,
      alpha,
      loops,
      exo,
      weights,
      tol
    )
  } else {
    res <- alpha.centrality.dense(
      graph,
      vertices,
      alpha,
      loops,
      exo,
      weights,
      tol
    )
  }
  if (igraph_opt("add.vertex.names") && is_named(graph)) {
    names(res) <- vertex_attr(graph, "name", vertices)
  }
  res
}

#' Centralize a graph according to the eigenvector centrality of vertices
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `centralization.evcent()` was renamed to [centr_eigen()] to create a more
#' consistent API.
#' @inheritParams centr_eigen
#' @param scale `r lifecycle::badge("deprecated")` Ignored, with a warning:
#'   scores are always scaled so that the largest one is 1.
#' @keywords internal
#' @export
centralization.evcent <- function(
  graph,
  directed = FALSE,
  scale = deprecated(),
  options = arpack_defaults(),
  normalized = TRUE
) {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "centralization.evcent()", "centr_eigen()")
  if (lifecycle::is_present(scale)) {
    lifecycle::deprecate_warn(
      "2.1.1",
      "centralization.evcent(scale)",
      details = "Scores are always scaled so that the largest one is 1."
    )
  }
  centr_eigen(
    graph = graph,
    directed = directed,
    options = options,
    normalized = normalized
  )
} # nocov end

#' Centralize a graph according to the degrees of vertices
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `centralization.degree()` was renamed to [centr_degree()] to create a more
#' consistent API.
#' @inheritParams centr_degree
#' @keywords internal
#' @export
centralization.degree <- function(
  graph,
  mode = c("all", "out", "in", "total"),
  loops = TRUE,
  normalized = TRUE
) {
  # nocov start
  lifecycle::deprecate_warn(
    "2.0.0",
    "centralization.degree()",
    "centr_degree()"
  )
  centr_degree(
    graph = graph,
    mode = mode,
    loops = loops,
    normalized = normalized
  )
} # nocov end

#' Centralize a graph according to the closeness of vertices
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `centralization.closeness()` was renamed to [centr_clo()] to create a more
#' consistent API.
#' @inheritParams centr_clo
#' @keywords internal
#' @export
centralization.closeness <- function(
  graph,
  mode = c("out", "in", "all", "total"),
  normalized = TRUE
) {
  # nocov start
  lifecycle::deprecate_warn(
    "2.0.0",
    "centralization.closeness()",
    "centr_clo()"
  )
  centr_clo(graph = graph, mode = mode, normalized = normalized)
} # nocov end

#' Centralize a graph according to the betweenness of vertices
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `centralization.betweenness()` was renamed to [centr_betw()] to create a more
#' consistent API.
#' @inheritParams centr_betw
#' @keywords internal
#' @export
centralization.betweenness <- function(
  graph,
  directed = TRUE,
  normalized = TRUE
) {
  # nocov start
  lifecycle::deprecate_warn(
    "2.0.0",
    "centralization.betweenness()",
    "centr_betw()"
  )
  centr_betw(graph = graph, directed = directed, normalized = normalized)
} # nocov end

## -----------------------------------------------------------------------
##
##   IGraph R package
##   Copyright (C) 2015  Gabor Csardi <csardi.gabor@gmail.com>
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
## -----------------------------------------------------------------------

NULL

#' Centralization of a graph
#'
#' Centralization is a method for creating a graph level centralization
#' measure from the centrality scores of the vertices.
#'
#' Centralization is a general method for calculating a graph-level
#' centrality score based on node-level centrality measure. The formula for
#' this is
#' \deqn{C(G)=\sum_v (\max_w c_w - c_v),}{ C(G)=sum(max(c(w), w) - c(v), v),}
#' where \eqn{c_v}{c(v)} is the centrality of vertex \eqn{v}.
#'
#' The graph-level centralization measure can be normalized by dividing by the
#' maximum theoretical score for a graph with the same number of vertices,
#' using the same parameters, e.g. directedness, whether we consider loop
#' edges, etc.
#'
#' For degree, closeness and betweenness the most centralized structure is
#' some version of the star graph, in-star, out-star or undirected star.
#'
#' For eigenvector centrality the most centralized structure is the graph
#' with a single edge (and potentially many isolates).
#'
#' `centralize()` implements general centralization formula to calculate
#' a graph-level score from vertex-level scores.
#'
#' @param scores The vertex level centrality scores.
#' @inheritParams rlang::args_dots_empty
#' @param theoretical_max Real scalar. The graph-level centralization measure of
#'   the most centralized graph with the same number of vertices as the graph
#'   under study. This is only used if the `normalized` argument is set
#'   to `TRUE`.
#' @param normalized Logical. Whether to normalize the graph level
#'   centrality score by dividing by the supplied theoretical maximum.
#' @return A real scalar, the centralization of the graph from which
#'   `scores` were derived.
#'
#' @aliases centralization
#' @family centralization related
#'
#' @export
#' @references Freeman, L.C.  (1979).  Centrality in Social Networks I:
#' Conceptual Clarification. *Social Networks* 1, 215--239.
#'
#' Wasserman, S., and Faust, K.  (1994).  *Social Network Analysis:
#' Methods and Applications.* Cambridge University Press.
#'
#' @examples
#' # A BA graph is quite centralized
#' g <- sample_pa(1000, m = 4, directed = TRUE)
#' centr_degree(g, mode = "all")$centralization
#' centr_clo(g, mode = "all")$centralization
#' centr_eigen(g, mode = "all")$centralization
#'
#' # Calculate centralization from pre-computed scores
#' deg <- degree(g, mode = "all")
#' tmax <- centr_degree_tmax(g, loops = FALSE, mode = "all")
#' centralize(deg, tmax)
#'
#' # The most centralized graph according to eigenvector centrality
#' g0 <- make_graph(c(2, 1), n = 10, dir = FALSE)
#' g1 <- make_star(10, mode = "undirected")
#' centr_eigen(g0)$centralization
#' centr_eigen(g1)$centralization
centralize <- function(
  scores,
  ...,
  theoretical_max = 0,
  normalized = TRUE
) {
  # BEGIN GENERATED ARG_HANDLE: centralize, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: centralize(scores, theoretical.max, normalized)
    .old_signature <- function(theoretical.max, normalized, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn centralize}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn centralize}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(theoretical.max)) base::c(theoretical_max = "theoretical.max"),
        if (!base::missing(normalized)) base::c(normalized = "normalized")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(normalized)) "normalized"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      .arg_conflict <- base::intersect(.arg_names, base::c(
        if (!base::missing(theoretical_max)) "theoretical_max"
      ))
      if (base::length(.arg_conflict) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn centralize} was supplied more than once.", i = "Pass it exactly once, by its new name {.arg {(.arg_conflict)}}."))
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("theoretical.max", "normalized")[base::pmatch(.arg_tags, base::c("theoretical.max", "normalized"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `centralize()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  centralize(", base::paste(base::c("scores", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    centralize(", base::paste(base::c("scores", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  centralization_impl(
    scores = scores,
    theoretical_max = theoretical_max,
    normalized = normalized
  )
}

#' Centralize a graph according to the degrees of vertices
#'
#' See [centralize()] for a summary of graph centralization.
#'
#' @param graph The input graph.
#' @inheritParams rlang::args_dots_empty
#' @param mode This is the same as the `mode` argument of
#'   `degree()`.
#' @param loops Logical, whether to consider loops edges when
#'   calculating the degree.
#' @param normalized Logical. Whether to normalize the graph level
#'   centrality score by dividing by the theoretical maximum.
#' @return A named list with the following components:
#'   \describe{
#'     \item{res}{
#'       The node-level centrality scores.
#'     }
#'     \item{centralization}{
#'       The graph level centrality index.
#'     }
#'     \item{theoretical_max}{
#'       The maximum theoretical graph level centralization score
#'       for a graph with the given number of vertices,
#'       using the same parameters.
#'       If the `normalized` argument was `TRUE`,
#'       then the result was divided by this number.
#'     }
#'   }
#'
#' @family centralization related
#'
#' @export
#'
#' @examples
#' # A BA graph is quite centralized
#' g <- sample_pa(1000, m = 4, directed = TRUE)
#' centr_degree(g, mode = "all")$centralization
#' centr_clo(g, mode = "all")$centralization
#' centr_betw(g, directed = FALSE)$centralization
#' centr_eigen(g, mode = "all")$centralization
centr_degree <- function(
  graph,
  ...,
  mode = c("all", "out", "in", "total"),
  loops = TRUE,
  normalized = TRUE
) {
  # BEGIN GENERATED ARG_HANDLE: centr_degree, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: centr_degree(graph, mode, loops, normalized)
    .old_signature <- function(mode, loops, normalized, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn centr_degree}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn centr_degree}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(mode)) base::c(mode = "mode"),
        if (!base::missing(loops)) base::c(loops = "loops"),
        if (!base::missing(normalized)) base::c(normalized = "normalized")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(mode)) "mode",
      if (!base::missing(loops)) "loops",
      if (!base::missing(normalized)) "normalized"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("mode", "loops", "normalized")[base::pmatch(.arg_tags, base::c("mode", "loops", "normalized"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `centr_degree()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  centr_degree(", base::paste(base::c("graph", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    centr_degree(", base::paste(base::c("graph", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  if (missing(mode)) {
    warn_mode_default(graph, "centr_degree")
  }

  centralization_degree_impl(
    graph = graph,
    mode = mode,
    loops = loops,
    normalized = normalized
  )
}

#' Theoretical maximum for degree centralization
#'
#' See [centralize()] for a summary of graph centralization.
#'
#' @param graph The input graph. It can also be `NULL` if `n` is given.
#' @param n The number of vertices. This is ignored if the graph is given.
#' @param nodes `r lifecycle::badge("deprecated")` Use `n` instead.
#' @inheritParams rlang::args_dots_empty
#' @param mode This is the same as the `mode` argument of `degree()`. Ignored
#'   if `graph` is given and the graph is undirected.
#' @inheritParams centr_degree
#' @return Real scalar, the theoretical maximum (unnormalized) graph degree
#'   centrality score for graphs with given order and other parameters.
#'
#' @family centralization related
#'
#' @export
#'
#' @examples
#' # A BA graph is quite centralized
#' g <- sample_pa(1000, m = 4, directed = TRUE)
#' centr_degree(g, normalized = FALSE, mode = "all")$centralization %>%
#'   `/`(centr_degree_tmax(g, loops = FALSE, mode = "all"))
#' centr_degree(g, normalized = TRUE, mode = "all")$centralization
centr_degree_tmax <- function(
  graph = NULL,
  n = 0,
  ...,
  mode = c("all", "out", "in", "total"),
  loops,
  nodes = deprecated()
) {
  # BEGIN GENERATED ARG_HANDLE: centr_degree_tmax, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (!base::missing(nodes)) {
    # Pre-3.0.0 signature: centr_degree_tmax(graph, nodes, mode, loops)
    .legacy_signature <- function(graph, nodes, mode, loops, ...) {
      base::list(env = base::environment(), n_extra = ...length(), extra = base::as.character(base::names(base::substitute(...()))), recovered = base::c(
        if (!base::missing(graph)) base::c(graph = "graph"),
        if (!base::missing(nodes)) base::c(n = "nodes"),
        if (!base::missing(mode)) base::c(mode = "mode"),
        if (!base::missing(loops)) base::c(loops = "loops")
      ))
    }
    .arg_call <- base::sys.call()
    .arg_call[[1L]] <- .legacy_signature
    .arg_handle <- base::eval(.arg_call, base::parent.frame())
    .arg_extra <- .arg_handle$extra
    if (.arg_handle$n_extra > base::sum(base::nzchar(.arg_extra))) cli::cli_abort("Too many arguments passed to {.fn centr_degree_tmax}.")
    .arg_explicit <- base::c("graph", "n", "mode", "loops", "nodes")[base::pmatch(.arg_extra, base::c("graph", "n", "mode", "loops", "nodes"), duplicates.ok = TRUE)]
    if (base::anyNA(.arg_explicit)) cli::cli_abort("Unexpected argument passed to {.fn centr_degree_tmax}: {.arg {(.arg_extra[base::is.na(.arg_explicit)])}}.")
    .arg_recovered <- .arg_handle$recovered
    .arg_names <- base::names(.arg_recovered)
    .arg_conflict <- base::intersect(.arg_names, .arg_explicit)
    if (base::length(.arg_conflict) > 0L) {
      .arg_conflict <- .arg_conflict[[1L]]
      .arg_via <- .arg_recovered[[.arg_conflict]]
      cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn centr_degree_tmax} was supplied more than once.", i = if (base::is.element(.arg_via, base::names(.arg_call))) "It was also supplied via its legacy name {.arg {(.arg_via)}}." else "It was also passed by position, as {.arg {(.arg_via)}} of the old signature."))
    }
    for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
    if (!base::missing(nodes)) lifecycle::deprecate_soft("3.0.0", "centr_degree_tmax(nodes = )", "centr_degree_tmax(n = )")
    .arg_tail <- .arg_recovered[base::is.element(.arg_recovered, base::c("mode", "loops"))]
    .arg_tail <- .arg_tail[!base::is.element(.arg_tail, base::names(.arg_call)) | base::names(.arg_tail) != .arg_tail]
    if (base::length(.arg_tail) > 0L) {
      .arg_shown <- base::ifelse(base::is.element(.arg_tail, base::names(.arg_call)), base::paste0(.arg_tail, " = "), .arg_tail)
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `centr_degree_tmax()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  centr_degree_tmax(", base::paste(base::c("graph", "n", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    centr_degree_tmax(", base::paste(base::c("graph", "n", base::paste0(base::names(.arg_tail), " = ")), collapse = ", "), ")")
        )
      )
    }
  } else if (...length() > 0L) {
    # Pre-3.0.0 signature: centr_degree_tmax(graph, nodes, mode, loops)
    .old_signature <- function(mode, loops, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn centr_degree_tmax}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn centr_degree_tmax}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(mode)) base::c(mode = "mode"),
        if (!base::missing(loops)) base::c(loops = "loops")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(mode)) "mode",
      if (!base::missing(loops)) "loops"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("mode", "loops")[base::pmatch(.arg_tags, base::c("mode", "loops"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `centr_degree_tmax()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  centr_degree_tmax(", base::paste(base::c("graph", "n", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    centr_degree_tmax(", base::paste(base::c("graph", "n", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  if (missing(mode)) {
    warn_mode_default(graph, "centr_degree_tmax")
  }

  # Argument checks
  ensure_igraph(graph, optional = TRUE)

  n <- as.numeric(n)

  loops <- as.logical(loops)

  # Function call
  res <- centralization_degree_tmax_impl(
    graph = graph,
    nodes = n,
    mode = mode,
    loops = loops
  )

  res
}


#' Centralize a graph according to the betweenness of vertices
#'
#' See [centralize()] for a summary of graph centralization.
#'
#' @param graph The input graph.
#' @inheritParams rlang::args_dots_empty
#' @param directed Logical, whether to use directed shortest paths for
#'   calculating betweenness.
#' @inheritParams centr_degree
#' @return A named list with the following components:
#'   \describe{
#'     \item{res}{
#'       The node-level centrality scores.
#'     }
#'     \item{centralization}{
#'       The graph level centrality index.
#'     }
#'     \item{theoretical_max}{
#'       The maximum theoretical graph level centralization score
#'       for a graph with the given number of vertices,
#'       using the same parameters.
#'       If the `normalized` argument was `TRUE`,
#'       then the result was divided by this number.
#'     }
#'   }
#'
#' @family centralization related
#'
#' @export
#'
#' @examples
#' # A BA graph is quite centralized
#' g <- sample_pa(1000, m = 4, directed = TRUE)
#' centr_degree(g, mode = "all")$centralization
#' centr_clo(g, mode = "all")$centralization
#' centr_betw(g, directed = FALSE)$centralization
#' centr_eigen(g, mode = "all")$centralization
centr_betw <- function(
  graph,
  ...,
  directed = TRUE,
  normalized = TRUE
) {
  # BEGIN GENERATED ARG_HANDLE: centr_betw, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: centr_betw(graph, directed, normalized)
    .old_signature <- function(directed, normalized, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn centr_betw}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn centr_betw}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(directed)) base::c(directed = "directed"),
        if (!base::missing(normalized)) base::c(normalized = "normalized")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(directed)) "directed",
      if (!base::missing(normalized)) "normalized"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("directed", "normalized")[base::pmatch(.arg_tags, base::c("directed", "normalized"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `centr_betw()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  centr_betw(", base::paste(base::c("graph", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    centr_betw(", base::paste(base::c("graph", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  # Argument checks
  ensure_igraph(graph)

  directed <- as.logical(directed)
  normalized <- as.logical(normalized)

  # Function call
  res <- centralization_betweenness_impl(
    graph = graph,
    directed = directed,
    normalized = normalized
  )

  res
}

#' Theoretical maximum for betweenness centralization
#'
#' See [centralize()] for a summary of graph centralization.
#'
#' @param graph The input graph. It can also be `NULL` if
#'   `n` and `directed` are both given.
#' @param n The number of vertices. This is ignored if the graph is
#'   given.
#' @param nodes `r lifecycle::badge("deprecated")` Use `n` instead.
#' @inheritParams rlang::args_dots_empty
#' @param directed Logical, whether to use directed shortest paths
#'   for calculating betweenness. Ignored if an undirected graph was
#'   given.
#' @return Real scalar, the theoretical maximum (unnormalized) graph
#'   betweenness centrality score for graphs with given order and other
#'   parameters.
#'
#' @family centralization related
#'
#' @export
#'
#' @examples
#' # A BA graph is quite centralized
#' g <- sample_pa(1000, m = 4, directed = TRUE)
#' centr_betw(g, normalized = FALSE)$centralization %>%
#'   `/`(centr_betw_tmax(g))
#' centr_betw(g, normalized = TRUE)$centralization
centr_betw_tmax <- function(
  graph = NULL,
  n = 0,
  ...,
  directed = TRUE,
  nodes = deprecated()
) {
  # BEGIN GENERATED ARG_HANDLE: centr_betw_tmax, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (!base::missing(nodes)) {
    # Pre-3.0.0 signature: centr_betw_tmax(graph, nodes, directed)
    .legacy_signature <- function(graph, nodes, directed, ...) {
      base::list(env = base::environment(), n_extra = ...length(), extra = base::as.character(base::names(base::substitute(...()))), recovered = base::c(
        if (!base::missing(graph)) base::c(graph = "graph"),
        if (!base::missing(nodes)) base::c(n = "nodes"),
        if (!base::missing(directed)) base::c(directed = "directed")
      ))
    }
    .arg_call <- base::sys.call()
    .arg_call[[1L]] <- .legacy_signature
    .arg_handle <- base::eval(.arg_call, base::parent.frame())
    .arg_extra <- .arg_handle$extra
    if (.arg_handle$n_extra > base::sum(base::nzchar(.arg_extra))) cli::cli_abort("Too many arguments passed to {.fn centr_betw_tmax}.")
    .arg_explicit <- base::c("graph", "n", "directed", "nodes")[base::pmatch(.arg_extra, base::c("graph", "n", "directed", "nodes"), duplicates.ok = TRUE)]
    if (base::anyNA(.arg_explicit)) cli::cli_abort("Unexpected argument passed to {.fn centr_betw_tmax}: {.arg {(.arg_extra[base::is.na(.arg_explicit)])}}.")
    .arg_recovered <- .arg_handle$recovered
    .arg_names <- base::names(.arg_recovered)
    .arg_conflict <- base::intersect(.arg_names, .arg_explicit)
    if (base::length(.arg_conflict) > 0L) {
      .arg_conflict <- .arg_conflict[[1L]]
      .arg_via <- .arg_recovered[[.arg_conflict]]
      cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn centr_betw_tmax} was supplied more than once.", i = if (base::is.element(.arg_via, base::names(.arg_call))) "It was also supplied via its legacy name {.arg {(.arg_via)}}." else "It was also passed by position, as {.arg {(.arg_via)}} of the old signature."))
    }
    for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
    if (!base::missing(nodes)) lifecycle::deprecate_soft("3.0.0", "centr_betw_tmax(nodes = )", "centr_betw_tmax(n = )")
    .arg_tail <- .arg_recovered[base::is.element(.arg_recovered, base::c("directed"))]
    .arg_tail <- .arg_tail[!base::is.element(.arg_tail, base::names(.arg_call)) | base::names(.arg_tail) != .arg_tail]
    if (base::length(.arg_tail) > 0L) {
      .arg_shown <- base::ifelse(base::is.element(.arg_tail, base::names(.arg_call)), base::paste0(.arg_tail, " = "), .arg_tail)
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `centr_betw_tmax()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  centr_betw_tmax(", base::paste(base::c("graph", "n", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    centr_betw_tmax(", base::paste(base::c("graph", "n", base::paste0(base::names(.arg_tail), " = ")), collapse = ", "), ")")
        )
      )
    }
  } else if (...length() > 0L) {
    # Pre-3.0.0 signature: centr_betw_tmax(graph, nodes, directed)
    .old_signature <- function(directed, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn centr_betw_tmax}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn centr_betw_tmax}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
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
        what = base::I("Calling `centr_betw_tmax()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  centr_betw_tmax(", base::paste(base::c("graph", "n", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    centr_betw_tmax(", base::paste(base::c("graph", "n", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  centralization_betweenness_tmax_impl(
    graph = graph,
    nodes = n,
    directed = directed
  )
}

#' Centralize a graph according to the closeness of vertices
#'
#' See [centralize()] for a summary of graph centralization.
#'
#' @param graph The input graph.
#' @inheritParams rlang::args_dots_empty
#' @param mode This is the same as the `mode` argument of
#'   `closeness()`.
#' @inheritParams centr_degree
#' @return A named list with the following components:
#'   \describe{
#'     \item{res}{
#'       The node-level centrality scores.
#'     }
#'     \item{centralization}{
#'       The graph level centrality index.
#'     }
#'     \item{theoretical_max}{
#'       The maximum theoretical graph level centralization score
#'       for a graph with the given number of vertices,
#'       using the same parameters.
#'       If the `normalized` argument was `TRUE`,
#'       then the result was divided by this number.
#'     }
#'   }
#'
#' @family centralization related
#'
#' @export
#'
#' @examples
#' # A BA graph is quite centralized
#' g <- sample_pa(1000, m = 4, directed = TRUE)
#' centr_degree(g, mode = "all")$centralization
#' centr_clo(g, mode = "all")$centralization
#' centr_betw(g, directed = FALSE)$centralization
#' centr_eigen(g, mode = "all")$centralization
centr_clo <- function(
  graph,
  ...,
  mode = c("out", "in", "all", "total"),
  normalized = TRUE
) {
  # BEGIN GENERATED ARG_HANDLE: centr_clo, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: centr_clo(graph, mode, normalized)
    .old_signature <- function(mode, normalized, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn centr_clo}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn centr_clo}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(mode)) base::c(mode = "mode"),
        if (!base::missing(normalized)) base::c(normalized = "normalized")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(mode)) "mode",
      if (!base::missing(normalized)) "normalized"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("mode", "normalized")[base::pmatch(.arg_tags, base::c("mode", "normalized"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `centr_clo()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  centr_clo(", base::paste(base::c("graph", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    centr_clo(", base::paste(base::c("graph", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  centralization_closeness_impl(
    graph = graph,
    mode = mode,
    normalized = normalized
  )
}

#' Theoretical maximum for closeness centralization
#'
#' See [centralize()] for a summary of graph centralization.
#'
#' @param graph The input graph. It can also be `NULL` if
#'   `n` is given.
#' @param n The number of vertices. This is ignored if the graph is
#'   given.
#' @param nodes `r lifecycle::badge("deprecated")` Use `n` instead.
#' @inheritParams rlang::args_dots_empty
#' @param mode This is the same as the `mode` argument of
#'   `closeness()`. Ignored if an undirected graph is given.
#' @return Real scalar, the theoretical maximum (unnormalized) graph
#'   closeness centrality score for graphs with given order and other
#'   parameters.
#'
#' @family centralization related
#'
#' @export
#'
#' @examples
#' # A BA graph is quite centralized
#' g <- sample_pa(1000, m = 4, directed = TRUE)
#' centr_clo(g, normalized = FALSE)$centralization %>%
#'   `/`(centr_clo_tmax(g))
#' centr_clo(g, normalized = TRUE)$centralization
centr_clo_tmax <- function(
  graph = NULL,
  n = 0,
  ...,
  mode = c("out", "in", "all", "total"),
  nodes = deprecated()
) {
  # BEGIN GENERATED ARG_HANDLE: centr_clo_tmax, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (!base::missing(nodes)) {
    # Pre-3.0.0 signature: centr_clo_tmax(graph, nodes, mode)
    .legacy_signature <- function(graph, nodes, mode, ...) {
      base::list(env = base::environment(), n_extra = ...length(), extra = base::as.character(base::names(base::substitute(...()))), recovered = base::c(
        if (!base::missing(graph)) base::c(graph = "graph"),
        if (!base::missing(nodes)) base::c(n = "nodes"),
        if (!base::missing(mode)) base::c(mode = "mode")
      ))
    }
    .arg_call <- base::sys.call()
    .arg_call[[1L]] <- .legacy_signature
    .arg_handle <- base::eval(.arg_call, base::parent.frame())
    .arg_extra <- .arg_handle$extra
    if (.arg_handle$n_extra > base::sum(base::nzchar(.arg_extra))) cli::cli_abort("Too many arguments passed to {.fn centr_clo_tmax}.")
    .arg_explicit <- base::c("graph", "n", "mode", "nodes")[base::pmatch(.arg_extra, base::c("graph", "n", "mode", "nodes"), duplicates.ok = TRUE)]
    if (base::anyNA(.arg_explicit)) cli::cli_abort("Unexpected argument passed to {.fn centr_clo_tmax}: {.arg {(.arg_extra[base::is.na(.arg_explicit)])}}.")
    .arg_recovered <- .arg_handle$recovered
    .arg_names <- base::names(.arg_recovered)
    .arg_conflict <- base::intersect(.arg_names, .arg_explicit)
    if (base::length(.arg_conflict) > 0L) {
      .arg_conflict <- .arg_conflict[[1L]]
      .arg_via <- .arg_recovered[[.arg_conflict]]
      cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn centr_clo_tmax} was supplied more than once.", i = if (base::is.element(.arg_via, base::names(.arg_call))) "It was also supplied via its legacy name {.arg {(.arg_via)}}." else "It was also passed by position, as {.arg {(.arg_via)}} of the old signature."))
    }
    for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
    if (!base::missing(nodes)) lifecycle::deprecate_soft("3.0.0", "centr_clo_tmax(nodes = )", "centr_clo_tmax(n = )")
    .arg_tail <- .arg_recovered[base::is.element(.arg_recovered, base::c("mode"))]
    .arg_tail <- .arg_tail[!base::is.element(.arg_tail, base::names(.arg_call)) | base::names(.arg_tail) != .arg_tail]
    if (base::length(.arg_tail) > 0L) {
      .arg_shown <- base::ifelse(base::is.element(.arg_tail, base::names(.arg_call)), base::paste0(.arg_tail, " = "), .arg_tail)
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `centr_clo_tmax()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  centr_clo_tmax(", base::paste(base::c("graph", "n", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    centr_clo_tmax(", base::paste(base::c("graph", "n", base::paste0(base::names(.arg_tail), " = ")), collapse = ", "), ")")
        )
      )
    }
  } else if (...length() > 0L) {
    # Pre-3.0.0 signature: centr_clo_tmax(graph, nodes, mode)
    .old_signature <- function(mode, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn centr_clo_tmax}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn centr_clo_tmax}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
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
        what = base::I("Calling `centr_clo_tmax()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  centr_clo_tmax(", base::paste(base::c("graph", "n", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    centr_clo_tmax(", base::paste(base::c("graph", "n", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  centralization_closeness_tmax_impl(
    graph = graph,
    nodes = n,
    mode = mode
  )
}

#' Centralize a graph according to the eigenvector centrality of vertices
#'
#' See [centralize()] for a summary of graph centralization.
#'
#' @param graph The input graph.
#' @inheritParams rlang::args_dots_empty
#' @param mode How to treat edge directions in directed graphs,
#'   see [eigen_centrality()].
#'   The default `"all"` will change to `"out"` in a later release.
#' @param directed `r lifecycle::badge("deprecated")` Use `mode` instead:
#'   `directed = TRUE` is `mode = "out"`, `directed = FALSE` is `mode = "all"`.
#' @param scale `r lifecycle::badge("defunct")` Passing it is an error. Computing
#' eigenvector centralization requires normalized eigenvector centrality scores.
#' @param options This is passed to [eigen_centrality()], the options
#'   for the ARPACK eigensolver. `NULL` means [arpack_defaults()].
#' @inheritParams centr_degree
#' @return A named list with the following components:
#'   \describe{
#'     \item{vector}{
#'       The node-level centrality scores.
#'     }
#'     \item{value}{
#'       The corresponding eigenvalue.
#'     }
#'     \item{options}{
#'       ARPACK options, see the return value of [eigen_centrality()] for details.
#'     }
#'     \item{centralization}{
#'       The graph level centrality index.
#'     }
#'     \item{theoretical_max}{
#'       The same as above, the theoretical maximum centralization score
#'       for a graph with the same number of vertices.
#'     }
#'   }
#'
#' @family centralization related
#'
#' @export
#'
#' @examples
#' # A BA graph is quite centralized
#' g <- sample_pa(1000, m = 4, directed = TRUE)
#' centr_degree(g, mode = "all")$centralization
#' centr_clo(g, mode = "all")$centralization
#' centr_betw(g, directed = FALSE)$centralization
#' centr_eigen(g, mode = "all")$centralization
#'
#' # The most centralized graph according to eigenvector centrality
#' g0 <- make_graph(c(2, 1), n = 10, dir = FALSE)
#' g1 <- make_star(10, mode = "undirected")
#' centr_eigen(g0)$centralization
#' centr_eigen(g1)$centralization
centr_eigen <- function(
  graph,
  ...,
  mode = c("all", "out", "in", "total"),
  options = NULL,
  normalized = TRUE,
  directed = deprecated(),
  scale = deprecated()
) {
  # BEGIN GENERATED ARG_HANDLE: centr_eigen, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: centr_eigen(graph, directed, scale, options, normalized)
    .old_signature <- function(directed, scale, options, normalized, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn centr_eigen}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn centr_eigen}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(directed)) base::c(directed = "directed"),
        if (!base::missing(scale)) base::c(scale = "scale"),
        if (!base::missing(options)) base::c(options = "options"),
        if (!base::missing(normalized)) base::c(normalized = "normalized")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(directed)) "directed",
      if (!base::missing(scale)) "scale",
      if (!base::missing(options)) "options",
      if (!base::missing(normalized)) "normalized"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("directed", "scale", "options", "normalized")[base::pmatch(.arg_tags, base::c("directed", "scale", "options", "normalized"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `centr_eigen()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  centr_eigen(", base::paste(base::c("graph", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    centr_eigen(", base::paste(base::c("graph", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  if (is.null(options)) {
    options <- arpack_defaults()
  }
  if (lifecycle::is_present(scale)) {
    lifecycle::deprecate_stop(
      "3.0.0",
      "centr_eigen(scale = )",
      details = "Scores are always scaled so that the largest one is 1."
    )
  }

  if (lifecycle::is_present(directed)) {
    mode <- directed_to_mode("centr_eigen", directed, missing(mode))
  } else if (missing(mode)) {
    warn_mode_default(graph, "centr_eigen")
  }

  centralization_eigenvector_centrality_impl(
    graph = graph,
    mode = mode,
    options = options,
    normalized = normalized
  )
}

#' Theoretical maximum for eigenvector centralization
#'
#' See [centralize()] for a summary of graph centralization.
#'
#' @param graph The input graph. It can also be `NULL`, if
#'   `n` is given.
#' @param n The number of vertices. This is ignored if the graph is
#'   given.
#' @param nodes `r lifecycle::badge("deprecated")` Use `n` instead.
#' @inheritParams rlang::args_dots_empty
#' @param mode How to treat edge directions in directed graphs,
#'   see [eigen_centrality()].
#'   The default `"all"` will change to `"out"` in a later release.
#' @param directed `r lifecycle::badge("deprecated")` Use `mode` instead:
#'   `directed = TRUE` is `mode = "out"`, `directed = FALSE` is `mode = "all"`.
#' @param scale `r lifecycle::badge("defunct")` Passing it is an error. Computing
#' eigenvector centralization requires normalized eigenvector centrality scores.
#' @return Real scalar, the theoretical maximum (unnormalized) graph
#'   eigenvector centrality score for graphs with given vertex count and
#'   other parameters.
#'
#' @family centralization related
#'
#' @export
#'
#' @examples
#' # A BA graph is quite centralized
#' g <- sample_pa(1000, m = 4, directed = TRUE)
#' centr_eigen(g, normalized = FALSE, mode = "all")$centralization %>%
#'   `/`(centr_eigen_tmax(g, mode = "all"))
#' centr_eigen(g, normalized = TRUE, mode = "all")$centralization
centr_eigen_tmax <- function(
  graph = NULL,
  n = 0,
  ...,
  mode = c("all", "out", "in", "total"),
  directed = deprecated(),
  scale = deprecated(),
  nodes = deprecated()
) {
  # BEGIN GENERATED ARG_HANDLE: centr_eigen_tmax, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (!base::missing(nodes)) {
    # Pre-3.0.0 signature: centr_eigen_tmax(graph, nodes, directed, scale)
    .legacy_signature <- function(graph, nodes, directed, scale, ...) {
      base::list(env = base::environment(), n_extra = ...length(), extra = base::as.character(base::names(base::substitute(...()))), recovered = base::c(
        if (!base::missing(graph)) base::c(graph = "graph"),
        if (!base::missing(nodes)) base::c(n = "nodes"),
        if (!base::missing(directed)) base::c(directed = "directed"),
        if (!base::missing(scale)) base::c(scale = "scale")
      ))
    }
    .arg_call <- base::sys.call()
    .arg_call[[1L]] <- .legacy_signature
    .arg_handle <- base::eval(.arg_call, base::parent.frame())
    .arg_extra <- .arg_handle$extra
    if (.arg_handle$n_extra > base::sum(base::nzchar(.arg_extra))) cli::cli_abort("Too many arguments passed to {.fn centr_eigen_tmax}.")
    .arg_explicit <- base::c("graph", "n", "mode", "directed", "scale", "nodes")[base::pmatch(.arg_extra, base::c("graph", "n", "mode", "directed", "scale", "nodes"), duplicates.ok = TRUE)]
    if (base::anyNA(.arg_explicit)) cli::cli_abort("Unexpected argument passed to {.fn centr_eigen_tmax}: {.arg {(.arg_extra[base::is.na(.arg_explicit)])}}.")
    .arg_recovered <- .arg_handle$recovered
    .arg_names <- base::names(.arg_recovered)
    .arg_conflict <- base::intersect(.arg_names, .arg_explicit)
    if (base::length(.arg_conflict) > 0L) {
      .arg_conflict <- .arg_conflict[[1L]]
      .arg_via <- .arg_recovered[[.arg_conflict]]
      cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn centr_eigen_tmax} was supplied more than once.", i = if (base::is.element(.arg_via, base::names(.arg_call))) "It was also supplied via its legacy name {.arg {(.arg_via)}}." else "It was also passed by position, as {.arg {(.arg_via)}} of the old signature."))
    }
    for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
    if (!base::missing(nodes)) lifecycle::deprecate_soft("3.0.0", "centr_eigen_tmax(nodes = )", "centr_eigen_tmax(n = )")
    .arg_tail <- .arg_recovered[base::is.element(.arg_recovered, base::c("directed", "scale"))]
    .arg_tail <- .arg_tail[!base::is.element(.arg_tail, base::names(.arg_call)) | base::names(.arg_tail) != .arg_tail]
    if (base::length(.arg_tail) > 0L) {
      .arg_shown <- base::ifelse(base::is.element(.arg_tail, base::names(.arg_call)), base::paste0(.arg_tail, " = "), .arg_tail)
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `centr_eigen_tmax()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  centr_eigen_tmax(", base::paste(base::c("graph", "n", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    centr_eigen_tmax(", base::paste(base::c("graph", "n", base::paste0(base::names(.arg_tail), " = ")), collapse = ", "), ")")
        )
      )
    }
  } else if (...length() > 0L) {
    # Pre-3.0.0 signature: centr_eigen_tmax(graph, nodes, directed, scale)
    .old_signature <- function(directed, scale, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn centr_eigen_tmax}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn centr_eigen_tmax}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(directed)) base::c(directed = "directed"),
        if (!base::missing(scale)) base::c(scale = "scale")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(directed)) "directed",
      if (!base::missing(scale)) "scale"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("directed", "scale")[base::pmatch(.arg_tags, base::c("directed", "scale"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `centr_eigen_tmax()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  centr_eigen_tmax(", base::paste(base::c("graph", "n", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    centr_eigen_tmax(", base::paste(base::c("graph", "n", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  if (lifecycle::is_present(scale)) {
    lifecycle::deprecate_stop(
      "3.0.0",
      "centr_eigen_tmax(scale = )",
      details = "Scores are always scaled so that the largest one is 1."
    )
  }

  if (lifecycle::is_present(directed)) {
    mode <- directed_to_mode("centr_eigen_tmax", directed, missing(mode))
  } else if (missing(mode)) {
    warn_mode_default(graph, "centr_eigen_tmax")
  }

  centralization_eigenvector_centrality_tmax_impl(
    graph = graph,
    nodes = n,
    mode = mode
  )
}

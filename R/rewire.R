## -----------------------------------------------------------------------
##
##   IGraph R package
##   Copyright (C) 2014  Gabor Csardi <csardi.gabor@gmail.com>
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

#' Rewiring edges of a graph
#'
#' See the links below for the implemented rewiring methods.
#'
#' @param graph The graph to rewire
#' @param with A function call to one of the rewiring methods,
#'   see details below.
#' @return The rewired graph.
#'
#' @family rewiring functions
#' @export rewire
#' @examples
#' g <- make_ring(10)
#' g %>%
#'   rewire(each_edge(p = 0.1, loops = FALSE)) %>%
#'   plot(layout = layout_in_circle)
#' print_all(rewire(g, with = keeping_degseq(n_iter = vcount(g) * 10)))
rewire <- function(graph, with) {
  if (!is(with, "igraph_rewiring_method")) {
    cli::cli_abort(
      "{.arg with} must be an igraph rewiring method,
      not {.obj_type_friendly {with}}."
    )
  }
  do_call(with$fun, list(graph), .args = with$args)
}

#' Graph rewiring while preserving the degree distribution
#'
#' This function can be used together with [rewire()] to
#' randomly rewire the edges while preserving the original graph's degree
#' distribution.
#'
#' The rewiring algorithm chooses two arbitrary edges in each step ((a,b)
#' and (c,d)) and substitutes them with (a,d) and (c,b), if they not
#' already exists in the graph. The algorithm does not create multiple
#' edges.
#'
#' @param loops Whether to allow destroying and creating loop edges.
#' @param n_iter Number of rewiring trials to perform.
#' @param niter `r lifecycle::badge("deprecated")` Use `n_iter` instead.
#'
#' @author Tamas Nepusz \email{ntamas@@gmail.com} and Gabor Csardi
#' \email{csardi.gabor@@gmail.com}
#' @family rewiring functions
#' @seealso [sample_degseq()]
#' @export
#' @keywords graphs
#' @examples
#' g <- make_ring(10)
#' g %>%
#'   rewire(keeping_degseq(n_iter = 20)) %>%
#'   degree()
#' print_all(rewire(g, with = keeping_degseq(n_iter = vcount(g) * 10)))
keeping_degseq <- function(loops = FALSE, n_iter = 100, niter = deprecated()) {
  if (lifecycle::is_present(niter)) {
    if (!missing(n_iter)) {
      cli::cli_abort(c(
        "Argument {.arg n_iter} of {.fn keeping_degseq} was supplied more than once.",
        i = "It was also supplied via its legacy name {.arg niter}."
      ))
    }
    lifecycle::deprecate_soft(
      "3.0.0",
      "keeping_degseq(niter = )",
      "keeping_degseq(n_iter = )"
    )
    n_iter <- niter
  }

  method <- list(
    fun = rewire_keeping_degseq,
    args = list(loops = loops, niter = n_iter)
  )
  add_class(method, "igraph_rewiring_method")
}

rewire_keeping_degseq <- function(graph, loops, niter) {
  loops <- as.logical(loops)
  # Upstream (igraph@2bd0802) takes the edge types to allow instead of a
  # rewiring mode: "loops" for what was "simple_loops".
  allowed_edge_types <- if (loops) "loops" else "simple"

  rewire_impl(
    rewire = graph,
    n = niter,
    allowed_edge_types = allowed_edge_types
  )
}

#' Rewires the endpoints of the edges of a graph to a random vertex
#'
#' This function can be used together with [rewire()].
#' This method rewires the endpoints of the edges with a constant probability
#' uniformly randomly to a new vertex in a graph.
#'
#' Note that this method might create graphs with multiple and/or loop edges.
#'
#' @param prob The rewiring probability, a real number between zero and one.
#' @inheritParams rlang::args_dots_empty
#' @param loops Logical, whether loop edges are allowed in the rewired
#'   graph.
#' @param multiple Logical, whether multiple edges are allowed in the
#'   generated graph.
#' @param mode Character string, specifies which endpoint of the edges to rewire
#'   in directed graphs. \sQuote{all} rewires both endpoints, \sQuote{in} rewires
#'   the start (tail) of each directed edge, \sQuote{out} rewires the end (head)
#'   of each directed edge. Ignored for undirected graphs.
#'
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @family rewiring functions
#' @export
#' @keywords graphs
#' @examples
#'
#' # Some random shortcuts shorten the distances on a lattice
#' g <- make_lattice(length = 100, dim = 1, nei = 5)
#' mean_distance(g)
#' g <- rewire(g, each_edge(prob = 0.05))
#' mean_distance(g)
#'
#' # Rewiring the start of each directed edge preserves the in-degree distribution
#' # but not the out-degree distribution
#' g <- sample_pa(1000, directed = TRUE)
#' g2 <- g %>% rewire(each_edge(mode = "in", multiple = TRUE, prob = 0.2))
#' degree(g, mode = "in") == degree(g2, mode = "in")
each_edge <- function(
  prob,
  ...,
  loops = FALSE,
  multiple = FALSE,
  mode = c("all", "out", "in", "total")
) {
  # BEGIN GENERATED ARG_HANDLE: each_edge, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    .arg_ambiguous <- base::intersect(base::names(base::substitute(...())), base::c("m"))
    if (base::length(.arg_ambiguous) > 0L) cli::cli_abort("Argument {.arg {(.arg_ambiguous[[1L]])}} matches multiple arguments of {.fn each_edge}.")
    # Pre-3.0.0 signature: each_edge(prob, loops, multiple, mode)
    .old_signature <- function(loops, multiple, mode, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn each_edge}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn each_edge}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(loops)) base::c(loops = "loops"),
        if (!base::missing(multiple)) base::c(multiple = "multiple"),
        if (!base::missing(mode)) base::c(mode = "mode")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(loops)) "loops",
      if (!base::missing(multiple)) "multiple",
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
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("loops", "multiple", "mode")[base::pmatch(.arg_tags, base::c("loops", "multiple", "mode"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `each_edge()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  each_edge(", base::paste(base::c("prob", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    each_edge(", base::paste(base::c("prob", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  mode <- igraph_match_arg(mode)
  multiple <- as.logical(multiple)
  if (mode != "all" && mode != "total") {
    if (!multiple) {
      cli::cli_abort(
        '{.code multiple = FALSE} is not supported
         when {.code mode != "all"}'
      )
    }
    method <- list(
      fun = rewire_each_directed_edge,
      args = list(prob = prob, loops = loops, mode = mode)
    )
  } else {
    method <- list(
      fun = rewire_each_edge,
      args = list(prob = prob, loops = loops, multiple = multiple)
    )
  }
  add_class(method, "igraph_rewiring_method")
}

rewire_each_edge <- function(graph, prob, loops, multiple) {
  # Upstream (igraph@eb3a92b) takes the edge types to allow as one switch
  # instead of `loops` and `multiple`.
  loops <- as.logical(loops)
  multiple <- as.logical(multiple)
  allowed_edge_types <- if (loops && multiple) {
    "all"
  } else if (loops) {
    "loops"
  } else if (multiple) {
    "multi"
  } else {
    "simple"
  }
  rewire_edges_impl(
    graph = graph,
    prob = prob,
    allowed_edge_types = allowed_edge_types
  )
}

rewire_each_directed_edge <- function(graph, prob, loops, mode) {
  rewire_directed_edges_impl(
    graph = graph,
    prob = prob,
    loops = loops,
    mode = mode
  )
}

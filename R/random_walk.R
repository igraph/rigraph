#' Random walk on a graph
#'
#' `random_walk()` performs a random walk on the graph and returns the
#' vertices that the random walk passed through. `random_edge_walk()`
#' is the same but returns the edges that that random walk passed through.
#'
#' Do a random walk. From the given start vertex, take the given number of
#' steps, choosing an edge from the actual vertex uniformly randomly. Edge
#' directions are observed in directed graphs (see the `mode` argument
#' as well). Multiple and loop edges are also observed.
#'
#' For igraph < 1.6.0, `random_walk()` counted steps differently,
#' and returned a sequence of length `steps` instead of `steps + 1`.
#' This has changed to improve consistency with the underlying C library.
#'
#' @param graph The input graph, might be undirected or directed.
#' @param start The start vertex.
#' @param steps The number of steps to make.
#' @inheritParams rlang::args_dots_empty
#' @param weights The edge weights. Larger edge weights increase the
#'   probability that an edge is selected by the random walker. In other
#'   words, larger edge weights correspond to stronger connections. The
#'   \sQuote{weight} edge attribute is used if present. Supply
#'   \sQuote{`NA`} here if you want to ignore the \sQuote{weight} edge
#'   attribute.
#' @param mode How to follow directed edges. `"out"` steps along the
#'   edge direction, `"in"` is opposite to that. `"all"` ignores
#'   edge directions. This argument is ignored for undirected graphs.
#' @param stuck What to do if the random walk gets stuck. `"return"`
#'   returns the partial walk, `"error"` raises an error.
#' @return For `random_walk()`, a vertex sequence of length `steps + 1`
#'   containing the vertices along the walk, starting with `start`.
#'   For `random_edge_walk()`, an edge sequence of length `steps` containing
#'   the edges along the walk.
#' @family random_walk
#' @export
#' @examples
#' ## Stationary distribution of a Markov chain
#' g <- make_ring(10, directed = TRUE) %u%
#'   make_star(11, center = 11, mode = "in") + edge(11, 1)
#'
#' ec <- eigen_centrality(g, directed = TRUE)$vector
#' pg <- page_rank(g, damping = 0.999)$vector
#' w <- random_walk(g, start = 1, steps = 10000)
#'
#' ## These are similar, but not exactly the same
#' cor(table(w), ec)
#'
#' ## But these are (almost) the same
#' cor(table(w), pg)
random_walk <- function(
  graph,
  start,
  steps,
  ...,
  weights = NULL,
  mode = c("out", "in", "all", "total"),
  stuck = c("return", "error")
) {
  # BEGIN GENERATED ARG_HANDLE: random_walk, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: random_walk(graph, start, steps, weights, mode, stuck)
    .old_signature <- function(weights, mode, stuck, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn random_walk}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn random_walk}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(weights)) base::c(weights = "weights"),
        if (!base::missing(mode)) base::c(mode = "mode"),
        if (!base::missing(stuck)) base::c(stuck = "stuck")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(weights)) "weights",
      if (!base::missing(mode)) "mode",
      if (!base::missing(stuck)) "stuck"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("weights", "mode", "stuck")[base::pmatch(.arg_tags, base::c("weights", "mode", "stuck"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `random_walk()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  random_walk(", base::paste(base::c("graph", "start", "steps", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    random_walk(", base::paste(base::c("graph", "start", "steps", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  mode <- match.arg(mode)
  stuck <- match.arg(stuck)
  out <- random_walk_impl(
    graph = graph,
    start = start,
    steps = steps,
    weights = weights,
    mode = mode,
    stuck = stuck
  )

  # FIXME: Support returning the full structure
  out$vertices
}

#' @rdname random_walk
#' @inheritParams rlang::args_dots_empty
#' @export
random_edge_walk <- function(
  graph,
  start,
  steps,
  ...,
  weights = NULL,
  mode = c("out", "in", "all", "total"),
  stuck = c("return", "error")
) {
  # BEGIN GENERATED ARG_HANDLE: random_edge_walk, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: random_edge_walk(graph, start, steps, weights, mode, stuck)
    .old_signature <- function(weights, mode, stuck, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn random_edge_walk}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn random_edge_walk}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(weights)) base::c(weights = "weights"),
        if (!base::missing(mode)) base::c(mode = "mode"),
        if (!base::missing(stuck)) base::c(stuck = "stuck")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(weights)) "weights",
      if (!base::missing(mode)) "mode",
      if (!base::missing(stuck)) "stuck"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("weights", "mode", "stuck")[base::pmatch(.arg_tags, base::c("weights", "mode", "stuck"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `random_edge_walk()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  random_edge_walk(", base::paste(base::c("graph", "start", "steps", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    random_edge_walk(", base::paste(base::c("graph", "start", "steps", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  mode <- match.arg(mode)
  stuck <- match.arg(stuck)
  out <- random_walk_impl(
    graph = graph,
    start = start,
    steps = steps,
    weights = weights,
    mode = mode,
    stuck = stuck
  )

  # FIXME: Support returning the full structure
  out$edges
}

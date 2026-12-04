#' Similarity measures of two vertices
#'
#' These functions calculates similarity scores for vertices based on their
#' connection patterns.
#'
#' @details
#' The Jaccard similarity coefficient of two vertices is the number of common
#' neighbors divided by the number of vertices that are neighbors of at least
#' one of the two vertices being considered. The `jaccard` method
#' calculates the pairwise Jaccard similarities for some (or all) of the
#' vertices.
#'
#' The Dice similarity coefficient of two vertices is twice the number of
#' common neighbors divided by the sum of the degrees of the vertices.
#' Methof `dice` calculates the pairwise Dice similarities for some
#' (or all) of the vertices.
#'
#' The inverse log-weighted similarity of two vertices is the number of their
#' common neighbors, weighted by the inverse logarithm of their degrees.  It is
#' based on the assumption that two vertices should be considered more similar
#' if they share a low-degree common neighbor, since high-degree common
#' neighbors are more likely to appear even by pure chance.  Isolated vertices
#' will have zero similarity to any other vertex.  Self-similarities are not
#' calculated.  See the following paper for more details: Lada A. Adamic and
#' Eytan Adar: Friends and neighbors on the Web. Social Networks,
#' 25(3):211-230, 2003.
#'
#' @param graph The input graph.
#' @param vertices The vertex IDs for which the similarity is calculated. The
#'   default `NULL` selects all vertices.
#' @param vids `r lifecycle::badge("deprecated")` Use `vertices` instead.
#' @inheritParams rlang::args_dots_empty
#' @param mode The type of neighboring vertices to use for the calculation,
#'   possible values: \sQuote{`out`}, \sQuote{`in`},
#'   \sQuote{`all`}.
#' @param loops Whether to include vertices themselves in the neighbor
#'   sets.
#' @param measure The method to use.
#' @return A `length(vertices)` by `length(vertices)` numeric matrix
#'   containing the similarity scores. This argument is ignored by the
#'   `invlogweighted` method.
#' @author Tamas Nepusz \email{ntamas@@gmail.com} and Gabor Csardi
#'   \email{csardi.gabor@@gmail.com} for the manual page.
#' @references Lada A. Adamic and Eytan Adar: Friends and neighbors on the Web.
#'   *Social Networks*, 25(3):211-230, 2003.
#' @keywords graphs
#' @family similarity
#' @family cocitation
#' @export
#' @examples
#'
#' g <- make_ring(5)
#' similarity(g, measure = "dice")
#' similarity(g, measure = "jaccard")
similarity <- function(
  graph,
  vertices = NULL,
  ...,
  mode = c(
    "all",
    "out",
    "in",
    "total"
  ),
  loops = FALSE,
  measure = c(
    "jaccard",
    "dice",
    "invlogweighted"
  ),
  vids = deprecated()
) {
  # BEGIN GENERATED ARG_HANDLE: similarity, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (!base::missing(vids)) {
    # Pre-3.0.0 signature: similarity(graph, vids, mode, loops, method)
    .legacy_signature <- function(graph, vids, mode, loops, method, ...) {
      base::list(env = base::environment(), n_extra = ...length(), extra = base::as.character(base::names(base::substitute(...()))), recovered = base::c(
        if (!base::missing(graph)) base::c(graph = "graph"),
        if (!base::missing(vids)) base::c(vertices = "vids"),
        if (!base::missing(mode)) base::c(mode = "mode"),
        if (!base::missing(loops)) base::c(loops = "loops"),
        if (!base::missing(method)) base::c(measure = "method")
      ))
    }
    .arg_call <- base::sys.call()
    .arg_call[[1L]] <- .legacy_signature
    .arg_handle <- base::eval(.arg_call, base::parent.frame())
    .arg_extra <- .arg_handle$extra
    if (.arg_handle$n_extra > base::sum(base::nzchar(.arg_extra))) cli::cli_abort("Too many arguments passed to {.fn similarity}.")
    .arg_explicit <- base::c("graph", "vertices", "mode", "loops", "measure", "vids")[base::pmatch(.arg_extra, base::c("graph", "vertices", "mode", "loops", "measure", "vids"), duplicates.ok = TRUE)]
    if (base::anyNA(.arg_explicit)) cli::cli_abort("Unexpected argument passed to {.fn similarity}: {.arg {(.arg_extra[base::is.na(.arg_explicit)])}}.")
    .arg_recovered <- .arg_handle$recovered
    .arg_names <- base::names(.arg_recovered)
    .arg_conflict <- base::intersect(.arg_names, .arg_explicit)
    if (base::length(.arg_conflict) > 0L) {
      .arg_conflict <- .arg_conflict[[1L]]
      .arg_via <- .arg_recovered[[.arg_conflict]]
      cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn similarity} was supplied more than once.", i = if (base::is.element(.arg_via, base::names(.arg_call))) "It was also supplied via its legacy name {.arg {(.arg_via)}}." else "It was also passed by position, as {.arg {(.arg_via)}} of the old signature."))
    }
    for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
    if (!base::missing(vids)) lifecycle::deprecate_soft("3.0.0", "similarity(vids = )", "similarity(vertices = )")
    .arg_tail <- .arg_recovered[base::is.element(.arg_recovered, base::c("mode", "loops", "method"))]
    .arg_tail <- .arg_tail[!base::is.element(.arg_tail, base::names(.arg_call)) | base::names(.arg_tail) != .arg_tail]
    if (base::length(.arg_tail) > 0L) {
      .arg_shown <- base::ifelse(base::is.element(.arg_tail, base::names(.arg_call)), base::paste0(.arg_tail, " = "), .arg_tail)
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `similarity()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  similarity(", base::paste(base::c("graph", "vertices", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    similarity(", base::paste(base::c("graph", "vertices", base::paste0(base::names(.arg_tail), " = ")), collapse = ", "), ")")
        )
      )
    }
  } else if (...length() > 0L) {
    .arg_forbidden <- base::intersect(base::names(base::sys.call()), base::c("v"))
    if (base::length(.arg_forbidden) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_forbidden)}} matches multiple formal arguments of {.fn similarity}.", i = "Spell out the full argument name."))
    .arg_ambiguous <- base::intersect(base::names(base::substitute(...())), base::c("m"))
    if (base::length(.arg_ambiguous) > 0L) cli::cli_abort("Argument {.arg {(.arg_ambiguous[[1L]])}} matches multiple arguments of {.fn similarity}.")
    # Pre-3.0.0 signature: similarity(graph, vids, mode, loops, method)
    .old_signature <- function(mode, loops, method, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn similarity}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn similarity}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(mode)) base::c(mode = "mode"),
        if (!base::missing(loops)) base::c(loops = "loops"),
        if (!base::missing(method)) base::c(measure = "method")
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
      .arg_conflict <- base::intersect(.arg_names, base::c(
        if (!base::missing(measure)) "measure"
      ))
      if (base::length(.arg_conflict) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn similarity} was supplied more than once.", i = "Pass it exactly once, by its new name {.arg {(.arg_conflict)}}."))
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("mode", "loops", "method")[base::pmatch(.arg_tags, base::c("mode", "loops", "method"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `similarity()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  similarity(", base::paste(base::c("graph", "vertices", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    similarity(", base::paste(base::c("graph", "vertices", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  if (is.null(vertices)) {
    vertices <- V(graph)
  }

  measure <- igraph_match_arg(measure)
  if (measure == "jaccard") {
    similarity_jaccard_impl(
      graph = graph,
      vids = vertices,
      mode = mode,
      loops = loops
    )
  } else if (measure == "dice") {
    similarity_dice_impl(
      graph = graph,
      vids = vertices,
      mode = mode,
      loops = loops
    )
  } else if (measure == "invlogweighted") {
    similarity_inverse_log_weighted_impl(
      graph = graph,
      vids = vertices,
      mode = mode
    )
  }
}

#' Similarity measures of two vertices (Jaccard)
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' Please use [similarity()] with `measure = "jaccard"` instead.
#' @inheritParams similarity
#' @keywords internal
#' @export
similarity.jaccard <- function(
  graph,
  vids = V(graph),
  mode = c("all", "out", "in", "total"),
  loops = FALSE
) {
  lifecycle::deprecate_warn(
    "2.1.0",
    "similarity.jaccard()",
    "similarity(method)",
    details = 'similarity(method = "jaccard")'
  )

  similarity(
    graph = graph,
    vertices = vids,
    mode = mode,
    loops = loops,
    method = "jaccard"
  )
}

#' Similarity measures of two vertices (Dice)
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' Please use [similarity()] with `measure = "dice"` instead.
#' @inheritParams similarity
#' @keywords internal
#' @export
similarity.dice <- function(
  graph,
  vids = V(graph),
  mode = c("all", "out", "in", "total"),
  loops = FALSE
) {
  lifecycle::deprecate_warn(
    "2.1.0",
    "similarity.dice()",
    "similarity(method)",
    details = 'similarity(method = "dice")'
  )

  similarity(
    graph = graph,
    vertices = vids,
    mode = mode,
    loops = loops,
    method = "dice"
  )
}

#' Similarity measures of two vertices (inverse log-weighted)
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' Please use [similarity()] with `measure = "invlogweighted"` instead.
#' @inheritParams similarity
#' @keywords internal
#' @export
similarity.invlogweighted <- function(
  graph,
  vids = V(graph),
  mode = c("all", "out", "in", "total")
) {
  lifecycle::deprecate_warn(
    "2.1.0",
    "similarity.invlogweighted()",
    "similarity(method)",
    details = 'similarity(method = "invlogweighted")'
  )

  similarity(
    graph = graph,
    vertices = vids,
    mode = mode,
    method = "invlogweighted"
  )
}

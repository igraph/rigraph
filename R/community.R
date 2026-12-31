#' Community structure via short random walks
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `walktrap.community()` was renamed to [cluster_walktrap()] to create a more
#' consistent API.
#' @inheritParams cluster_walktrap
#' @keywords internal
#' @export
walktrap.community <- function(
  graph,
  weights = NULL,
  steps = 4,
  merges = TRUE,
  modularity = TRUE,
  membership = TRUE
) {
  # nocov start
  lifecycle::deprecate_warn(
    "2.0.0",
    "walktrap.community()",
    "cluster_walktrap()"
  )
  cluster_walktrap(
    graph = graph,
    weights = weights,
    steps = steps,
    merges = merges,
    modularity = modularity,
    membership = membership
  )
} # nocov end

#' Finding communities in graphs based on statistical meachanics
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `spinglass.community()` was renamed to [cluster_spinglass()] to create a more
#' consistent API.
#' @inheritParams cluster_spinglass
#' @keywords internal
#' @export
spinglass.community <- function(
  graph,
  weights = NULL,
  vertex = NULL,
  spins = 25,
  parupdate = FALSE,
  start.temp = 1,
  stop.temp = 0.01,
  cool.fact = 0.99,
  update.rule = c("config", "random", "simple"),
  gamma = 1.0,
  implementation = c("orig", "neg"),
  gamma.minus = 1.0
) {
  # nocov start
  lifecycle::deprecate_warn(
    "2.0.0",
    "spinglass.community()",
    "cluster_spinglass()"
  )
  cluster_spinglass(
    graph = graph,
    weights = weights,
    vertex = vertex,
    spins = spins,
    parupdate = parupdate,
    start.temp = start.temp,
    stop.temp = stop.temp,
    cool.fact = cool.fact,
    update.rule = update.rule,
    gamma = gamma,
    implementation = implementation,
    gamma.minus = gamma.minus
  )
} # nocov end

#' Finding community structure by multi-level optimization of modularity
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `multilevel.community()` was renamed to [cluster_louvain()] to create a more
#' consistent API.
#' @inheritParams cluster_louvain
#' @keywords internal
#' @export
multilevel.community <- function(graph, weights = NULL, resolution = 1) {
  # nocov start
  lifecycle::deprecate_warn(
    "2.0.0",
    "multilevel.community()",
    "cluster_louvain()"
  )
  cluster_louvain(graph = graph, weights = weights, resolution = resolution)
} # nocov end

#' Community structure detecting based on the leading eigenvector of the community matrix
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `leading.eigenvector.community()` was renamed to [cluster_leading_eigen()] to create a more
#' consistent API.
#' @inheritParams cluster_leading_eigen
#' @keywords internal
#' @export
leading.eigenvector.community <- function(
  graph,
  steps = -1,
  weights = NULL,
  start = NULL,
  options = arpack_defaults(),
  callback = NULL,
  extra = NULL,
  env = parent.frame()
) {
  # nocov start
  lifecycle::deprecate_warn(
    "2.0.0",
    "leading.eigenvector.community()",
    "cluster_leading_eigen()"
  )
  cluster_leading_eigen(
    graph = graph,
    steps = steps,
    weights = weights,
    start = start,
    options = options,
    callback = callback,
    extra = extra,
    env = env
  )
} # nocov end

#' Finding communities based on propagating labels
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `label.propagation.community()` was renamed to [cluster_label_prop()] to create a more
#' consistent API.
#' @inheritParams cluster_label_prop
#' @keywords internal
#' @export
label.propagation.community <- function(
  graph,
  weights = NULL,
  ...,
  mode = c("out", "in", "all"),
  initial = NULL,
  fixed = NULL
) {
  # nocov start
  lifecycle::deprecate_warn(
    "2.0.0",
    "label.propagation.community()",
    "cluster_label_prop()"
  )
  cluster_label_prop(
    graph = graph,
    weights = weights,
    mode = mode,
    initial = initial,
    fixed = fixed,
    ...
  )
} # nocov end

#' Functions to deal with the result of network community detection
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `is.hierarchical()` was renamed to [is_hierarchical()] to create a more
#' consistent API.
#' @inheritParams is_hierarchical
#' @keywords internal
#' @export
is.hierarchical <- function(communities) {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "is.hierarchical()", "is_hierarchical()")
  is_hierarchical(communities = communities)
} # nocov end

#' Infomap community finding
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `infomap.community()` was renamed to [cluster_infomap()] to create a more
#' consistent API.
#' @inheritParams cluster_infomap
#' @param e.weights `r lifecycle::badge("deprecated")` Use `weights` in
#'   [cluster_infomap()] instead.
#' @param v.weights `r lifecycle::badge("deprecated")` Use `vertex_weights` in
#'   [cluster_infomap()] instead.
#' @keywords internal
#' @export
infomap.community <- function(
  graph,
  e.weights = NULL,
  v.weights = NULL,
  nb.trials = 10,
  modularity = TRUE
) {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "infomap.community()", "cluster_infomap()")
  cluster_infomap(
    graph = graph,
    weights = e.weights,
    vertex_weights = v.weights,
    nb.trials = nb.trials,
    modularity = modularity
  )
} # nocov end

#' Community structure via greedy optimization of modularity
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `fastgreedy.community()` was renamed to [cluster_fast_greedy()] to create a more
#' consistent API.
#' @inheritParams cluster_fast_greedy
#' @keywords internal
#' @export
fastgreedy.community <- function(
  graph,
  merges = TRUE,
  modularity = TRUE,
  membership = TRUE,
  weights = NULL
) {
  # nocov start
  lifecycle::deprecate_warn(
    "2.0.0",
    "fastgreedy.community()",
    "cluster_fast_greedy()"
  )
  cluster_fast_greedy(
    graph = graph,
    merges = merges,
    modularity = modularity,
    membership = membership,
    weights = weights
  )
} # nocov end

#' Community structure detection based on edge betweenness
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `edge.betweenness.community()` was renamed to [cluster_edge_betweenness()] to create a more
#' consistent API.
#' @inheritParams cluster_edge_betweenness
#' @keywords internal
#' @export
edge.betweenness.community <- function(
  graph,
  weights = NULL,
  directed = TRUE,
  edge.betweenness = TRUE,
  merges = TRUE,
  bridges = TRUE,
  modularity = TRUE,
  membership = TRUE
) {
  # nocov start
  lifecycle::deprecate_warn(
    "2.0.0",
    "edge.betweenness.community()",
    "cluster_edge_betweenness()"
  )
  cluster_edge_betweenness(
    graph = graph,
    weights = weights,
    directed = directed,
    edge.betweenness = edge.betweenness,
    merges = merges,
    bridges = bridges,
    modularity = modularity,
    membership = membership
  )
} # nocov end

#' Functions to deal with the result of network community detection
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `cutat()` was renamed to [cut_at()] to create a more
#' consistent API.
#' @inheritParams cut_at
#' @keywords internal
#' @export
cutat <- function(communities, no, steps) {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "cutat()", "cut_at()")
  cut_at(communities = communities, no = no, steps = steps)
} # nocov end

#' Contract several vertices into a single one
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `contract.vertices()` was renamed to [contract()] to create a more
#' consistent API.
#' @inheritParams contract
#' @keywords internal
#' @export
contract.vertices <- function(
  graph,
  mapping,
  vertex.attr.comb = igraph_opt("vertex_attr_combine")
) {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "contract.vertices()", "contract()")
  contract(
    graph = graph,
    mapping = mapping,
    vertex_attr_combine = vertex.attr.comb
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

###################################################################
# Community structure
###################################################################

#' Functions to deal with the result of network community detection
#'
#' igraph community detection functions return their results as an object from
#' the `communities` class. This manual page describes the operations of
#' this class.
#'
#' Community structure detection algorithms try to find dense subgraphs in
#' directed or undirected graphs, by optimizing some criteria, and usually
#' using heuristics.
#'
#' igraph implements a number of community detection methods (see them below),
#' all of which return an object of the class `communities`. Because the
#' community structure detection algorithms are different, `communities`
#' objects do not always have the same structure. Nevertheless, they have some
#' common operations, these are documented here.
#'
#' The [print()] generic function is defined for `communities`, it
#' prints a short summary.
#'
#' The `length` generic function call be called on `communities` and
#' returns the number of communities.
#'
#' The `sizes()` function returns the community sizes, in the order of their
#' IDs.
#'
#' `membership()` gives the division of the vertices, into communities. It
#' returns a numeric vector, one value for each vertex, the ID of its
#' community. Community IDs start from one. Note that some algorithms calculate
#' the complete (or incomplete) hierarchical structure of the communities, and
#' not just a single partitioning. For these algorithms typically the
#' membership for the highest modularity value is returned, but see also the
#' manual pages of the individual algorithms.
#'
#' `communities()` is also the name of a function, that returns a list of
#' communities, each identified by their vertices. The vertices will have
#' symbolic names if the `add.vertex.names` igraph option is set, and the
#' graph itself was named. Otherwise numeric vertex IDs are used.
#'
#' `modularity()` gives the modularity score of the partitioning. (See
#' [modularity.igraph()] for details. For algorithms that do not
#' result a single partitioning, the highest modularity value is returned.
#'
#' `algorithm()` gives the name of the algorithm that was used to calculate
#' the community structure.
#'
#' `crossing()` returns a logical vector, with one value for each edge,
#' ordered according to the edge IDs. The value is `TRUE` iff the edge
#' connects two different communities, according to the (best) membership
#' vector, as returned by `membership()`.
#'
#' `is_hierarchical()` checks whether a hierarchical algorithm was used to
#' find the community structure. Some functions only make sense for
#' hierarchical methods (e.g. `merges()`, `cut_at()` and
#' [as.dendrogram()]).
#'
#' `merges()` returns the merge matrix for hierarchical methods. An error
#' message is given, if a non-hierarchical method was used to find the
#' community structure. You can check this by calling `is_hierarchical()` on
#' the `communities` object.
#'
#' `cut_at()` cuts the merge tree of a hierarchical community finding method,
#' at the desired place and returns a membership vector. The desired place can
#' be expressed as the desired number of communities or as the number of merge
#' steps to make. The function gives an error message, if called with a
#' non-hierarchical method.
#'
#' [as.dendrogram()] converts a hierarchical community structure to a
#' `dendrogram` object. It only works for hierarchical methods, and gives
#' an error message to others. See [stats::dendrogram()] for details.
#' It also gives an error for [cluster_leading_eigen()] results:
#' their merges join communities rather than vertices,
#' so they cannot be drawn as a vertex dendrogram;
#' use `membership()` or `cut_at()` for those.
#' The same holds for [stats::as.hclust()], [ape::as.phylo()] and [plot_dendrogram()].
#'
#' [stats::as.hclust()] is similar to [as.dendrogram()], but converts a
#' hierarchical community structure to a `hclust` object.
#'
#' [ape::as.phylo()] converts a hierarchical community structure to a `phylo`
#' object, you will need the `ape` package for this.
#'
#' `show_trace()` works (currently) only for communities found by the leading
#' eigenvector method ([cluster_leading_eigen()]), and
#' returns a character vector that gives the steps performed by the algorithm
#' while finding the communities.
#'
#' `code_len()` is defined for the InfoMAP method
#' ([cluster_infomap()] and returns the code length of the
#' partition.
#'
#' It is possibly to call the [plot()] function on `communities`
#' objects. This will plot the graph (and uses [plot.igraph()]
#' internally), with the communities shown. By default it colores the vertices
#' according to their communities, and also marks the vertex groups
#' corresponding to the communities. It passes additional arguments to
#' [plot.igraph()], please see that and also
#' [igraph.plotting] on how to change the plot.
#'
#' @rdname communities
#' @family community
#' @param communities,x,object A `communities` object, the result of an
#'   igraph community detection function.
#' @param graph An igraph graph object, corresponding to `communities`.
#' @param y An igraph graph object, corresponding to the communities in
#'   `x`.
#' @param no Integer scalar, the desired number of communities. If too low or
#'   two high, then an error message is given. Exactly one of `no` and
#'   `steps` must be supplied.
#' @param steps The number of merge operations to perform to produce the
#'   communities. Exactly one of `no` and `steps` must be supplied.
#' @param col A vector of colors, in any format that is accepted by the regular
#'   R plotting methods. This vector gives the colors of the vertices explicitly.
#' @param mark.groups A list of numeric vectors. The communities can be
#'   highlighted using colored polygons. The groups for which the polygons are
#'   drawn are given here. The default is to use the groups given by the
#'   communities. Supply `NULL` here if you do not want to highlight any
#'   groups.
#' @param edge.color The colors of the edges. By default the edges within
#'   communities are colored green and other edges are red.
#' @param hang Numeric scalar indicating how the height of leaves should be
#'   computed from the heights of their parents; see [plot.hclust()].
#' @param use.modularity Logical, whether to use the modularity values
#'   to define the height of the branches.
#' @param \dots Additional arguments. `plot.communities` passes these to
#'   [plot.igraph()]. The other functions silently ignore
#'   them.
#' @param membership Numeric vector, one value for each vertex, the membership
#'   vector of the community structure. Might also be `NULL` if the
#'   community structure is given in another way, e.g. by a merge matrix.
#' @param algorithm Name of the algorithm that produced the community
#'   structure (character scalar). Default: `NULL`, meaning an unknown algorithm.
#' @param merges Merge matrix of the hierarchical
#'   community structure. See `merges()` below for more information on its
#'   format. Default: `NULL`.
#' @param modularity Numeric scalar or vector, the modularity value of the
#'   community structure. It can also be `NULL`, if the modularity of the
#'   (best) split is not available.
#' @return [print()] returns the `communities` object itself,
#'   invisibly.
#'
#'   `length` returns an integer scalar.
#'
#'   `sizes()` returns a numeric vector.
#'
#'   `membership()` returns a numeric vector, one number for each vertex in
#'   the graph that was the input of the community detection.
#'
#'   `modularity()` returns a numeric scalar.
#'
#'   `algorithm()` returns a character scalar.
#'
#'   `crossing()` returns a logical vector.
#'
#'   `is_hierarchical()` returns a Logical.
#'
#'   `merges()` returns a two-column numeric matrix.
#'
#'   `cut_at()` returns a numeric vector, the membership vector of the
#'   vertices.
#'
#'   [as.dendrogram()] returns a [dendrogram] object.
#'
#'   `show_trace()` returns a character vector.
#'
#'   `code_len()` returns a numeric scalar for communities found with the
#'   InfoMAP method and `NULL` for other methods.
#'
#'   [plot()] for `communities` objects returns `NULL`, invisibly.
#'
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @seealso See [plot_dendrogram()] for plotting community structure
#' dendrograms.
#'
#' See [compare()] for comparing two community structures
#' on the same graph.
#' @keywords graphs
#' @export
#' @examples
#'
#' karate <- make_graph("Zachary")
#' wc <- cluster_walktrap(karate)
#' modularity(wc)
#' membership(wc)
#' plot(wc, karate)
#'
membership <- function(communities) {
  if (!is.null(communities$membership)) {
    res <- communities$membership
  } else if (
    !is.null(communities$merges) &&
      !is.null(communities$modularity)
  ) {
    res <- community.to.membership2(
      communities$merges,
      communities$vcount,
      best_merge_steps(communities)
    )
  } else {
    cli::cli_abort("Cannot calculate community membership")
  }
  if (igraph_opt("add.vertex.names") && !is.null(communities$names)) {
    names(res) <- communities$names
  }
  class(res) <- "membership"
  res
}

# Number of merges that leads to the level of highest modularity,
# breaking ties as the C core does: fast greedy picks the last best level,
# the other algorithms the first one. `modularity[1]` belongs to the level
# before any merge. Undefined (all-NaN) modularity, as for graphs without
# edges or with all-zero weights, gives zero merges, i.e. singletons.
best_merge_steps <- function(communities) {
  modularity <- communities$modularity
  if (all(is.na(modularity))) {
    return(0)
  }
  if (identical(communities$algorithm, "fast greedy")) {
    length(modularity) - which.max(rev(modularity))
  } else {
    which.max(modularity) - 1
  }
}

#' @method print membership
#' @family community
#' @export
print.membership <- function(x, ...) print(unclass(x), ...)

#' Declare a numeric vector as a membership vector
#'
#' This is useful if you want to use functions defined on
#' membership vectors, but your membership vector does not
#' come from an igraph clustering method.
#'
#' @param x The input vector.
#' @return The input vector, with the `membership` class added.
#' @family community
#' @export
#' @examples
#' ## Compare to the correct clustering
#' g <- (make_full_graph(10) + make_full_graph(10)) %>%
#'   rewire(each_edge(p = 0.2))
#' correct <- rep(1:2, each = 10) %>% as_membership()
#' fc <- cluster_fast_greedy(g)
#' compare(correct, fc)
#' compare(correct, membership(fc))
as_membership <- function(x) add_class(x, "membership")

#' @rdname communities
#' @method print communities
#' @export
print.communities <- function(x, ...) {
  noc <- if (!is.null(x$membership)) max(membership(x), 0) else NA
  mod <- if (!is.null(x$modularity)) {
    modularity(x) %>% format(digits = 2)
  } else {
    NA_real_
  }
  alg <- x$algorithm %||% "unknown"

  cat(
    "IGRAPH clustering ",
    alg,
    ", groups: ",
    noc,
    ", mod: ",
    mod,
    "\n",
    sep = ""
  )

  if (!is.null(x$membership)) {
    grp <- groups(x)
    cat("+ groups:\n")
    hp <- function(o) {
      head_print(
        o,
        max_lines = igraph_opt("auto.print.lines"),
        omitted_footer = "+ ... omitted several groups/vertices\n"
      )
    }
    indent_print(grp, .printer = hp, .indent = "  ")
  } else {
    cat(" + groups not available\n")
  }

  invisible(x)
}

#' Creates a communities object.
#'
#' This is useful to integrate the results of community finding algorithms
#' that are not included in igraph.
#'
#' @param graph The graph of the community structure.
#' @param membership The membership vector of the community structure, a
#'   numeric vector denoting the ID of the community for each vertex. It
#'   might be `NULL` for hierarchical community structures.
#' @inheritParams rlang::args_dots_empty
#' @param algorithm Character string, the algorithm that generated
#'   the community structure, it can be arbitrary.
#' @param merges A merge matrix, for hierarchical community structures (or
#'   `NULL` otherwise.
#' @param modularity Modularity value of the community structure. If this
#'   is `TRUE` and the membership vector is available, then it the
#'   modularity values is calculated automatically.
#' @return A `communities` object.
#'   \describe{
#'     \item{membership}{
#'       A numeric vector giving the community ID for each vertex.
#'     }
#'     \item{modularity}{
#'       The modularity score of the partition.
#'     }
#'     \item{algorithm}{
#'       If known, the algorithm used to obtain the communities.
#'     }
#'     \item{vcount}{
#'       Number of vertices in the graph.
#'     }
#'   }
#' @family community
#' @export
make_clusters <- function(
  graph,
  membership = NULL,
  ...,
  algorithm = NULL,
  merges = NULL,
  modularity = TRUE
) {
  # BEGIN GENERATED ARG_HANDLE: make_clusters, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    .arg_forbidden <- base::intersect(base::names(base::sys.call()), base::c("m", "me"))
    if (base::length(.arg_forbidden) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_forbidden)}} matches multiple formal arguments of {.fn make_clusters}.", i = "Spell out the full argument name."))
    .arg_ambiguous <- base::intersect(base::names(base::substitute(...())), base::c("m"))
    if (base::length(.arg_ambiguous) > 0L) cli::cli_abort("Argument {.arg {(.arg_ambiguous[[1L]])}} matches multiple arguments of {.fn make_clusters}.")
    # Pre-3.0.0 signature: make_clusters(graph, membership, algorithm, merges, modularity)
    .old_signature <- function(algorithm, merges, modularity, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn make_clusters}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn make_clusters}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(algorithm)) base::c(algorithm = "algorithm"),
        if (!base::missing(merges)) base::c(merges = "merges"),
        if (!base::missing(modularity)) base::c(modularity = "modularity")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(algorithm)) "algorithm",
      if (!base::missing(merges)) "merges",
      if (!base::missing(modularity)) "modularity"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("algorithm", "merges", "modularity")[base::pmatch(.arg_tags, base::c("algorithm", "merges", "modularity"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `make_clusters()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  make_clusters(", base::paste(base::c("graph", "membership", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    make_clusters(", base::paste(base::c("graph", "membership", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  stopifnot(is.null(membership) || is.numeric(membership))
  stopifnot(
    is.null(algorithm) ||
      (is.character(algorithm) && length(algorithm) == 1)
  )
  stopifnot(
    is.null(merges) ||
      (is.matrix(merges) && is.numeric(merges) && ncol(merges) == 2)
  )
  stopifnot(
    is.null(modularity) ||
      (is.logical(modularity) && length(modularity) == 1) ||
      (is.numeric(modularity) &&
        length(modularity) %in% c(1, length(membership)))
  )

  if (is.logical(modularity)) {
    if (modularity && !is.null(membership)) {
      modularity <- modularity(graph, membership)
    } else {
      modularity <- NULL
    }
  }

  res <- list(
    membership = membership,
    algorithm = if (is.null(algorithm)) "unknown" else algorithm,
    modularity = modularity
  )
  if (!is.null(merges)) {
    res$merges <- merges
  }
  if (!is.null(membership)) {
    res$vcount <- length(membership)
  } else if (!is.null(merges)) {
    res$vcount <- nrow(merges) + 1
  }
  class(res) <- "communities"
  res
}

#' @family community
#' @export
modularity <- function(x, ...) {
  UseMethod("modularity")
}

#' Modularity of a community structure of a graph
#'
#' This function calculates how modular is a given division of a graph into
#' subgraphs.
#'
#' `modularity()` calculates the modularity of a graph with respect to the
#' given `membership` vector.
#'
#' The modularity of a graph with respect to some division (or vertex types)
#' measures how good the division is, or how separated are the different vertex
#' types from each other. It defined as \deqn{Q=\frac{1}{2m} \sum_{i,j}
#' (A_{ij}-\gamma\frac{k_i k_j}{2m})\delta(c_i,c_j),}{Q=1/(2m) * sum( (Aij-gamma*ki*kj/(2m)
#' ) delta(ci,cj),i,j),} here \eqn{m} is the number of edges, \eqn{A_{ij}}{Aij}
#' is the element of the \eqn{A} adjacency matrix in row \eqn{i} and column
#' \eqn{j}, \eqn{k_i}{ki} is the degree of \eqn{i}, \eqn{k_j}{kj} is the degree
#' of \eqn{j}, \eqn{c_i}{ci} is the type (or component) of \eqn{i},
#' \eqn{c_j}{cj} that of \eqn{j}, the sum goes over all \eqn{i} and \eqn{j}
#' pairs of vertices, and \eqn{\delta(x,y)}{delta(x,y)} is 1 if \eqn{x=y} and 0
#' otherwise. For directed graphs, it is defined as
#' \deqn{Q = \frac{1}{m} \sum_{i,j} (A_{ij}-\gamma
#' \frac{k_i^{out} k_j^{in}}{m})\delta(c_i,c_j).}{Q=1/(m) * sum(
#' (Aij-gamma*ki^out*kj^in/(m) ) delta(ci,cj),i,j).}
#'
#' The resolution parameter \eqn{\gamma}{gamma} allows weighting the random
#' null model, which might be useful when finding partitions with a high
#' modularity. Maximizing modularity with higher values of the resolution
#' parameter typically results in more, smaller clusters when finding
#' partitions with a high modularity. Lower values typically results in fewer,
#' larger clusters. The original definition of modularity is retrieved when
#' setting \eqn{\gamma}{gamma} to 1.
#'
#' If edge weights are given, then these are considered as the element of the
#' \eqn{A} adjacency matrix, and \eqn{k_i}{ki} is the sum of weights of
#' adjacent edges for vertex \eqn{i}.
#'
#' `modularity_matrix()` calculates the modularity matrix. This is a dense matrix,
#' and it is defined as the difference of the adjacency matrix and the
#' configuration model null model matrix. In other words element
#' \eqn{M_{ij}}{M[i,j]} is given as \eqn{A_{ij}-d_i
#' d_j/(2m)}{A[i,j]-d[i]d[j]/(2m)}, where \eqn{A_{ij}}{A[i,j]} is the (possibly
#' weighted) adjacency matrix, \eqn{d_i}{d[i]} is the degree of vertex \eqn{i},
#' and \eqn{m} is the number of edges (or the total weights in the graph, if it
#' is weighed).
#'
#' @aliases modularity
#' @param x,graph The input graph.
#' @param membership Numeric vector, one value for each vertex, the membership
#'   vector of the community structure.
#' @param weights Numeric vector giving edge weights, `NULL` or `NA`.
#'   If it is `NULL` (the default) and the graph has a `weight` edge attribute,
#'   then that attribute is used.
#'   Set this to `NA` to ignore the `weight` edge attribute.
#'   See [is_weighted()] for how igraph functions use `weights`.
#' @param resolution The resolution parameter. Must be greater than or equal to
#'   0. Set it to 1 to use the classical definition of modularity.
#' @param directed Whether to use the directed or undirected version of
#'   modularity. Ignored for undirected graphs.
#' @param \dots For `modularity_matrix()`, these dots must be empty. For
#'   `modularity()`, unused, present for S3 method consistency but may be
#'   used by other methods that implement it.
#' @return For `modularity()` a numeric scalar, the modularity score of the
#'   given configuration.
#'
#'   For `modularity_matrix()` a numeric square matrix, its order is the number of
#'   vertices in the graph.
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @seealso [cluster_walktrap()],
#' [cluster_edge_betweenness()],
#' [cluster_fast_greedy()], [cluster_spinglass()],
#' [cluster_louvain()] and [cluster_leiden()] for
#' various community detection methods.
#' @references Clauset, A.; Newman, M. E. J. & Moore, C. Finding community
#' structure in very large networks, *Physical Review E* 2004, 70, 066111
#' @method modularity igraph
#' @family community
#' @export
#' @keywords graphs
#' @examples
#'
#' g <- make_full_graph(5) %du% make_full_graph(5) %du% make_full_graph(5)
#' g <- add_edges(g, c(1, 6, 1, 11, 6, 11))
#' wtc <- cluster_walktrap(g)
#' modularity(wtc)
#' modularity(g, membership(wtc))
#'
modularity.igraph <- function(
  x,
  membership,
  weights = NULL,
  resolution = 1,
  directed = TRUE,
  ...
) {
  if (
    is.null(membership) || (!is.numeric(membership) && !is.factor(membership))
  ) {
    cli::cli_abort("Membership is not a numerical vector")
  }
  modularity_impl(
    graph = x,
    membership = membership,
    weights = weights,
    resolution = resolution,
    directed = directed
  )
}

#' @rdname communities
#' @method modularity communities
#' @export
modularity.communities <- function(x, ...) {
  if (!is.null(x$modularity)) {
    max(x$modularity)
  } else {
    cli::cli_abort(
      "cluster algorithm was run with {.arg modularity = FALSE} and no modularity value was computed."
    )
  }
}

#' @rdname modularity.igraph
#' @export
modularity_matrix <- function(
  graph,
  membership = lifecycle::deprecated(),
  ...,
  weights = NULL,
  resolution = 1,
  directed = TRUE
) {
  # BEGIN GENERATED ARG_HANDLE: modularity_matrix, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: modularity_matrix(graph, membership, weights, resolution, directed)
    .old_signature <- function(weights, resolution, directed, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn modularity_matrix}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn modularity_matrix}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(weights)) base::c(weights = "weights"),
        if (!base::missing(resolution)) base::c(resolution = "resolution"),
        if (!base::missing(directed)) base::c(directed = "directed")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(weights)) "weights",
      if (!base::missing(resolution)) "resolution",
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
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("weights", "resolution", "directed")[base::pmatch(.arg_tags, base::c("weights", "resolution", "directed"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `modularity_matrix()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  modularity_matrix(", base::paste(base::c("graph", "membership", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    modularity_matrix(", base::paste(base::c("graph", "membership", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  # Argument checks
  ensure_igraph(graph)

  if (!missing(membership)) {
    lifecycle::deprecate_stop(
      "2.1.0",
      "modularity_matrix(membership = 'is no longer used')"
    )
  }

  resolution <- as.numeric(resolution)
  directed <- as.logical(directed)

  # Function call
  res <- modularity_matrix_impl(
    graph = graph,
    weights = weights,
    resolution = resolution,
    directed = directed
  )

  res
}

#' @rdname communities
#' @method length communities
#' @export
length.communities <- function(x) {
  m <- membership(x)
  max(m, 0)
}

#' @rdname communities
#' @export
sizes <- function(communities) {
  m <- membership(communities)
  table(`Community sizes` = m)
}

#' @rdname communities
#' @export
algorithm <- function(communities) {
  communities$algorithm
}

#' @rdname communities
#' @export
merges <- function(communities) {
  if (!is.null(communities$merges)) {
    communities$merges
  } else {
    cli::cli_abort("Not a hierarchical community structure")
  }
}

#' @rdname communities
#' @export
crossing <- function(communities, graph) {
  m <- membership(communities)
  el <- as_edgelist(graph, names = FALSE)
  m1 <- m[el[, 1]]
  m2 <- m[el[, 2]]
  res <- m1 != m2
  if (!is.null(names(m1))) {
    names(res) <- paste(names(m1), names(m2), sep = "|")
  }
  res
}

#' @rdname communities
#' @export
code_len <- function(communities) {
  communities$codelength
}

#' @rdname communities
#' @export
is_hierarchical <- function(communities) {
  !is.null(communities$merges)
}

# The leading eigenvector method's `merges` join communities, not vertices,
# so the vertex-level dendrogram converters would build a wrong tree (#797).
check_vertex_dendrogram <- function(comm, call = rlang::caller_env()) {
  if (!is_hierarchical(comm)) {
    cli::cli_abort("Not a hierarchical community structure", call = call)
  }
  if (isTRUE(comm$algorithm == "leading eigenvector")) {
    cli::cli_abort(
      c(
        "Can't build a dendrogram from a leading eigenvector community structure.",
        i = "Its merges join communities, not vertices.",
        i = "Use {.fn membership} or {.fn cut_at} instead."
      ),
      call = call
    )
  }
  # A dendrogram, like `stats::hclust()`, needs at least two leaves.
  if (isTRUE(comm$vcount < 2)) {
    cli::cli_abort(
      "Can't build a dendrogram from a graph with fewer than two vertices.",
      call = call
    )
  }
}

complete.dend <- function(comm, use.modularity) {
  merges <- comm$merges
  if (nrow(merges) < comm$vcount - 1) {
    if (use.modularity) {
      cli::cli_abort(
        "{.arg use.modularity} requires a full dendrogram, i.e. a connected graph"
      )
    }
    miss <- setdiff(seq_len(comm$vcount + nrow(merges)), as.vector(merges))
    miss <- c(miss, seq_len(length(miss) - 2) + comm$vcount + nrow(merges))
    miss <- matrix(miss, byrow = TRUE, ncol = 2)
    merges <- rbind(merges, miss)
  }
  storage.mode(merges) <- "integer"

  merges
}

# The following functions were adapted from the stats R package

#' @rdname communities
#' @importFrom stats as.dendrogram
#' @method as.dendrogram communities
#' @export
as.dendrogram.communities <- function(
  object,
  hang = -1,
  use.modularity = FALSE,
  ...
) {
  check_vertex_dendrogram(object)

  .memberDend <- function(x) {
    r <- attr(x, "x.member")
    if (is.null(r)) {
      r <- attr(x, "members")
      if (is.null(r)) r <- 1:1
    }
    r
  }

  ## If multiple components, then we merge them in arbitrary order
  merges <- complete.dend(object, use.modularity)

  storage.mode(merges) <- "integer"

  if (is.null(object$names)) {
    object$names <- 1:(nrow(merges) + 1)
  }
  z <- list()
  if (!use.modularity || is.null(object$modularity)) {
    object$height <- seq_len(nrow(merges))
  } else {
    object$height <- object$modularity[-1]
    object$height <- cumsum(object$height - min(object$height))
  }
  oHgt <- object$height
  nMerge <- length(oHgt)
  if (nMerge != nrow(merges)) {
    cli::cli_abort("'merge' and 'height' do not fit!")
  }
  hMax <- oHgt[nMerge]
  one <- 1L
  two <- 2L
  leafs <- nrow(merges) + 1
  for (k in 1:nMerge) {
    x <- merges[k, ] # no sort() anymore!
    neg <- (x < (leafs + 1))
    if (any(neg)) {
      h0 <- if (hang < 0) 0 else max(0, oHgt[k] - hang * hMax)
    }
    if (all(neg)) {
      # two leaves
      zk <- as.list(x)
      attr(zk, "members") <- two
      attr(zk, "midpoint") <- 0.5 # mean( c(0,1) )
      objlabels <- object$names[x]
      attr(zk[[1]], "label") <- objlabels[1]
      attr(zk[[2]], "label") <- objlabels[2]
      attr(zk[[1]], "members") <- attr(zk[[2]], "members") <- one
      attr(zk[[1]], "height") <- attr(zk[[2]], "height") <- h0
      attr(zk[[1]], "leaf") <- attr(zk[[2]], "leaf") <- TRUE
    } else if (any(neg)) {
      # one leaf, one node
      # as.character(x) is not okay as it starts converting values >= 100000
      # to scientific notation
      X <- format(x, scientific = FALSE, trim = TRUE)
      ## Originally had "x <- sort(..) above => leaf always left, x[1];
      ## don't want to assume this
      isL <- x[1] < leafs + 1 ## is leaf left?
      zk <-
        if (isL) {
          list(x[1], z[[X[2]]])
        } else {
          list(z[[X[1]]], x[2])
        }
      attr(zk, "members") <- attr(z[[X[1 + isL]]], "members") + one
      attr(zk, "midpoint") <-
        (.memberDend(zk[[1]]) + attr(z[[X[1 + isL]]], "midpoint")) / 2
      attr(zk[[2 - isL]], "members") <- one
      attr(zk[[2 - isL]], "height") <- h0
      attr(zk[[2 - isL]], "label") <- object$names[x[2 - isL]]
      attr(zk[[2 - isL]], "leaf") <- TRUE
    } else {
      # two nodes
      # as.character(x) is not okay as it starts converting values >= 100000
      # to scientific notation
      x <- format(x, scientific = FALSE, trim = TRUE)
      zk <- list(z[[x[1]]], z[[x[2]]])
      attr(zk, "members") <- attr(z[[x[1]]], "members") +
        attr(z[[x[2]]], "members")
      attr(zk, "midpoint") <- (attr(z[[x[1]]], "members") +
        attr(z[[x[1]]], "midpoint") +
        attr(z[[x[2]]], "midpoint")) /
        2
    }
    attr(zk, "height") <- oHgt[k]
    k <- format(k + leafs, scientific = FALSE)
    z[[k]] <- zk
  }
  z <- z[[k]]
  class(z) <- "dendrogram"
  z
}

#' @rdname communities
#' @importFrom stats as.hclust
#' @method as.hclust communities
#' @export
as.hclust.communities <- function(x, hang = -1, use.modularity = FALSE, ...) {
  check_vertex_dendrogram(x)
  as.hclust(as.dendrogram(x, hang = hang, use.modularity = use.modularity))
}

as.phylo.communities <- function(x, use.modularity = FALSE, ...) {
  check_vertex_dendrogram(x)

  ## If multiple components, then we merge them in arbitrary order
  merges <- complete.dend(x, use.modularity)

  if (!use.modularity || is.null(x$modularity)) {
    height <- seq_len(nrow(merges))
  } else {
    height <- x$modularity[-1]
    height <- cumsum(height - min(height))
  }

  if (is.null(x$names)) {
    labels <- 1:(nrow(merges) + 1)
  } else {
    labels <- x$names
  }

  N <- nrow(merges)
  edge <- matrix(0L, 2 * N, 2)
  edge.length <- numeric(2 * N)
  node <- integer(N)
  node[N] <- N + 2L
  cur.nod <- N + 3L
  j <- 1L
  for (i in N:1) {
    edge[j:(j + 1), 1] <- node[i]
    for (l in 1:2) {
      k <- j + l - 1L
      y <- merges[i, l]
      if (y > N + 1) {
        edge[k, 2] <- node[y - N - 1] <- cur.nod
        cur.nod <- cur.nod + 1L
        edge.length[k] <- height[i] - height[y - N - 1]
      } else {
        edge[k, 2] <- y
        edge.length[k] <- height[i]
      }
    }
    j <- j + 2L
  }

  obj <- list(
    edge = edge,
    edge.length = edge.length / 2,
    tip.label = labels,
    Nnode = N
  )
  class(obj) <- "phylo"
  ape::reorder.phylo(obj)
}
rlang::on_load(s3_register("ape::as.phylo", "communities"))
#' @rdname communities
#' @export
cut_at <- function(communities, no, steps) {
  if (!inherits(communities, "communities")) {
    cli::cli_abort("Not a community structure")
  }
  if (!is_hierarchical(communities)) {
    cli::cli_abort("Not a hierarchical communitity structure")
  }

  if (
    (!missing(no) && !missing(steps)) ||
      (missing(no) && missing(steps))
  ) {
    cli::cli_abort("Please use either {.arg no} or {.arg steps} (but not both)")
  }

  mm <- merges(communities)

  # The leading eigenvector algorithm uses a different merges format:
  # merges operate on communities rather than vertices, so we need the
  # dedicated igraph_le_community_to_membership function.
  if (isTRUE(communities$algorithm == "leading eigenvector")) {
    n_initial <- max(communities$membership)
    if (!missing(steps)) {
      if (steps > nrow(mm)) {
        cli::cli_warn("Cannot make that many steps.")
        steps <- nrow(mm)
      }
    } else {
      min_communities <- n_initial - nrow(mm) # minimum number of communities after all merges
      if (no > n_initial) {
        cli::cli_warn("Cannot have that many communities.")
        no <- n_initial
      } else if (no < min_communities) {
        cli::cli_warn("Cannot have that few communities.")
        no <- min_communities
      }
      steps <- n_initial - no
    }
    res <- le_community_to_membership_impl(
      merges = mm - 1L,
      steps = steps,
      membership = communities$membership - 1L
    )
    return(res$membership + 1L)
  }

  if (!missing(steps)) {
    if (steps > nrow(mm)) {
      cli::cli_warn("Cannot make that many steps.")
      steps <- nrow(mm)
    }
    community.to.membership2(mm, communities$vcount, steps)
  } else {
    noc <- communities$vcount - nrow(mm) # final number of communities
    if (no < noc) {
      cli::cli_warn("Cannot have that few communities.")
      no <- noc
    }
    steps <- communities$vcount - no
    community.to.membership2(mm, communities$vcount, steps)
  }
}

#' @rdname communities
#' @export
show_trace <- function(communities) {
  if (!inherits(communities, "communities")) {
    cli::cli_abort("Not a community structure")
  }
  if (is.null(communities$history)) {
    cli::cli_abort("History was not recorded")
  }

  res <- character()
  i <- 1
  while (i <= length(communities$history)) {
    if (communities$history[i] == 2) {
      # IGRAPH_LEVC_HIST_SPLIT
      resnew <- paste(
        "Splitting community",
        communities$history[i + 1],
        "into two."
      )
      i <- i + 2
    } else if (communities$history[i] == 3) {
      # IGRAPH_LEVC_HIST_FAILED
      resnew <- paste(
        "Failed splitting community",
        communities$history[i + 1],
        "into two."
      )
      i <- i + 2
    } else if (communities$history[i] == 4) {
      # IGRAPH_LEVC_START_FULL
      resnew <- "Starting with the whole graph as a community."
      i <- i + 1
    } else if (communities$history[i] == 5) {
      # IGRAPH_LEVC_START_GIVEN
      resnew <- paste(
        "Starting from the",
        communities$history[i + 1],
        "given communities."
      )
      i <- i + 2
    }

    res <- c(res, resnew)
  }
  res
}

#####################################################################

community.to.membership2 <- function(merges, vcount, steps) {
  mode(merges) <- "numeric"
  mode(vcount) <- "numeric"
  mode(steps) <- "numeric"
  res <- community_to_membership_impl(
    merges = merges - 1,
    nodes = vcount,
    steps = steps
  )
  res$membership + 1
}

#####################################################################

#' Finding communities in graphs based on statistical meachanics
#'
#' This function tries to find communities in graphs via a spin-glass model and
#' simulated annealing.
#'
#' This function tries to find communities in a graph. A community is a set of
#' nodes with many edges inside the community and few edges between outside it
#' (i.e. between the community itself and the rest of the graph.)
#'
#' This idea is reversed for edges having a negative weight, i.e. few negative
#' edges inside a community and many negative edges between communities. Note
#' that only the \sQuote{neg} implementation supports negative edge weights.
#'
#' The `spinglass.cummunity` function can solve two problems related to
#' community detection. If the `vertex` argument is not given (or it is
#' `NULL`), then the regular community detection problem is solved
#' (approximately), i.e. partitioning the vertices into communities, by
#' optimizing the an energy function.
#'
#' If the `vertex` argument is given and it is not `NULL`, then it
#' must be a vertex ID, and the same energy function is used to find the
#' community of the the given vertex. See also the examples below.
#'
#' The graph may be disconnected, but it must have at least one edge with a
#' non-zero weight, unless it has fewer than two vertices.
#' Graphs with self-loops are not supported: remove them first, for example
#' with [simplify()].
#' With the original implementation and when `vertex` is given, parallel
#' edges are merged into a single edge whose weight is the sum of their
#' weights. The \sQuote{neg} implementation counts parallel edges with
#' positive and negative weights separately.
#'
#' @param graph The input graph. It must not have self-loops.
#'   For directed graphs, edge directions are ignored with the original
#'   implementation and when `vertex` is given: each directed edge is used as
#'   an undirected one, so a pair of mutual edges counts as one edge with
#'   double weight.
#'   The \sQuote{neg} implementation takes directed graphs into account, with
#'   the directed version of modularity.
#' @inheritParams rlang::args_dots_empty
#' @param weights The weights of the edges. It must be a numeric vector of
#'   finite values, `NULL` or `NA`. If it is `NULL` and the input graph has a
#'   \sQuote{weight} edge attribute, then that attribute will be used. If
#'   `NULL` and no such attribute is present, then the edges will have equal
#'   weights. Set this to `NA` if the graph was a \sQuote{weight} edge
#'   attribute, but you don't want to use it for community detection. A larger
#'   edge weight means a stronger connection for this function.
#'   Negative weights are only allowed with the \sQuote{neg} implementation,
#'   and not when `vertex` is given.
#' @param vertex This parameter can be used to calculate the community of a
#'   given vertex without calculating all communities. It must be a single
#'   vertex, given by its ID or name. Note that if this argument
#'   is present then some other arguments are ignored.
#'   The given vertex is always part of the returned community.
#' @param spins Integer constant, the number of spins to use. This is the upper
#'   limit for the number of communities. It must be at least 2. It is not a
#'   problem to supply a (reasonably) big number here, in which case some spin
#'   states will be unpopulated, but the running time grows with the number of
#'   spins. When `vertex` is given, it does not affect the result.
#' @param parupdate Logical, whether to update the spins of the
#'   vertices in parallel (synchronously) or not. This argument is ignored if the
#'   second form of the function is used (i.e. the \sQuote{`vertex`} argument
#'   is present). It is not implemented in the \dQuote{neg} implementation,
#'   where `TRUE` is an error. Parallel updating is not recommended: the annealing may stop prematurely
#'   and return a poor result.
#' @param start_temp Real constant, the start temperature. It must be larger
#'   than `stop_temp`. With the original implementation, `start_temp` and
#'   `stop_temp` may both be zero instead.  This argument is
#'   ignored if the second form of the function is used (i.e. the
#'   \sQuote{`vertex`} argument is present).
#' @param stop_temp Real constant, the stop temperature. The simulation
#'   terminates if the temperature lowers below this level. It must be
#'   positive, unless both `start_temp` and `stop_temp` are zero with the
#'   original implementation.  This argument is
#'   ignored if the second form of the function is used (i.e. the
#'   \sQuote{`vertex`} argument is present).
#' @param cool_fact Cooling factor for the simulated annealing. It must be
#'   strictly between 0 and 1. With the original implementation, it may be
#'   zero when `start_temp` and `stop_temp` are both zero.  This argument
#'   is ignored if the second form of the function is used (i.e. the
#'   \sQuote{`vertex`} argument is present).
#' @param update_rule Character constant giving the \sQuote{null-model} of the
#'   simulation. Possible values: \dQuote{simple} and \dQuote{config}.
#'   \dQuote{simple} uses a random graph with the same number of edges as the
#'   baseline probability and \dQuote{config} uses a random graph with the same
#'   vertex degrees as the input graph.
#'   \dQuote{random} is the same as \dQuote{simple}.
#'   \dQuote{simple} is only supported by the original implementation, and
#'   not when `vertex` is given.
#' @param gamma Real constant, the gamma argument of the algorithm. This
#'   specifies the balance between the importance of present and non-present
#'   edges in a community. Roughly, a comunity is a set of vertices having many
#'   edges inside the community and few edges outside the community. The default
#'   1.0 value makes existing and non-existing links equally important. Smaller
#'   values make the existing links, greater values the missing links more
#'   important. It must be non-negative and finite.
#' @param algorithm Character scalar. Currently igraph contains two
#'   implementations for the Spin-glass community finding algorithm. The faster
#'   original implementation is the default. The other implementation, that takes
#'   into account negative weights and edge directions, can be chosen by
#'   supplying \sQuote{neg} here.
#' @param gamma_minus Real constant, the gamma.minus parameter of the
#'   algorithm. This specifies the balance between the importance of present and
#'   non-present negative weighted edges in a community. Smaller values of
#'   gamma.minus, leads to communities with lesser negative intra-connectivity.
#'   If this argument is set to zero, the algorithm reduces to a graph coloring
#'   algorithm, using the number of spins as the number of colors. This argument
#'   is ignored if the \sQuote{orig} implementation is chosen.
#'   It must be non-negative and finite.
#' @return If the `vertex` argument is not given, i.e. the first form is
#'   used then a [cluster_spinglass()] returns a
#'   [communities()] object. Its `quality` component is the value of the
#'   objective function for the returned partition. It is not the modularity
#'   in general, for example when `gamma` is not 1, with
#'   `update_rule = "simple"`, or when there are negative weights.
#'   The `modularity` component, which [modularity()] returns, has the same
#'   value. It is kept for backward compatibility, and will be removed in a
#'   future version: use `quality` instead.
#'
#'   If the `vertex` argument is present, i.e. the second form is used then a
#'   named list is returned with the following components:
#'   \describe{
#'     \item{community}{
#'       Numeric vector giving the IDs of the vertices in the same community as `vertex`.
#'     }
#'     \item{cohesion}{
#'       The cohesion score of the result, see references.
#'     }
#'     \item{adhesion}{
#'       The adhesion score of the result, see references.
#'     }
#'     \item{inner.links}{
#'       The number of edges within the community of `vertex`, or the sum of
#'       their weights.
#'     }
#'     \item{outer.links}{
#'       The number of edges between the community of `vertex` and the rest of
#'       the graph, or the sum of their weights.
#'     }
#'   }
#' @author Jorg Reichardt for the original code and Gabor Csardi
#' \email{csardi.gabor@@gmail.com} for the igraph glue code.
#'
#' Changes to the original function for including the possibility of negative
#' ties were implemented by Vincent Traag (<https://www.traag.net/>).
#' @seealso [communities()], [components()]
#' @references J. Reichardt and S. Bornholdt: Statistical Mechanics of
#' Community Detection, *Phys. Rev. E*, 74, 016110 (2006),
#' <https://arxiv.org/abs/cond-mat/0603718>
#'
#' M. E. J. Newman and M. Girvan: Finding and evaluating community structure in
#' networks, *Phys. Rev. E* 69, 026113 (2004)
#'
#' V.A. Traag and Jeroen Bruggeman: Community detection in networks with
#' positive and negative links, <https://arxiv.org/abs/0811.2329> (2008).
#' @family community
#' @export
#' @keywords graphs
#' @examples
#'
#' g <- sample_gnp(10, 5 / 10) %du% sample_gnp(9, 5 / 9)
#' cluster_spinglass(g, spins = 2)
#' cluster_spinglass(g, vertex = 1)
#'
cluster_spinglass <- function(
  graph,
  ...,
  weights = NULL,
  vertex = NULL,
  spins = 25,
  parupdate = FALSE,
  start_temp = 1,
  stop_temp = 0.01,
  cool_fact = 0.99,
  update_rule = c("config", "random", "simple"),
  gamma = 1.0,
  algorithm = c("orig", "neg"),
  gamma_minus = 1.0
) {
  # BEGIN GENERATED ARG_HANDLE: cluster_spinglass, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    .arg_forbidden <- base::intersect(base::names(base::sys.call()), base::c("g"))
    if (base::length(.arg_forbidden) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_forbidden)}} matches multiple formal arguments of {.fn cluster_spinglass}.", i = "Spell out the full argument name."))
    .arg_ambiguous <- base::intersect(base::names(base::substitute(...())), base::c("s", "st", "g", "ga", "gam", "gamm"))
    if (base::length(.arg_ambiguous) > 0L) cli::cli_abort("Argument {.arg {(.arg_ambiguous[[1L]])}} matches multiple arguments of {.fn cluster_spinglass}.")
    # Pre-3.0.0 signature: cluster_spinglass(graph, weights, vertex, spins, parupdate, start.temp, stop.temp, cool.fact, update.rule, gamma, implementation, gamma.minus)
    .old_signature <- function(weights, vertex, spins, parupdate, start.temp, stop.temp, cool.fact, update.rule, gamma, implementation, gamma.minus, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn cluster_spinglass}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn cluster_spinglass}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(weights)) base::c(weights = "weights"),
        if (!base::missing(vertex)) base::c(vertex = "vertex"),
        if (!base::missing(spins)) base::c(spins = "spins"),
        if (!base::missing(parupdate)) base::c(parupdate = "parupdate"),
        if (!base::missing(start.temp)) base::c(start_temp = "start.temp"),
        if (!base::missing(stop.temp)) base::c(stop_temp = "stop.temp"),
        if (!base::missing(cool.fact)) base::c(cool_fact = "cool.fact"),
        if (!base::missing(update.rule)) base::c(update_rule = "update.rule"),
        if (!base::missing(gamma)) base::c(gamma = "gamma"),
        if (!base::missing(implementation)) base::c(algorithm = "implementation"),
        if (!base::missing(gamma.minus)) base::c(gamma_minus = "gamma.minus")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(weights)) "weights",
      if (!base::missing(vertex)) "vertex",
      if (!base::missing(spins)) "spins",
      if (!base::missing(parupdate)) "parupdate",
      if (!base::missing(gamma)) "gamma"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      .arg_conflict <- base::intersect(.arg_names, base::c(
        if (!base::missing(start_temp)) "start_temp",
        if (!base::missing(stop_temp)) "stop_temp",
        if (!base::missing(cool_fact)) "cool_fact",
        if (!base::missing(update_rule)) "update_rule",
        if (!base::missing(algorithm)) "algorithm",
        if (!base::missing(gamma_minus)) "gamma_minus"
      ))
      if (base::length(.arg_conflict) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn cluster_spinglass} was supplied more than once.", i = "Pass it exactly once, by its new name {.arg {(.arg_conflict)}}."))
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("weights", "vertex", "spins", "parupdate", "start.temp", "stop.temp", "cool.fact", "update.rule", "gamma", "implementation", "gamma.minus")[base::pmatch(.arg_tags, base::c("weights", "vertex", "spins", "parupdate", "start.temp", "stop.temp", "cool.fact", "update.rule", "gamma", "implementation", "gamma.minus"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `cluster_spinglass()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  cluster_spinglass(", base::paste(base::c("graph", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    cluster_spinglass(", base::paste(base::c("graph", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  ensure_igraph(graph)

  # Resolved here, so that the weights stay aligned with the edges of the
  # undirected copy made below, and `NA` keeps meaning "no weights".
  if (is.null(weights) && "weight" %in% edge_attr_names(graph)) {
    weights <- edge_attr(graph, "weight")
  }
  if (is.null(weights)) {
    weights <- NA
  }

  update_rule <- igraph_match_arg(update_rule)
  # "random" is the old name of the "simple" null model.
  if (update_rule == "random") {
    update_rule <- "simple"
  }
  algorithm <- igraph_match_arg(algorithm)

  single <- !is.null(vertex) && length(vertex) > 0
  if (single) {
    # Resolved on the original graph: a vertex sequence of `graph` does not
    # belong to the undirected copy made below.
    vertex <- as.numeric(as_igraph_vs(graph, vertex))
  }
  # The C core supports directed graphs only with `algorithm = "neg"`.
  # Elsewhere, edge directions are ignored, as documented: "each" keeps the
  # edges, and their order, so `weights` still applies.
  if (is_directed(graph) && (single || algorithm == "orig")) {
    graph <- as_undirected(graph, mode = "each")
  }

  if (!single) {
    res <- community_spinglass_impl(
      graph,
      weights = weights,
      spins = spins,
      parupdate = parupdate,
      starttemp = start_temp,
      stoptemp = stop_temp,
      coolfact = cool_fact,
      update_rule = update_rule,
      gamma = gamma,
      implementation = algorithm,
      gamma_minus = gamma_minus
    )
    res <- list(
      membership = res$membership + 1,
      csize = res$csize,
      quality = res$quality,
      temperature = res$temperature,
      # Kept for compatibility, to be removed in a future version:
      # the value is the objective function, not the modularity in general.
      modularity = res$quality,
      algorithm = "spinglass",
      vcount = vcount(graph)
    )
    if (igraph_opt("add.vertex.names") && is_named(graph)) {
      res$names <- vertex_attr(graph, "name")
    }
    class(res) <- "communities"
  } else {
    res <- community_spinglass_single_impl(
      graph,
      weights = weights,
      vertex = vertex,
      spins = spins,
      update_rule = update_rule,
      gamma = gamma
    )
    res <- list(
      community = res$community + 1,
      cohesion = res$cohesion,
      adhesion = res$adhesion,
      inner.links = res$inner_links,
      outer.links = res$outer_links
    )
  }
  res
}

#' Finding community structure of a graph using the Leiden algorithm of Traag,
#' van Eck & Waltman.
#'
#' @description
#' The Leiden algorithm is similar to the Louvain algorithm, [cluster_louvain()],
#' but it is faster, yields higher quality solutions,
#' and guarantees that all communities are connected.
#'
#' The algorithm maximizes one of three objective functions,
#' selected with `objective_function`.
#' Note that the default is `"CPM"`,
#' which requires choosing a `resolution` that suits the graph:
#' unlike with the other two objective functions,
#' the default `resolution` of 1 is not a good starting point.
#' Use `objective_function = "modularity"` to maximize modularity.
#'
#' * `"modularity"`: the modularity of the partition, as computed by [modularity()].
#'   Self-loops are taken into account,
#'   and so are edge directions in directed graphs.
#'   The default `resolution` of 1 gives ordinary modularity.
#'   Edge weights must not be negative.
#' * `"CPM"`: the Constant Potts Model.
#'   Roughly, it looks for communities whose internal edge density is above `resolution`,
#'   while the density of edges between communities is below it.
#'   `resolution` must therefore be set to suit the graph.
#'   A good starting point is the weighted density of the graph,
#'   `edge_density(graph, weights = NULL)`, see [edge_density()].
#'   Unlike modularity, CPM does not suffer from the resolution limit.
#'   Edge weights may be negative.
#'   Edge directions have no impact on the result.
#' * `"ER"`: the same as CPM,
#'   except that `resolution` is measured relative to \eqn{p}{p},
#'   which is approximately the overall weighted density of the graph;
#'   its exact value is given in the Details section.
#'   The default `resolution` of 1 thus looks for communities that are denser than the graph as a whole.
#'   This corresponds to using a multigraph Erdős-Rényi \eqn{G(n,p)} null model
#'   in place of the one used by modularity.
#'   Edge weights must not be negative.
#'   Edge directions have no impact on the result.
#'
#' @details
#' The objective functions are defined as follows for undirected graphs:
#' \if{text}{\preformatted{
#' modularity:  Q = 1/(2m) sum_ij (A_ij - γ k_i k_j / (2m)) δ(c_i, c_j)
#' CPM:         Q = 1/(2m) sum_ij (A_ij - γ) δ(c_i, c_j)
#' ER:          Q = 1/(2m) sum_ij (A_ij - γ p) δ(c_i, c_j),  p = 2m / n^2
#' }}
#' \if{html,latex}{\deqn{Q_\mathrm{modularity} = \frac{1}{2m} \sum_{ij} \left(A_{ij} - \gamma \frac{k_i k_j}{2m}\right) \delta(c_i, c_j)}}
#' \if{html,latex}{\deqn{Q_\mathrm{CPM} = \frac{1}{2m} \sum_{ij} \left(A_{ij} - \gamma\right) \delta(c_i, c_j)}}
#' \if{html,latex}{\deqn{Q_\mathrm{ER} = \frac{1}{2m} \sum_{ij} \left(A_{ij} - \gamma p\right) \delta(c_i, c_j), \quad p = \frac{2m}{n^2}}}
#' and for directed graphs:
#' \if{text}{\preformatted{
#' modularity:  Q = 1/m sum_ij (A_ij - γ k_i^out k_j^in / m) δ(c_i, c_j)
#' CPM:         Q = 1/m sum_ij (A_ij - γ) δ(c_i, c_j)
#' ER:          Q = 1/m sum_ij (A_ij - γ p) δ(c_i, c_j),  p = m / n^2
#' }}
#' \if{html,latex}{\deqn{Q_\mathrm{modularity} = \frac{1}{m} \sum_{ij} \left(A_{ij} - \gamma \frac{k^\mathrm{out}_i k^\mathrm{in}_j}{m}\right) \delta(c_i, c_j)}}
#' \if{html,latex}{\deqn{Q_\mathrm{CPM} = \frac{1}{m} \sum_{ij} \left(A_{ij} - \gamma\right) \delta(c_i, c_j)}}
#' \if{html,latex}{\deqn{Q_\mathrm{ER} = \frac{1}{m} \sum_{ij} \left(A_{ij} - \gamma p\right) \delta(c_i, c_j), \quad p = \frac{m}{n^2}}}
#' Here \eqn{A}{A} is the weighted adjacency matrix,
#' \eqn{m}{m} is the total edge weight,
#' \eqn{n}{n} is the number of vertices,
#' \eqn{k_i}{k_i} is the weighted degree of vertex \eqn{i}{i}
#' (\eqn{k^\mathrm{out}_i}{k_i^out} and \eqn{k^\mathrm{in}_i}{k_i^in} are its weighted out- and in-degrees),
#' \eqn{\gamma}{γ} is the value of `resolution`,
#' and \eqn{\delta(c_i, c_j)}{δ(c_i, c_j)} is 1 if vertices \eqn{i}{i} and \eqn{j}{j}
#' are in the same community and 0 otherwise.
#' The objective functions are equivalent for an undirected graph
#' and for the directed graph obtained by replacing each edge,
#' including self-loops, with two mutual directed edges.
#'
#' The Leiden algorithm consists of three phases: (1) local moving of vertices,
#' (2) refinement of the partition and (3) aggregation of the network based on
#' the refined partition, using the non-refined partition to create an initial
#' partition for the aggregate network. In the local move procedure in the
#' Leiden algorithm, only vertices whose neighborhood has changed are visited. The
#' refinement is done by restarting from a singleton partition within each
#' cluster and gradually merging the subclusters. When aggregating, a single
#' cluster may then be represented by several vertices (which are the subclusters
#' identified in the refinement).
#'
#' The Leiden algorithm provides several guarantees. The Leiden algorithm is
#' typically iterated: the output of one iteration is used as the input for the
#' next iteration. At each iteration all clusters are guaranteed to be
#' connected and well-separated. After an iteration in which nothing has
#' changed, all vertices and some parts are guaranteed to be locally optimally
#' assigned. Finally, asymptotically, all subsets of all clusters are
#' guaranteed to be locally optimally assigned. For more details, please see
#' Traag, Waltman & van Eck (2019).
#'
#' @param graph The input graph.
#'   It may be directed or undirected.
#' @param objective_function The objective function to maximize:
#'   `"CPM"`, `"modularity"` or `"ER"`, see the description above.
#' @param weights The weights of the edges. It must be a numeric vector,
#'   `NULL` or `NA`. If it is `NULL` and the input graph has a
#'   \sQuote{weight} edge attribute, then that attribute will be used. If
#'   `NULL` and no such attribute is present, then the edges will have equal
#'   weights. Set this to `NA` if the graph has a \sQuote{weight} edge
#'   attribute, but you don't want to use it for community detection. A larger
#'   edge weight means a stronger connection for this function.
#'   NaN and infinite weights are not allowed,
#'   and negative weights are allowed only with `"CPM"`,
#'   or with `"modularity"` when `vertex_weights` is given.
#' @param resolution The resolution parameter \eqn{\gamma}{γ} of the objective function.
#'   Higher resolutions lead to more, smaller communities,
#'   while lower resolutions lead to fewer, larger communities.
#'   The default of 1 is a good starting point for `"modularity"` and `"ER"`.
#'   With `"CPM"`, always specify it:
#'   the default of 1 is not a good starting point there,
#'   the weighted density of the graph is.
#'   A warning is given when it is not specified with `"CPM"`.
#' @param resolution_parameter `r lifecycle::badge("deprecated")` Use
#'   `resolution` instead.
#' @param beta Parameter affecting the randomness in the Leiden algorithm.
#'   This affects only the refinement step of the algorithm.
#' @param initial_membership If provided, the Leiden algorithm
#'   will try to improve this provided membership. If no argument is
#'   provided, the algorithm simply starts from the singleton partition.
#' @param n_iter The number of iterations to iterate the Leiden algorithm.
#'   Each iteration may improve the partition further.
#'   With zero or a negative number, the algorithm runs until an iteration
#'   does not change the partition.
#'   Note that a later iteration might still find an improvement
#'   even if a single iteration did not change anything.
#' @param vertex_weights Vertex weights (out-weights for directed graphs)
#'   to use in place of the ones implied by `objective_function`.
#'   Most users do not need this.
#'   When vertex weights are given,
#'   the `"ER"` objective function is not available,
#'   and the objective function is
#'   \deqn{Q = \frac{1}{2m} \sum_{ij} \left(A_{ij} - \gamma' n_i n_j\right) \delta(c_i, c_j)}{Q = 1/(2m) sum_ij (A_ij - γ' n_i n_j) δ(c_i, c_j)}
#'   for undirected graphs, where \eqn{n_i}{n_i} are the vertex weights.
#'   Directed graphs use \eqn{n^\mathrm{out}_i n^\mathrm{in}_j}{n_i^out n_j^in}
#'   and \eqn{1/m}{1/m} instead.
#'   For `"CPM"`, \eqn{\gamma' = \gamma}{γ' = γ}.
#'   For `"modularity"`, \eqn{\gamma'}{γ'} is \eqn{\gamma}{γ}
#'   divided by the sum of the vertex (out-)weights.
#'   When this argument is omitted,
#'   the weighted (out-)degrees are used for `"modularity"`
#'   and all ones for `"CPM"`.
#'   Unlike `weights`, it does not default to a vertex attribute.
#'   NaN and infinite vertex weights are not allowed.
#' @param vertex_in_weights Vertex in-weights for directed graphs,
#'   to be used together with `vertex_weights`;
#'   must not be given for undirected graphs.
#'   When it is omitted but `vertex_weights` is given,
#'   the in-weights are taken to be equal to the out-weights,
#'   which effectively ignores edge directions.
#' @inheritParams rlang::args_dots_empty
#' @return `cluster_leiden()` returns a [communities()]
#'   object, please see the [communities()] manual page for details.
#'   Its `quality` element is the value of the objective function
#'   that the algorithm maximized.
#'   For the `"modularity"` objective function,
#'   it equals the modularity of the partition at the same `resolution`,
#'   unless custom vertex weights are used.
#' @author Vincent Traag
#' @seealso See [communities()] for extracting the membership,
#' modularity scores, etc. from the results.
#' @references
#' Traag, V. A., Waltman, L., & van Eck, N. J. (2019).
#' From Louvain to Leiden: guaranteeing well-connected communities.
#' Scientific Reports, 9(1), 5233.
#' \doi{10.1038/s41598-019-41695-z}
#'
#' Traag, V. A., Van Dooren, P., & Nesterov, Y. (2011).
#' Narrow scope for resolution-limit-free community detection.
#' Physical Review E, 84, 016114.
#' \doi{10.1103/PhysRevE.84.016114}
#' @family community
#' @export
#' @keywords graphs
#' @examplesIf nzchar(system.file(package = "igraphdata"))
#' # Zachary's karate club network, with edge weights
#' data(karate, package = "igraphdata")
#'
#' # Modularity, with the default resolution of 1.
#' # The "weight" edge attribute is used automatically.
#' set.seed(1)
#' ldc <- cluster_leiden(karate, objective_function = "modularity")
#' sizes(ldc)
#' ldc$quality # the modularity of the partition
#' plot(ldc, karate)
#'
#' # CPM needs a resolution that suits the graph.
#' # The weighted density is a starting point,
#' # lower values give larger communities.
#' density <- edge_density(karate, weights = NULL)
#' set.seed(1)
#' sizes(cluster_leiden(karate, "CPM", resolution = density))
#' set.seed(1)
#' cpm <- cluster_leiden(karate, "CPM", resolution = density / 4)
#' # These two communities are the two factions that the club split into
#' table(membership(cpm), V(karate)$Faction)
#'
#' # ER measures the resolution relative to the weighted density of the graph
#' set.seed(1)
#' er <- cluster_leiden(karate, "ER")
#' sizes(er)
#' er$quality # the value of the objective function
#'
#' # A directed graph: a food web, with carbon flows as edge weights.
#' # Directed modularity takes edge directions into account,
#' # and finds different communities than when they are ignored.
#' data(foodwebs, package = "igraphdata")
#' cypress <- foodwebs$cypwet
#' set.seed(1)
#' directed <- cluster_leiden(cypress, "modularity")
#' set.seed(1)
#' undirected <- cluster_leiden(
#'   as_undirected(cypress, mode = "each"),
#'   "modularity"
#' )
#' table(directed = membership(directed), undirected = membership(undirected))
cluster_leiden <- function(
  graph,
  objective_function = c("CPM", "modularity", "ER"),
  ...,
  weights = NULL,
  resolution = 1,
  resolution_parameter = deprecated(),
  beta = 0.01,
  initial_membership = NULL,
  n_iter = 2,
  vertex_weights = NULL,
  vertex_in_weights = NULL
) {
  # BEGIN GENERATED ARG_HANDLE: cluster_leiden, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    .arg_ambiguous <- base::intersect(base::names(base::substitute(...())), base::c("r", "re", "res", "reso", "resol", "resolu", "resolut", "resoluti", "resolutio", "v", "ve", "ver", "vert", "verte", "vertex", "vertex_"))
    if (base::length(.arg_ambiguous) > 0L) cli::cli_abort("Argument {.arg {(.arg_ambiguous[[1L]])}} matches multiple arguments of {.fn cluster_leiden}.")
    # Pre-3.0.0 signature: cluster_leiden(graph, objective_function, weights, resolution_parameter, beta, initial_membership, n_iterations, vertex_weights)
    .old_signature <- function(weights, resolution_parameter, beta, initial_membership, n_iterations, vertex_weights, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn cluster_leiden}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn cluster_leiden}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(weights)) base::c(weights = "weights"),
        if (!base::missing(resolution_parameter)) base::c(resolution_parameter = "resolution_parameter"),
        if (!base::missing(beta)) base::c(beta = "beta"),
        if (!base::missing(initial_membership)) base::c(initial_membership = "initial_membership"),
        if (!base::missing(n_iterations)) base::c(n_iter = "n_iterations"),
        if (!base::missing(vertex_weights)) base::c(vertex_weights = "vertex_weights")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(weights)) "weights",
      if (!base::missing(resolution_parameter)) "resolution_parameter",
      if (!base::missing(beta)) "beta",
      if (!base::missing(initial_membership)) "initial_membership",
      if (!base::missing(vertex_weights)) "vertex_weights"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      .arg_conflict <- base::intersect(.arg_names, base::c(
        if (!base::missing(n_iter)) "n_iter"
      ))
      if (base::length(.arg_conflict) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn cluster_leiden} was supplied more than once.", i = "Pass it exactly once, by its new name {.arg {(.arg_conflict)}}."))
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("weights", "resolution_parameter", "beta", "initial_membership", "n_iterations", "vertex_weights")[base::pmatch(.arg_tags, base::c("weights", "resolution_parameter", "beta", "initial_membership", "n_iterations", "vertex_weights"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `cluster_leiden()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  cluster_leiden(", base::paste(base::c("graph", "objective_function", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    cluster_leiden(", base::paste(base::c("graph", "objective_function", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  if (lifecycle::is_present(resolution_parameter)) {
    lifecycle::deprecate_stop(
      "2.1.0",
      "cluster_leiden(resolution_parameter)",
      "cluster_leiden(resolution)"
    )
  }

  ensure_igraph(graph)

  objective_function <- igraph_match_arg(objective_function)

  if (objective_function == "cpm" && missing(resolution)) {
    cli::cli_warn(c(
      "{.arg resolution} was not given, but the default of 1 is not a good starting point for the CPM objective function.",
      i = "Pass it explicitly, for example the weighted density of the graph, see {.fn edge_density}."
    ))
  }

  if (!is.null(initial_membership) && !anyNA(initial_membership)) {
    initial_membership <- as.numeric(initial_membership)
  } else {
    initial_membership <- NULL
  }

  # igraph iterates until the partition stops changing for a negative count.
  if (n_iter <= 0) {
    n_iter <- -1
  }

  has_vertex_weights <- !is.null(vertex_weights) && !all(is.na(vertex_weights))
  has_vertex_in_weights <- !is.null(vertex_in_weights) &&
    !all(is.na(vertex_in_weights))

  if (has_vertex_weights || has_vertex_in_weights) {
    if (!has_vertex_weights) {
      cli::cli_abort(
        "{.arg vertex_in_weights} can only be used together with {.arg vertex_weights}."
      )
    }
    if (objective_function == "er") {
      cli::cli_abort(
        "The ER objective function cannot be used with custom vertex weights."
      )
    }
    vertex_weights <- as.numeric(vertex_weights)
    vertex_in_weights <- if (has_vertex_in_weights) {
      as.numeric(vertex_in_weights)
    }
    if (!all(is.finite(c(vertex_weights, vertex_in_weights)))) {
      cli::cli_abort("Vertex weights must not be infinite or NaN.")
    }
    # Unlike the simple interface, `igraph_community_leiden()` does not check this.
    edge_weights <- weights %||% edge_attr(graph, "weight")
    if (!all(is.na(edge_weights)) && !all(is.finite(edge_weights))) {
      cli::cli_abort("Edge weights must not be infinite or NaN.")
    }
    if (objective_function == "modularity") {
      resolution <- resolution / sum(vertex_weights)
    }
    # `NA`, not `NULL`: `community_leiden_impl()` would read a `weight`
    # vertex attribute for `NULL`.
    res <- community_leiden_impl(
      graph = graph,
      weights = weights,
      vertex_weights = vertex_weights,
      vertex_in_weights = vertex_in_weights %||% NA,
      resolution = resolution,
      beta = beta,
      start = !is.null(initial_membership),
      n_iterations = n_iter,
      membership = initial_membership
    )
  } else {
    res <- community_leiden_simple_impl(
      graph = graph,
      weights = weights,
      objective = objective_function,
      resolution = resolution,
      beta = beta,
      start = !is.null(initial_membership),
      n_iterations = n_iter,
      membership = initial_membership
    )
  }

  res$algorithm <- "leiden"
  res$vcount <- vcount(graph)
  res$membership <- res$membership + 1
  if (igraph_opt("add.vertex.names") && is_named(graph)) {
    res$names <- vertex_attr(graph, "name")
  }
  class(res) <- "communities"
  res
}

#' Community detection algorithm based on interacting fluids
#'
#' The algorithm detects communities based on the simple idea of
#' several fluids interacting in a non-homogeneous environment
#' (the graph topology), expanding and contracting based on their
#' interaction and density.
#'
#' @param graph The input graph. The graph must be simple and connected.
#'   Empty graphs are not supported as well as single vertex graphs.
#'   Edge directions are ignored. Weights are not considered.
#' @param n_communities The number of communities to be found. Must be
#'   greater than 0 and fewer than number of vertices in the graph.
#' @param no.of.communities `r lifecycle::badge("deprecated")` Use `n_communities` instead.
#' @return `cluster_fluid_communities()` returns a [communities()]
#'   object, please see the [communities()] manual page for details.
#' @author Ferran Parés
#' @seealso See [communities()] for extracting the membership,
#' modularity scores, etc. from the results.
#'
#' Other community detection algorithms: [cluster_walktrap()],
#' [cluster_spinglass()],
#' [cluster_leading_eigen()],
#' [cluster_edge_betweenness()],
#' [cluster_fast_greedy()],
#' [cluster_label_prop()]
#' [cluster_louvain()],
#' [cluster_leiden()]
#' @references Parés F, Gasulla DG, et. al. (2018) Fluid Communities: A Competitive,
#' Scalable and Diverse Community Detection Algorithm. In: Complex Networks
#' &amp; Their Applications VI: Proceedings of Complex Networks 2017 (The Sixth
#' International Conference on Complex Networks and Their Applications),
#' Springer, vol 689, p 229, doi: 10.1007/978-3-319-72150-7_19
#' @family community
#' @export
#' @keywords graphs
#' @examples
#' g <- make_graph("Zachary")
#' comms <- cluster_fluid_communities(g, 2)
cluster_fluid_communities <- function(
  graph,
  n_communities,
  no.of.communities = deprecated()
) {
  if (lifecycle::is_present(no.of.communities)) {
    if (!missing(n_communities)) {
      cli::cli_abort(c(
        "Argument {.arg n_communities} of {.fn cluster_fluid_communities} was supplied more than once.",
        i = "It was also supplied via its legacy name {.arg no.of.communities}."
      ))
    }
    lifecycle::deprecate_soft(
      "3.0.0",
      "cluster_fluid_communities(no.of.communities = )",
      "cluster_fluid_communities(n_communities = )"
    )
    n_communities <- no.of.communities
  }

  membership <- community_fluid_communities_impl(
    graph = graph,
    no_of_communities = n_communities
  )

  res <- list()
  res$membership <- membership + 1
  if (igraph_opt("add.vertex.names") && is_named(graph)) {
    res$names <- vertex_attr(graph, "name")
  }
  res$vcount <- vcount(graph)
  res$algorithm <- "fluid communities"
  class(res) <- "communities"
  res
}

#' Community structure via short random walks
#'
#' This function tries to find densely connected subgraphs, also called
#' communities in a graph via random walks. The idea is that short random walks
#' tend to stay in the same community.
#'
#' This function is the implementation of the Walktrap community finding
#' algorithm, see Pascal Pons, Matthieu Latapy: Computing communities in large
#' networks using random walks, https://arxiv.org/abs/physics/0512106
#'
#' @param graph The input graph. Edge directions are ignored in directed
#'   graphs.
#' @inheritParams rlang::args_dots_empty
#' @param weights The weights of the edges. It must be a positive numeric vector,
#'   `NULL` or `NA`. If it is `NULL` and the input graph has a
#'   \sQuote{weight} edge attribute, then that attribute will be used. If
#'   `NULL` and no such attribute is present, then the edges will have equal
#'   weights. Set this to `NA` if the graph was a \sQuote{weight} edge
#'   attribute, but you don't want to use it for community detection. Larger edge
#'   weights increase the probability that an edge is selected by the random
#'   walker. In other words, larger edge weights correspond to stronger connections.
#' @param steps The length of the random walks to perform.
#' @param merges Logical, whether to include the merge matrix in the
#'   result.
#' @param modularity Logical, whether to include the vector of the
#'   modularity scores in the result. If the `membership` argument is true,
#'   then it will always be calculated.
#' @param membership Logical, whether to calculate the membership vector
#'   for the split corresponding to the highest modularity value.
#' @return `cluster_walktrap()` returns a [communities()]
#'   object, please see the [communities()] manual page for details.
#' @author Pascal Pons (<http://psl.pons.free.fr/>) and Gabor Csardi
#' \email{csardi.gabor@@gmail.com} for the R and igraph interface
#' @seealso See [communities()] on getting the actual membership
#' vector, merge matrix, modularity score, etc.
#'
#' [modularity()] and [cluster_fast_greedy()],
#' [cluster_spinglass()],
#' [cluster_leading_eigen()],
#' [cluster_edge_betweenness()], [cluster_louvain()],
#' and [cluster_leiden()] for other community detection
#' methods.
#' @references Pascal Pons, Matthieu Latapy: Computing communities in large
#' networks using random walks, https://arxiv.org/abs/physics/0512106
#' @family community
#' @export
#' @keywords graphs
#' @examples
#'
#' g <- make_full_graph(5) %du% make_full_graph(5) %du% make_full_graph(5)
#' g <- add_edges(g, c(1, 6, 1, 11, 6, 11))
#' cluster_walktrap(g)
#'
cluster_walktrap <- function(
  graph,
  ...,
  weights = NULL,
  steps = 4,
  merges = TRUE,
  modularity = TRUE,
  membership = TRUE
) {
  # BEGIN GENERATED ARG_HANDLE: cluster_walktrap, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    .arg_ambiguous <- base::intersect(base::names(base::substitute(...())), base::c("m", "me"))
    if (base::length(.arg_ambiguous) > 0L) cli::cli_abort("Argument {.arg {(.arg_ambiguous[[1L]])}} matches multiple arguments of {.fn cluster_walktrap}.")
    # Pre-3.0.0 signature: cluster_walktrap(graph, weights, steps, merges, modularity, membership)
    .old_signature <- function(weights, steps, merges, modularity, membership, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn cluster_walktrap}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn cluster_walktrap}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(weights)) base::c(weights = "weights"),
        if (!base::missing(steps)) base::c(steps = "steps"),
        if (!base::missing(merges)) base::c(merges = "merges"),
        if (!base::missing(modularity)) base::c(modularity = "modularity"),
        if (!base::missing(membership)) base::c(membership = "membership")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(weights)) "weights",
      if (!base::missing(steps)) "steps",
      if (!base::missing(merges)) "merges",
      if (!base::missing(modularity)) "modularity",
      if (!base::missing(membership)) "membership"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("weights", "steps", "merges", "modularity", "membership")[base::pmatch(.arg_tags, base::c("weights", "steps", "merges", "modularity", "membership"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `cluster_walktrap()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  cluster_walktrap(", base::paste(base::c("graph", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    cluster_walktrap(", base::paste(base::c("graph", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  ensure_igraph(graph)

  if (membership && !modularity) {
    modularity <- TRUE
  }

  if (is.null(weights) && "weight" %in% edge_attr_names(graph)) {
    weights <- edge_attr(graph, "weight")
  }
  if (!is.null(weights) && !anyNA(weights)) {
    weights <- as.numeric(weights)
  } else {
    weights <- NULL
  }

  on.exit(.Call(Rx_igraph_finalizer))
  res <- .Call(
    Rx_igraph_walktrap_community,
    graph,
    weights,
    as.numeric(steps),
    as.logical(merges),
    as.logical(modularity),
    as.logical(membership)
  )
  if (igraph_opt("add.vertex.names") && is_named(graph)) {
    res$names <- vertex_attr(graph, "name")
  }

  res$vcount <- vcount(graph)
  res$algorithm <- "walktrap"
  if (!is.null(res$membership)) {
    res$membership <- res$membership + 1
  }
  if (!is.null(res$merges)) {
    res$merges <- res$merges + 1
  }
  class(res) <- "communities"
  res
}


#' Community structure detection based on edge betweenness
#'
#' Community structure detection based on the betweenness of the edges
#' in the network. This method is also known as the Girvan-Newman
#' algorithm.
#'
#' The idea behind this method is that the betweenness of the edges connecting
#' two communities is typically high, as many of the shortest paths between
#' vertices in separate communities pass through them. The algorithm
#' successively removes edges with the highest betweenness, recalculating
#' betweenness values after each removal. This way eventually the network splits
#' into two components, then one of these components splits again, and so on,
#' until all edges are removed. The resulting hierarhical partitioning of the
#' vertices can be encoded as a dendrogram.
#'
#' `cluster_edge_betweenness()` returns various information collected
#' through the run of the algorithm. Specifically, `removed.edges` contains
#' the edge IDs in order of the edges' removal; `edge.betweenness` contains
#' the betweenness of each of these at the time of their removal; and
#' `bridges` contains the IDs of edges whose removal caused a split.
#'
#' @param graph The graph to analyze.
#' @inheritParams rlang::args_dots_empty
#' @param weights The weights of the edges. It must be a positive numeric vector,
#'   `NULL` or `NA`. If it is `NULL` and the input graph has a
#'   \sQuote{weight} edge attribute, then that attribute will be used. If
#'   `NULL` and no such attribute is present, then the edges will have equal
#'   weights. Set this to `NA` if the graph was a \sQuote{weight} edge
#'   attribute, but you don't want to use it for community detection. Weights
#'   are connection strengths: the algorithm removes the edge with the highest
#'   ratio of betweenness to weight first, so that a heavy edge is removed later
#'   than a light one of similar betweenness, and the modularity is weighted by
#'   them. Before igraph 3.0.0, weights were path lengths; pass them as
#'   `lengths` for that.
#' @param lengths The lengths of the edges, a positive numeric vector, `NULL`
#'   or `NA`. If given, the betweenness is calculated from shortest paths
#'   whose lengths are the sums of these edge lengths. `NULL` and `NA` mean
#'   unit lengths. Unlike `weights`, no edge attribute is used by default.
#' @param directed Logical, whether to calculate directed edge
#'   betweenness for directed graphs. It is ignored for undirected graphs.
#' @param edge_betweenness Logical, whether to return the edge
#'   betweenness of the edges at the time of their removal.
#' @param merges Logical, whether to return the merge matrix
#'   representing the hierarchical community structure of the network.  This
#'   argument is called `merges`, even if the community structure algorithm
#'   itself is divisive and not agglomerative: it builds the tree from top to
#'   bottom. There is one line for each merge (i.e. split) in matrix, the first
#'   line is the first merge (last split). The communities are identified by
#'   integer number starting from one. Community IDs smaller than or equal to
#'   \eqn{N}, the number of vertices in the graph, belong to singleton
#'   communities, i.e. individual vertices. Before the first merge we have \eqn{N}
#'   communities numbered from one to \eqn{N}. The first merge, the first line of
#'   the matrix creates community \eqn{N+1}, the second merge creates community
#'   \eqn{N+2}, etc.
#' @param bridges Logical, whether to return a list the edge removals
#'   which actually splitted a component of the graph.
#' @param modularity Logical, whether to calculate the maximum
#'   modularity score, considering all possibly community structures along the
#'   edge-betweenness based edge removals.
#' @param membership Logical, whether to calculate the membership
#'   vector corresponding to the highest possible modularity score.
#' @return `cluster_edge_betweenness()` returns a
#'   [communities()] object, please see the [communities()]
#'   manual page for details.
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @seealso [edge_betweenness()] for the definition and calculation
#' of the edge betweenness, [cluster_walktrap()],
#' [cluster_fast_greedy()],
#' [cluster_leading_eigen()] for other community detection
#' methods.
#'
#' See [communities()] for extracting the results of the community
#' detection.
#' @references M Newman and M Girvan: Finding and evaluating community
#' structure in networks, *Physical Review E* 69, 026113 (2004)
#'
#' M E J Newman: Analysis of weighted networks, *Physical Review E* 70,
#' 056131 (2004)
#' @family community
#' @export
#' @keywords graphs
#' @examples
#'
#' g <- sample_pa(100, m = 2, directed = FALSE)
#' eb <- cluster_edge_betweenness(g)
#'
#' g <- make_full_graph(10) %du% make_full_graph(10)
#' g <- add_edges(g, c(1, 11))
#' eb <- cluster_edge_betweenness(g)
#' eb
#'
cluster_edge_betweenness <- function(
  graph,
  ...,
  weights = NULL,
  lengths = NULL,
  directed = TRUE,
  edge_betweenness = TRUE,
  merges = TRUE,
  bridges = TRUE,
  modularity = TRUE,
  membership = TRUE
) {
  # BEGIN GENERATED ARG_HANDLE: cluster_edge_betweenness, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    .arg_ambiguous <- base::intersect(base::names(base::substitute(...())), base::c("m", "me"))
    if (base::length(.arg_ambiguous) > 0L) cli::cli_abort("Argument {.arg {(.arg_ambiguous[[1L]])}} matches multiple arguments of {.fn cluster_edge_betweenness}.")
    # Pre-3.0.0 signature: cluster_edge_betweenness(graph, weights, directed, edge.betweenness, merges, bridges, modularity, membership)
    .old_signature <- function(weights, directed, edge.betweenness, merges, bridges, modularity, membership, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn cluster_edge_betweenness}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn cluster_edge_betweenness}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(weights)) base::c(weights = "weights"),
        if (!base::missing(directed)) base::c(directed = "directed"),
        if (!base::missing(edge.betweenness)) base::c(edge_betweenness = "edge.betweenness"),
        if (!base::missing(merges)) base::c(merges = "merges"),
        if (!base::missing(bridges)) base::c(bridges = "bridges"),
        if (!base::missing(modularity)) base::c(modularity = "modularity"),
        if (!base::missing(membership)) base::c(membership = "membership")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(weights)) "weights",
      if (!base::missing(directed)) "directed",
      if (!base::missing(merges)) "merges",
      if (!base::missing(bridges)) "bridges",
      if (!base::missing(modularity)) "modularity",
      if (!base::missing(membership)) "membership"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      .arg_conflict <- base::intersect(.arg_names, base::c(
        if (!base::missing(edge_betweenness)) "edge_betweenness"
      ))
      if (base::length(.arg_conflict) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn cluster_edge_betweenness} was supplied more than once.", i = "Pass it exactly once, by its new name {.arg {(.arg_conflict)}}."))
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("weights", "directed", "edge.betweenness", "merges", "bridges", "modularity", "membership")[base::pmatch(.arg_tags, base::c("weights", "directed", "edge.betweenness", "merges", "bridges", "modularity", "membership"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `cluster_edge_betweenness()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  cluster_edge_betweenness(", base::paste(base::c("graph", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    cluster_edge_betweenness(", base::paste(base::c("graph", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  ensure_igraph(graph)

  if (is.null(weights) && "weight" %in% edge_attr_names(graph)) {
    weights <- edge_attr(graph, "weight")
  }
  if (!is.null(weights) && !all(is.na(weights))) {
    weights <- as.numeric(weights)
  } else {
    weights <- NULL
  }
  if (!is.null(lengths) && !all(is.na(lengths))) {
    lengths <- as.numeric(lengths)
  } else {
    lengths <- NULL
  }

  on.exit(.Call(Rx_igraph_finalizer))
  res <- .Call(
    Rx_igraph_community_edge_betweenness,
    graph,
    weights,
    lengths,
    as.logical(directed),
    as.logical(edge_betweenness),
    as.logical(merges),
    as.logical(bridges),
    as.logical(modularity),
    as.logical(membership)
  )
  if (igraph_opt("add.vertex.names") && is_named(graph)) {
    res$names <- vertex_attr(graph, "name")
  }
  res$vcount <- vcount(graph)
  res$algorithm <- "edge betweenness"
  if (!is.null(res$membership)) {
    res$membership <- res$membership + 1
  }
  if (!is.null(res$merges)) {
    res$merges <- res$merges + 1
  }
  res$removed.edges <- res$removed.edges + 1
  if (!is.null(res$bridges)) {
    res$bridges <- res$bridges + 1
  }
  class(res) <- "communities"
  res
}

#' Community structure via greedy optimization of modularity
#'
#' This function tries to find dense subgraph, also called communities in
#' graphs via directly optimizing a modularity score.
#'
#' This function implements the fast greedy modularity optimization algorithm
#' for finding community structure, see A Clauset, MEJ Newman, C Moore: Finding
#' community structure in very large networks,
#' http://www.arxiv.org/abs/cond-mat/0408187 for the details.
#'
#' @param graph The input graph. It must be undirected and must not have
#'   multi-edges.
#' @inheritParams rlang::args_dots_empty
#' @param merges Logical, whether to return the merge matrix.
#' @param modularity Logical, whether to return a vector containing the
#'   modularity after each merge.
#' @param membership Logical, whether to calculate the membership vector
#'   corresponding to the maximum modularity score, considering all possible
#'   community structures along the merges.
#' @param weights The weights of the edges. It must be a positive numeric vector,
#'   `NULL` or `NA`. If it is `NULL` and the input graph has a
#'   \sQuote{weight} edge attribute, then that attribute will be used. If
#'   `NULL` and no such attribute is present, then the edges will have equal
#'   weights. Set this to `NA` if the graph was a \sQuote{weight} edge
#'   attribute, but you don't want to use it for community detection. A larger
#'   edge weight means a stronger connection for this function.
#' @return `cluster_fast_greedy()` returns a [communities()]
#'   object, please see the [communities()] manual page for details.
#' @author Tamas Nepusz \email{ntamas@@gmail.com} and Gabor Csardi
#' \email{csardi.gabor@@gmail.com} for the R interface.
#' @seealso [communities()] for extracting the results.
#'
#' See also [cluster_walktrap()],
#' [cluster_spinglass()],
#' [cluster_leading_eigen()] and
#' [cluster_edge_betweenness()], [cluster_louvain()]
#' [cluster_leiden()] for other methods.
#' @references A Clauset, MEJ Newman, C Moore: Finding community structure in
#' very large networks, http://www.arxiv.org/abs/cond-mat/0408187
#' @family community
#' @export
#' @keywords graphs
#' @examples
#'
#' g <- make_full_graph(5) %du% make_full_graph(5) %du% make_full_graph(5)
#' g <- add_edges(g, c(1, 6, 1, 11, 6, 11))
#' fc <- cluster_fast_greedy(g)
#' membership(fc)
#' sizes(fc)
#'
cluster_fast_greedy <- function(
  graph,
  ...,
  merges = TRUE,
  modularity = TRUE,
  membership = TRUE,
  weights = NULL
) {
  # BEGIN GENERATED ARG_HANDLE: cluster_fast_greedy, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    .arg_ambiguous <- base::intersect(base::names(base::substitute(...())), base::c("m", "me"))
    if (base::length(.arg_ambiguous) > 0L) cli::cli_abort("Argument {.arg {(.arg_ambiguous[[1L]])}} matches multiple arguments of {.fn cluster_fast_greedy}.")
    # Pre-3.0.0 signature: cluster_fast_greedy(graph, merges, modularity, membership, weights)
    .old_signature <- function(merges, modularity, membership, weights, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn cluster_fast_greedy}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn cluster_fast_greedy}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(merges)) base::c(merges = "merges"),
        if (!base::missing(modularity)) base::c(modularity = "modularity"),
        if (!base::missing(membership)) base::c(membership = "membership"),
        if (!base::missing(weights)) base::c(weights = "weights")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(merges)) "merges",
      if (!base::missing(modularity)) "modularity",
      if (!base::missing(membership)) "membership",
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
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("merges", "modularity", "membership", "weights")[base::pmatch(.arg_tags, base::c("merges", "modularity", "membership", "weights"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `cluster_fast_greedy()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  cluster_fast_greedy(", base::paste(base::c("graph", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    cluster_fast_greedy(", base::paste(base::c("graph", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  ensure_igraph(graph)

  if (is.null(weights) && "weight" %in% edge_attr_names(graph)) {
    weights <- edge_attr(graph, "weight")
  }
  if (!is.null(weights) && !all(is.na(weights))) {
    weights <- as.numeric(weights)
  } else {
    weights <- NULL
  }

  on.exit(.Call(Rx_igraph_finalizer))
  res <- .Call(
    Rx_igraph_community_fastgreedy,
    graph,
    as.logical(merges),
    as.logical(modularity),
    as.logical(membership),
    weights
  )
  if (igraph_opt("add.vertex.names") && is_named(graph)) {
    res$names <- vertex_attr(graph, "name")
  }
  res$algorithm <- "fast greedy"
  res$vcount <- vcount(graph)
  if (!is.null(res$membership)) {
    res$membership <- res$membership + 1
  }
  if (!is.null(res$merges)) {
    res$merges <- res$merges + 1
  }
  class(res) <- "communities"
  res
}

igraph.i.levc.arp <- function(externalP, externalE) {
  f <- function(v) {
    v <- as.numeric(v)
    .Call(R_igraph_levc_arpack_multiplier, externalP, externalE, v)
  }
  f
}


#' Community structure detecting based on the leading eigenvector of the
#' community matrix
#'
#' This function tries to find densely connected subgraphs in a graph by
#' calculating the leading non-negative eigenvector of the modularity matrix of
#' the graph.
#'
#' The function documented in these section implements the \sQuote{leading
#' eigenvector} method developed by Mark Newman, see the reference below.
#'
#' The heart of the method is the definition of the modularity matrix,
#' `B`, which is `B=A-P`, `A` being the adjacency matrix of the
#' (undirected) network, and `P` contains the probability that certain
#' edges are present according to the \sQuote{configuration model}. In other
#' words, a `P[i,j]` element of `P` is the probability that there is
#' an edge between vertices `i` and `j` in a random network in which
#' the degrees of all vertices are the same as in the input graph.
#'
#' The leading eigenvector method works by calculating the eigenvector of the
#' modularity matrix for the largest positive eigenvalue and then separating
#' vertices into two community based on the sign of the corresponding element
#' in the eigenvector. If all elements in the eigenvector are of the same sign
#' that means that the network has no underlying comuunity structure.  Check
#' Newman's paper to understand why this is a good method for detecting
#' community structure.
#'
#' @param graph The input graph. Should be undirected as the method needs a
#'   symmetric matrix.
#' @param steps The number of steps to take, this is actually the number of
#'   tries to make a step. It is not a particularly useful parameter.
#' @param weights The weights of the edges. It must be a positive numeric vector,
#'   `NULL` or `NA`. If it is `NULL` and the input graph has a
#'   \sQuote{weight} edge attribute, then that attribute will be used. If
#'   `NULL` and no such attribute is present, then the edges will have equal
#'   weights. Set this to `NA` if the graph was a \sQuote{weight} edge
#'   attribute, but you don't want to use it for community detection. A larger
#'   edge weight means a stronger connection for this function.
#' @param start `NULL`, or a numeric membership vector, giving the start
#'   configuration of the algorithm.
#' @param options A named list to override some ARPACK options.
#' @param callback Callback function. This
#'   is called after each iteration, after calculating the leading eigenvector of
#'   the modularity matrix. See details below. Default: `NULL`.
#' @param extra Additional argument to supply to the callback function.
#' @param env The environment in which the callback function is evaluated.
#' @return `cluster_leading_eigen()` returns a named list with the
#'   following members:
#'   \describe{
#'     \item{membership}{
#'       The membership vector at the end of the algorithm,
#'       when no more splits are possible.
#'     }
#'     \item{merges}{
#'       The merges matrix starting from the state
#'       described by the `membership` member.
#'       This is a two-column matrix and each line describes a merge of two communities,
#'       the first line is the first merge and it creates community \sQuote{`N`},
#'       `N` is the number of initial communities in the graph,
#'       the second line creates community `N+1`, etc.
#'     }
#'     \item{options}{
#'       Information about the underlying ARPACK computation, see [arpack()] for details.
#'     }
#'   }
#' @section Callback functions: The `callback` argument can be used to
#' supply a function that is called after each eigenvector calculation. The
#' following arguments are supplied to this function:
#'
#' \describe{
#'     \item{membership}{
#'       The actual membership vector, with zero-based indexing.
#'     }
#'     \item{community}{
#'       The community that the algorithm just tried to split, community numbering starts with zero here.
#'     }
#'     \item{value}{
#'       The eigenvalue belonging to the leading eigenvector the algorithm just found.
#'     }
#'     \item{vector}{
#'       The leading eigenvector the algorithm just found.
#'     }
#'     \item{multiplier}{
#'       An R function that can be used to multiple the actual modularity matrix
#'       with an arbitrary vector.
#'       Supply the vector as an argument to perform this multiplication.
#'       This function can be used with ARPACK.
#'     }
#'     \item{extra}{
#'       The `extra` argument that was passed to `cluster_leading_eigen()`.
#'     }
#'   }
#'
#'   The callback function should return a scalar number. If this number
#'   is non-zero, then the clustering is terminated.
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @seealso [modularity()], [cluster_walktrap()],
#' [cluster_edge_betweenness()],
#' [cluster_fast_greedy()], [as.dendrogram()]
#' @references MEJ Newman: Finding community structure using the eigenvectors
#' of matrices, Physical Review E 74 036104, 2006.
#' @family community
#' @export
#' @keywords graphs
#' @examples
#'
#' g <- make_full_graph(5) %du% make_full_graph(5) %du% make_full_graph(5)
#' g <- add_edges(g, c(1, 6, 1, 11, 6, 11))
#' lec <- cluster_leading_eigen(g)
#' lec
#'
#' cluster_leading_eigen(g, start = membership(lec))
#'
cluster_leading_eigen <- function(
  graph,
  steps = -1,
  weights = NULL,
  start = NULL,
  options = arpack_defaults(),
  callback = NULL,
  extra = NULL,
  env = parent.frame()
) {
  if (is.function(options)) {
    lifecycle::deprecate_stop(
      "1.6.0",
      "cluster_leading_eigen(options = 'must be a list')",
      details = c(
        "`arpack_defaults()` is now a function, use `options = arpack_defaults()` instead of `options = arpack_defaults`."
      )
    )
  }

  # Argument checks
  ensure_igraph(graph)

  steps <- as.numeric(steps)

  # Convert start membership to 0-based indexing and determine start flag
  start_flag <- !is.null(start)
  if (start_flag) {
    start <- as.numeric(start) - 1
  }

  options <- modify_list(arpack_defaults(), options)

  res <- community_leading_eigenvector_callback_closure_impl(
    graph = graph,
    weights = weights,
    membership = start,
    steps = steps,
    options = options,
    start = start_flag,
    callback = callback,
    extra = extra,
    env = env
  )

  if (igraph_opt("add.vertex.names") && is_named(graph)) {
    res$names <- vertex_attr(graph, "name")
  }
  res$algorithm <- "leading eigenvector"
  res$vcount <- vcount(graph)
  res$membership <- res$membership + 1
  res$merges <- res$merges + 1
  res$history <- res$history + 1
  class(res) <- "communities"
  res
}

#' Finding communities based on propagating labels
#'
#' This is a fast, nearly linear time algorithm for detecting community
#' structure in networks. In works by labeling the vertices with unique labels
#' and then updating the labels by majority voting in the neighborhood of the
#' vertex.
#'
#' This function implements the community detection method described in:
#' Raghavan, U.N. and Albert, R. and Kumara, S.: Near linear time algorithm to
#' detect community structures in large-scale networks. Phys Rev E 76, 036106.
#' (2007). This version extends the original method by the ability to take edge
#' weights into consideration and also by allowing some labels to be fixed.
#'
#' From the abstract of the paper: \dQuote{In our algorithm every node is
#' initialized with a unique label and at every step each node adopts the label
#' that most of its neighbors currently have. In this iterative process densely
#' connected groups of nodes form a consensus on a unique label to form
#' communities.}
#'
#' @param graph The input graph. Note that the algorithm was originally
#'   defined for undirected graphs. You are advised to set \sQuote{mode} to
#'   `all` if you pass a directed graph here to treat it as
#'   undirected.
#' @param weights The weights of the edges. It must be a positive numeric vector,
#'   `NULL` or `NA`. If it is `NULL` and the input graph has a
#'   \sQuote{weight} edge attribute, then that attribute will be used. If
#'   `NULL` and no such attribute is present, then the edges will have equal
#'   weights. Set this to `NA` if the graph was a \sQuote{weight} edge
#'   attribute, but you don't want to use it for community detection. A larger
#'   edge weight means a stronger connection for this function.
#' @inheritParams rlang::args_dots_empty
#' @param mode Logical, whether to consider edge directions for the label propagation,
#' and if so, in which direction the labels should propagate. Ignored for undirected graphs.
#' "all" means to ignore edge directions (even in directed graphs).
#' "out" means to propagate labels along the natural direction of the edges.
#' "in" means to propagate labels backwards (i.e. from head to tail).
#' @param initial The initial state. If `NULL`, every vertex will have a
#'   different label at the beginning. Otherwise it must be a vector with an
#'   entry for each vertex. Non-negative values denote different labels, negative
#'   entries denote vertices without labels.
#' @param fixed Logical vector denoting which labels are fixed. Of course this
#'   makes sense only if you provided an initial state, otherwise this element
#'   will be ignored. Also note that vertices without labels cannot be fixed.
#' @return `cluster_label_prop()` returns a
#'   [communities()] object, please see the [communities()]
#'   manual page for details.
#' @author Tamas Nepusz \email{ntamas@@gmail.com} for the C implementation,
#' Gabor Csardi \email{csardi.gabor@@gmail.com} for this manual page.
#' @seealso [communities()] for extracting the actual results.
#'
#' [cluster_fast_greedy()], [cluster_walktrap()],
#' [cluster_spinglass()], [cluster_louvain()] and
#' [cluster_leiden()] for other community detection methods.
#' @references Raghavan, U.N. and Albert, R. and Kumara, S.: Near linear time
#' algorithm to detect community structures in large-scale networks. *Phys
#' Rev E* 76, 036106. (2007)
#' @family community
#' @export
#' @keywords graphs
#' @examples
#'
#' g <- sample_gnp(10, 5 / 10) %du% sample_gnp(9, 5 / 9)
#' g <- add_edges(g, c(1, 12))
#' cluster_label_prop(g)
#'
cluster_label_prop <- function(
  graph,
  weights = NULL,
  ...,
  mode = c("out", "in", "all"),
  initial = NULL,
  fixed = NULL
) {
  if (...length() > 0) {
    lifecycle::deprecate_stop(
      "1.6.0",
      "cluster_label_prop(... = )",
      details = "Arguments `initial` and `fixed` must be named."
    )
  }

  cluster_label_prop0(graph, weights, mode, initial, fixed)
}

cluster_label_prop0 <- function(
  graph,
  weights = NULL,
  mode = c("out", "in", "all"),
  initial = NULL,
  fixed = NULL
) {
  # Argument checks
  ensure_igraph(graph)

  # Necessary because evaluated later
  mode <- igraph_match_arg(mode)

  # Function call
  membership <- community_label_propagation_impl(
    graph = graph,
    mode = mode,
    weights = weights,
    initial = initial,
    fixed = fixed
  )

  res <- list()
  if (igraph_opt("add.vertex.names") && is_named(graph)) {
    res$names <- vertex_attr(graph, "name")
  }
  res$vcount <- vcount(graph)
  res$algorithm <- "label propagation"
  res$membership <- membership + 1

  res$modularity <- modularity(
    graph,
    res$membership,
    weights,
    directed = (mode != "all")
  )

  class(res) <- "communities"
  res
}


#' Finding community structure by multi-level optimization of modularity
#'
#' This function implements the multi-level modularity optimization algorithm
#' for finding community structure, see references below. It is based on the
#' modularity measure and a hierarchical approach.
#'
#' This function implements the multi-level modularity optimization algorithm
#' for finding community structure, see VD Blondel, J-L Guillaume, R Lambiotte
#' and E Lefebvre: Fast unfolding of community hierarchies in large networks,
#' <https://arxiv.org/abs/0803.0476> for the details.
#'
#' It is based on the modularity measure and a hierarchical approach.
#' Initially, each vertex is assigned to a community on its own. In every step,
#' vertices are re-assigned to communities in a local, greedy way: each vertex
#' is moved to the community with which it achieves the highest contribution to
#' modularity. When no vertices can be reassigned, each community is considered
#' a vertex on its own, and the process starts again with the merged
#' communities. The process stops when there is only a single vertex left or
#' when the modularity cannot be increased any more in a step. Since igraph 1.3,
#' vertices are processed in a random order.
#'
#' This function was contributed by Tom Gregorovic.
#'
#' @param graph The input graph. It must be undirected.
#' @inheritParams rlang::args_dots_empty
#' @param weights The weights of the edges. It must be a positive numeric vector,
#'   `NULL` or `NA`. If it is `NULL` and the input graph has a
#'   \sQuote{weight} edge attribute, then that attribute will be used. If
#'   `NULL` and no such attribute is present, then the edges will have equal
#'   weights. Set this to `NA` if the graph was a \sQuote{weight} edge
#'   attribute, but you don't want to use it for community detection. A larger
#'   edge weight means a stronger connection for this function.
#'   See [is_weighted()] for how igraph functions use `weights`.
#' @param resolution Optional resolution parameter that allows the user to
#'   adjust the resolution parameter of the modularity function that the algorithm
#'   uses internally. Lower values typically yield fewer, larger clusters. The
#'   original definition of modularity is recovered when the resolution parameter
#'   is set to 1.
#' @return `cluster_louvain()` returns a [communities()]
#'   object, please see the [communities()] manual page for details.
#' @author Tom Gregorovic, Tamas Nepusz \email{ntamas@@gmail.com}
#' @seealso See [communities()] for extracting the membership,
#' modularity scores, etc. from the results.
#'
#' Other community detection algorithms: [cluster_walktrap()],
#' [cluster_spinglass()],
#' [cluster_leading_eigen()],
#' [cluster_edge_betweenness()],
#' [cluster_fast_greedy()],
#' [cluster_label_prop()]
#' [cluster_leiden()]
#' @references Vincent D. Blondel, Jean-Loup Guillaume, Renaud Lambiotte,
#' Etienne Lefebvre: Fast unfolding of communities in large networks. J. Stat.
#' Mech. (2008) P10008
#' @family community
#' @export
#' @keywords graphs
#' @examples
#'
#' # This is so simple that we will have only one level
#' g <- make_full_graph(5) %du% make_full_graph(5) %du% make_full_graph(5)
#' g <- add_edges(g, c(1, 6, 1, 11, 6, 11))
#' cluster_louvain(g)
#'
cluster_louvain <- function(
  graph,
  ...,
  weights = NULL,
  resolution = 1
) {
  # BEGIN GENERATED ARG_HANDLE: cluster_louvain, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: cluster_louvain(graph, weights, resolution)
    .old_signature <- function(weights, resolution, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn cluster_louvain}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn cluster_louvain}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(weights)) base::c(weights = "weights"),
        if (!base::missing(resolution)) base::c(resolution = "resolution")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(weights)) "weights",
      if (!base::missing(resolution)) "resolution"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("weights", "resolution")[base::pmatch(.arg_tags, base::c("weights", "resolution"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `cluster_louvain()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  cluster_louvain(", base::paste(base::c("graph", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    cluster_louvain(", base::paste(base::c("graph", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  # Argument checks
  ensure_igraph(graph)

  resolution <- as.numeric(resolution)

  # Function call
  res <- community_multilevel_impl(
    graph = graph,
    weights = weights,
    resolution = resolution
  )
  if (igraph_opt("add.vertex.names") && is_named(graph)) {
    res$names <- vertex_attr(graph, "name")
  }
  res$vcount <- vcount(graph)
  res$algorithm <- "multi level"
  res$membership <- res$membership + 1
  res$memberships <- res$memberships + 1
  class(res) <- "communities"
  res
}


#' Optimal community structure
#'
#' This function calculates the optimal community structure of a graph, by
#' maximizing the modularity measure over all possible partitions.
#'
#' This function calculates the optimal community structure for a graph, in
#' terms of maximal modularity score.
#'
#' The calculation is done by transforming the modularity maximization into an
#' integer programming problem, and then calling the GLPK library to solve
#' that. Please the reference below for details.
#'
#' Note that modularity optimization is an NP-complete problem, and all known
#' algorithms for it have exponential time complexity. This means that you
#' probably don't want to run this function on larger graphs. Graphs with up to
#' fifty vertices should be fine, graphs with a couple of hundred vertices
#' might be possible.
#'
#' @section Examples:
#' \preformatted{
#'
#' ## Zachary's karate club
#' g <- make_graph("Zachary")
#'
#' ## We put everything into a big 'try' block, in case
#' ## igraph was compiled without GLPK support
#'
#' ## The calculation only takes a couple of seconds
#' oc <- cluster_optimal(g)
#'
#' ## Double check the result
#' print(modularity(oc))
#' print(modularity(g, membership(oc)))
#'
#' ## Compare to the greedy optimizer
#' fc <- cluster_fast_greedy(g)
#' print(modularity(fc))
#' }
#'
#' @param graph The input graph. It may be undirected or directed.
#' @inheritParams rlang::args_dots_empty
#' @param weights The weights of the edges. It must be a positive numeric
#'   vector, `NULL` or `NA`. If it is `NULL` and the input graph has a
#'   \sQuote{weight} edge attribute, then that attribute will be used. If
#'   `NULL` and no such attribute is present, then the edges will have equal
#'   weights. Set this to `NA` if the graph was a \sQuote{weight} edge
#'   attribute, but you don't want to use it for community detection. A larger
#'   edge weight means a stronger connection for this function.
#' @return `cluster_optimal()` returns a [communities()] object,
#'   please see the [communities()] manual page for details.
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @seealso [communities()] for the documentation of the result,
#' [modularity()]. See also [cluster_fast_greedy()] for a
#' fast greedy optimizer.
#' @references Ulrik Brandes, Daniel Delling, Marco Gaertler, Robert Gorke,
#' Martin Hoefer, Zoran Nikoloski, Dorothea Wagner: On Modularity Clustering,
#' *IEEE Transactions on Knowledge and Data Engineering* 20(2):172-188,
#' 2008.
#' @family community
#' @export
#' @keywords graphs
cluster_optimal <- function(
  graph,
  ...,
  weights = NULL
) {
  # BEGIN GENERATED ARG_HANDLE: cluster_optimal, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: cluster_optimal(graph, weights)
    .old_signature <- function(weights, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn cluster_optimal}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn cluster_optimal}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(weights)) base::c(weights = "weights")
      ))
    }
    .arg_given <- base::c(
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
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("weights")[base::pmatch(.arg_tags, base::c("weights"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `cluster_optimal()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  cluster_optimal(", base::paste(base::c("graph", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    cluster_optimal(", base::paste(base::c("graph", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  # Argument checks
  ensure_igraph(graph)

  # Function call
  res <- community_optimal_modularity_impl(
    graph = graph,
    weights = weights
  )

  if (igraph_opt("add.vertex.names") && is_named(graph)) {
    res$names <- vertex_attr(graph, "name")
  }
  res$vcount <- vcount(graph)
  res$algorithm <- "optimal"
  res$membership <- res$membership + 1
  class(res) <- "communities"
  res
}


#' Infomap community finding
#'
#' Find community structure that minimizes the expected description length of a
#' random walker trajectory. If the graph is directed, edge directions will
#' be taken into account.
#'
#' Please see the details of this method in the references given below.
#'
#' @param graph The input graph. Edge directions will be taken into account.
#' @inheritParams rlang::args_dots_empty
#' @param weights Numeric vector of edge weights.
#'   The length must match the number of edges in the graph.  By default (`NULL`) the
#'   \sQuote{`weight`} edge attribute is used as weights. If it is not
#'   present, then all edges are considered to have the same weight.
#'   Larger edge weights correspond to stronger connections.
#'   Set this to `NA` to ignore the `weight` edge attribute.
#' @param vertex_weights Numeric vector of vertex
#'   weights. The length must match the number of vertices in the graph.  By
#'   default (`NULL`) the \sQuote{`weight`} vertex attribute is used as weights. If
#'   it is not present, then all vertices are considered to have the same weight.
#'   A larger vertex weight means a larger probability that the random surfer
#'   jumps to that vertex.
#' @param n_trials The number of attempts to partition the network (can be any
#'   integer value equal or larger than 1).
#' @param modularity Logical, whether to calculate the modularity score
#'   of the detected community structure.
#' @return `cluster_infomap()` returns a [communities()] object,
#'   please see the [communities()] manual page for details.
#' @author Martin Rosvall wrote the original C++ code. This was ported to
#' be more igraph-like by Emmanuel Navarro.  The R interface and
#' some cosmetics was done by Gabor Csardi \email{csardi.gabor@@gmail.com}.
#' @seealso Other community finding methods and [communities()].
#' @references The original paper: M. Rosvall and C. T. Bergstrom, Maps of
#' information flow reveal community structure in complex networks, *PNAS*
#' 105, 1118 (2008) \doi{10.1073/pnas.0706851105}, <https://arxiv.org/abs/0707.0609>
#'
#' A more detailed paper: M. Rosvall, D. Axelsson, and C. T. Bergstrom, The map
#' equation, *Eur. Phys. J. Special Topics* 178, 13 (2009).
#' \doi{10.1140/epjst/e2010-01179-1}, <https://arxiv.org/abs/0906.1405>.
#' @family community
#' @export
#' @keywords graphs
#' @examples
#'
#' ## Zachary's karate club
#' g <- make_graph("Zachary")
#'
#' imc <- cluster_infomap(g)
#' membership(imc)
#' communities(imc)
#'
cluster_infomap <- function(
  graph,
  ...,
  weights = NULL,
  vertex_weights = NULL,
  n_trials = 10,
  modularity = TRUE
) {
  # BEGIN GENERATED ARG_HANDLE: cluster_infomap, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: cluster_infomap(graph, e.weights, v.weights, nb.trials, modularity)
    .old_signature <- function(e.weights, v.weights, nb.trials, modularity, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn cluster_infomap}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn cluster_infomap}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(e.weights)) base::c(weights = "e.weights"),
        if (!base::missing(v.weights)) base::c(vertex_weights = "v.weights"),
        if (!base::missing(nb.trials)) base::c(n_trials = "nb.trials"),
        if (!base::missing(modularity)) base::c(modularity = "modularity")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(modularity)) "modularity"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      .arg_conflict <- base::intersect(.arg_names, base::c(
        if (!base::missing(weights)) "weights",
        if (!base::missing(vertex_weights)) "vertex_weights",
        if (!base::missing(n_trials)) "n_trials"
      ))
      if (base::length(.arg_conflict) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn cluster_infomap} was supplied more than once.", i = "Pass it exactly once, by its new name {.arg {(.arg_conflict)}}."))
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("e.weights", "v.weights", "nb.trials", "modularity")[base::pmatch(.arg_tags, base::c("e.weights", "v.weights", "nb.trials", "modularity"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `cluster_infomap()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  cluster_infomap(", base::paste(base::c("graph", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    cluster_infomap(", base::paste(base::c("graph", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  res <- community_infomap_impl(
    graph = graph,
    e_weights = weights,
    v_weights = vertex_weights,
    nb_trials = n_trials
  )

  if (igraph_opt("add.vertex.names") && is_named(graph)) {
    res$names <- vertex_attr(graph, "name")
  }
  res$vcount <- vcount(graph)
  res$algorithm <- "infomap"
  res$membership <- res$membership + 1
  if (modularity) {
    res$modularity <- modularity(graph, res$membership, weights = weights)
  }
  class(res) <- "communities"
  res
}

#' @rdname communities
#' @method plot communities
#' @export
#' @importFrom graphics plot
plot.communities <- function(
  x,
  y,
  col = membership(x),
  mark.groups = communities(x),
  edge.color = c("black", "red")[crossing(x, y) + 1],
  ...
) {
  plot(
    y,
    vertex.color = col,
    mark.groups = mark.groups,
    edge.color = edge.color,
    ...
  )
}


#' @rdname plot_dendrogram.communities
#' @export
plot_dendrogram <- function(x, mode = NULL, ...) {
  UseMethod("plot_dendrogram")
}


#' Community structure dendrogram plots
#'
#' Plot a hierarchical community structure as a dendrogram.
#'
#' `plot_dendrogram()` supports three different plotting functions, selected via
#' the `mode` argument. By default the plotting function is taken from the
#' `dend.plot.type` igraph option, and it has for possible values:
#' \itemize{ \item `auto` Choose automatically between the plotting
#' functions. As `plot.phylo` is the most sophisticated, that is choosen,
#' whenever the `ape` package is available. Otherwise `plot.hclust`
#' is used.  \item `phylo` Use `plot.phylo` from the `ape`
#' package.  \item `hclust` Use `plot.hclust` from the `stats`
#' package.  \item `dendrogram` Use `plot.dendrogram` from the
#' `stats` package.  }
#'
#' The different plotting functions take different sets of arguments. When
#' using `plot.phylo` (`mode="phylo"`), we have the following syntax:
#' \preformatted{
#'     plot_dendrogram(x, mode="phylo", colbar = palette(),
#'             edge.color = NULL, use.edge.length = FALSE, \dots)
#' } The extra arguments not documented above: \itemize{
#'   \item `colbar` Color bar for the edges.
#'   \item `edge.color` Edge colors. If `NULL`, then the
#'     `colbar` argument is used.
#'   \item `use.edge.length` Passed to `plot.phylo`.
#'   \item `dots` Attitional arguments to pass to `plot.phylo`.
#' }
#'
#' The syntax for `plot.hclust` (`mode="hclust"`): \preformatted{
#'     plot_dendrogram(x, mode="hclust", rect = 0, colbar = palette(),
#'             hang = 0.01, ann = FALSE, main = "", sub = "", xlab = "",
#'             ylab = "", \dots)
#' } The extra arguments not documented above: \itemize{
#'   \item `rect` A numeric scalar, the number of groups to mark on
#'     the dendrogram. The dendrogram is cut into exactly `rect`
#'     groups and they are marked via the `rect.hclust` command. Set
#'     this to zero if you don't want to mark any groups.
#'   \item `colbar` The colors of the rectangles that mark the
#'     vertex groups via the `rect` argument.
#'   \item `hang` Where to put the leaf nodes, this corresponds to the
#'     `hang` argument of `plot.hclust`.
#'   \item `ann`  Whether to annotate the plot, the `ann`
#'     argument of `plot.hclust`.
#'   \item `main` The main title of the plot, the `main` argument
#'     of `plot.hclust`.
#'   \item `sub` The sub-title of the plot, the `sub` argument of
#'     `plot.hclust`.
#'   \item `xlab` The label on the horizontal axis, passed to
#'     `plot.hclust`.
#'   \item `ylab` The label on the vertical axis, passed to
#'     `plot.hclust`.
#'   \item `dots` Attitional arguments to pass to `plot.hclust`.
#' }
#'
#' The syntax for `plot.dendrogram` (`mode="dendrogram"`):
#' \preformatted{
#'     plot_dendrogram(x, \dots)
#' } The extra arguments are simply passed to [as.dendrogram()].
#'
#' @param x An object containing the community structure of a graph. See
#'   [communities()] for details.
#' @param mode Which dendrogram plotting function to use. See details below.
#'   The default `NULL` uses the `dend.plot.type` igraph option.
#' @param \dots Additional arguments to supply to the dendrogram plotting
#'   function.
#' @param use.modularity Logical, whether to use the modularity values
#'   to define the height of the branches.
#' @param palette The color palette to use for colored plots.
#' @return Returns whatever the return value was from the plotting function,
#'   `plot.phylo`, `plot.dendrogram` or `plot.hclust`.
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @method plot_dendrogram communities
#' @family community
#' @export
#' @keywords graphs
#' @examples
#'
#' karate <- make_graph("Zachary")
#' fc <- cluster_fast_greedy(karate)
#' plot_dendrogram(fc)
#'
plot_dendrogram.communities <- function(
  x,
  mode = NULL,
  ...,
  use.modularity = FALSE,
  palette = categorical_pal(8)
) {
  check_vertex_dendrogram(x)
  if (is.null(mode)) {
    mode <- igraph_opt("dend.plot.type")
  }
  mode <- igraph_match_arg(mode, c("auto", "phylo", "hclust", "dendrogram"))

  old_palette <- palette(palette)
  on.exit(palette(old_palette), add = TRUE)

  if (mode == "auto") {
    have_ape <- requireNamespace("ape", quietly = TRUE)
    mode <- if (have_ape) "phylo" else "hclust"
  }

  if (mode == "hclust") {
    dendPlotHclust(x, use.modularity = use.modularity, ...)
  } else if (mode == "dendrogram") {
    dendPlotDendrogram(x, use.modularity = use.modularity, ...)
  } else if (mode == "phylo") {
    dendPlotPhylo(x, use.modularity = use.modularity, ...)
  }
}

#' @importFrom grDevices palette
#' @importFrom graphics plot
#' @importFrom stats rect.hclust
dendPlotHclust <- function(
  communities,
  rect = length(communities),
  colbar = palette(),
  hang = -1,
  ann = FALSE,
  main = "",
  sub = "",
  xlab = "",
  ylab = "",
  ...,
  use.modularity = FALSE
) {
  hc <- as.hclust(communities, hang = hang, use.modularity = use.modularity)
  ret <- plot(
    hc,
    hang = hang,
    ann = ann,
    main = main,
    sub = sub,
    xlab = xlab,
    ylab = ylab,
    ...
  )
  if (rect > 0) {
    rect.hclust(hc, k = rect, border = colbar)
  }
  invisible(ret)
}

#' @importFrom graphics plot
dendPlotDendrogram <- function(
  communities,
  hang = -1,
  ...,
  use.modularity = FALSE
) {
  plot(
    as.dendrogram(communities, hang = hang, use.modularity = use.modularity),
    ...
  )
}

#' @importFrom grDevices palette
#' @importFrom graphics plot
dendPlotPhylo <- function(
  communities,
  colbar = palette(),
  col = colbar[membership(communities)],
  mark.groups = communities(communities),
  use.modularity = FALSE,
  edge.color = "#AAAAAAFF",
  edge.lty = c(1, 2),
  ...
) {
  phy <- ape::as.phylo(communities, use.modularity = use.modularity)

  getedges <- function(tip) {
    repeat {
      ee <- which(!phy$edge[, 1] %in% tip & phy$edge[, 2] %in% tip)
      if (length(ee) <= 1) {
        break
      }
      tip <- c(tip, unique(phy$edge[ee, 1]))
    }
    ed <- which(phy$edge[, 1] %in% tip & phy$edge[, 2] %in% tip)
    eds <- phy$edge[ed, 1]
    good <- which(phy$edge[ed, 1] %in% which(tabulate(eds) != 1))
    ed[good]
  }
  gredges <- lapply(mark.groups, getedges)

  if (length(mark.groups) > 0) {
    ecol <- rep(edge.color, nrow(phy$edge))
    for (gr in seq_along(gredges)) {
      ecol[gredges[[gr]]] <- colbar[gr]
    }
  } else {
    ecol <- edge.color
  }

  elty <- rep(edge.lty[2], nrow(phy$edge))
  elty[unlist(gredges)] <- edge.lty[1]

  plot(phy, edge.color = ecol, edge.lty = elty, tip.color = col, ...)
}

#' Compares community structures using various metrics
#'
#' This function assesses the distance between two community structures.
#'
#'
#' @aliases compare.communities compare.membership
#' @param comm1 A [communities()] object containing a community
#'   structure; or a numeric vector, the membership vector of the first community
#'   structure. The membership vector should contain the community ID of each
#'   vertex, the numbering of the communities starts with one.
#' @param comm2 A [communities()] object containing a community
#'   structure; or a numeric vector, the membership vector of the second
#'   community structure, in the same format as for the previous argument.
#' @param measure Character scalar, the comparison method to use. Possible
#'   values: \sQuote{vi} is the variation of information (VI) metric of Meila
#'   (2003), \sQuote{nmi} is the normalized mutual information measure proposed
#'   by Danon et al. (2005), \sQuote{split.join} is the split-join distance of
#'   can Dongen (2000), \sQuote{rand} is the Rand index of Rand (1971),
#'   \sQuote{adjusted.rand} is the adjusted Rand index by Hubert and Arabie
#'   (1985).
#' @param method `r lifecycle::badge("deprecated")` Use `measure` instead.
#' @return A real number.
#' @author Tamas Nepusz \email{ntamas@@gmail.com}
#' @references Meila M: Comparing clusterings by the variation of information.
#' In: Scholkopf B, Warmuth MK (eds.). *Learning Theory and Kernel
#' Machines: 16th Annual Conference on Computational Learning Theory and 7th
#' Kernel Workshop*, COLT/Kernel 2003, Washington, DC, USA. Lecture Notes in
#' Computer Science, vol. 2777, Springer, 2003. ISBN: 978-3-540-40720-1.
#'
#' Danon L, Diaz-Guilera A, Duch J, Arenas A: Comparing community structure
#' identification. *J Stat Mech* P09008, 2005.
#'
#' van Dongen S: Performance criteria for graph clustering and Markov cluster
#' experiments. Technical Report INS-R0012, National Research Institute for
#' Mathematics and Computer Science in the Netherlands, Amsterdam, May 2000.
#'
#' Rand WM: Objective criteria for the evaluation of clustering methods.
#' *J Am Stat Assoc* 66(336):846-850, 1971.
#'
#' Hubert L and Arabie P: Comparing partitions. *Journal of
#' Classification* 2:193-218, 1985.
#' @family community
#' @export
#' @keywords graphs
#' @examples
#'
#' g <- make_graph("Zachary")
#' sg <- cluster_spinglass(g)
#' le <- cluster_leading_eigen(g)
#' compare(sg, le, measure = "rand")
#' compare(membership(sg), membership(le))
#'
compare <- function(
  comm1,
  comm2,
  measure = c(
    "vi",
    "nmi",
    "split.join",
    "rand",
    "adjusted.rand"
  ),
  method = deprecated()
) {
  UseMethod("compare")
}

#' @method compare communities
#' @family community
#' @export
compare.communities <- function(
  comm1,
  comm2,
  measure = c(
    "vi",
    "nmi",
    "split.join",
    "rand",
    "adjusted.rand"
  ),
  method = deprecated()
) {
  if (lifecycle::is_present(method)) {
    if (!missing(measure)) {
      cli::cli_abort(c(
        "Argument {.arg measure} of {.fn compare} was supplied more than once.",
        i = "It was also supplied via its legacy name {.arg method}."
      ))
    }
    lifecycle::deprecate_soft(
      "3.0.0",
      "compare(method = )",
      "compare(measure = )"
    )
    measure <- method
  }

  i_compare(comm1, comm2, measure)
}

#' @method compare membership
#' @family community
#' @export
compare.membership <- function(
  comm1,
  comm2,
  measure = c(
    "vi",
    "nmi",
    "split.join",
    "rand",
    "adjusted.rand"
  ),
  method = deprecated()
) {
  if (lifecycle::is_present(method)) {
    if (!missing(measure)) {
      cli::cli_abort(c(
        "Argument {.arg measure} of {.fn compare} was supplied more than once.",
        i = "It was also supplied via its legacy name {.arg method}."
      ))
    }
    lifecycle::deprecate_soft(
      "3.0.0",
      "compare(method = )",
      "compare(measure = )"
    )
    measure <- method
  }

  i_compare(comm1, comm2, measure)
}

#' @method compare default
#' @family community
#' @export
compare.default <- compare.membership

i_compare <- function(
  comm1,
  comm2,
  method = c(
    "vi",
    "nmi",
    "split.join",
    "rand",
    "adjusted.rand"
  )
) {
  comm1 <- if (inherits(comm1, "communities")) {
    as.numeric(membership(comm1))
  } else {
    as.numeric(as.factor(comm1))
  }
  comm2 <- if (inherits(comm2, "communities")) {
    as.numeric(membership(comm2))
  } else {
    as.numeric(as.factor(comm2))
  }
  method <- igraph_match_arg(method)
  res <- compare_communities_impl(
    comm1 = comm1,
    comm2 = comm2,
    method = method
  )
  res
}

#' Split-join distance of two community structures
#'
#' The split-join distance between partitions A and B is the sum of the
#' projection distance of A from B and the projection distance of B from
#' A. The projection distance is an asymmetric measure and it is defined as
#' follows:
#'
#' First, each set in partition A is evaluated against all sets in
#' partition B. For each set in partition A, the best matching set in
#' partition B is found and the overlap size is calculated. (Matching is
#' quantified by the size of the overlap between the two sets). Then, the
#' maximal overlap sizes for each set in A are summed together and
#' subtracted from the number of elements in A.
#'
#' The split-join distance will be returned as two numbers, the first is
#' the projection distance of the first partition from the
#' second, while the second number is the projection distance of the second
#' partition from the first. This makes it easier to detect whether a
#' partition is a subpartition of the other, since in this case, the
#' corresponding distance will be zero.
#'
#' @param comm1 The first community structure.
#' @param comm2 The second community structure.
#' @return Two integer numbers, see details below.
#'
#' @references
#' van Dongen S: Performance criteria for graph clustering and Markov
#' cluster experiments. Technical Report INS-R0012, National Research
#' Institute for Mathematics and Computer Science in the Netherlands,
#' Amsterdam, May 2000.
#'
#' @family community
#' @export
split_join_distance <- function(comm1, comm2) {
  comm1 <- if (inherits(comm1, "communities")) {
    as.numeric(membership(comm1))
  } else {
    as.numeric(as.factor(comm1))
  }
  comm2 <- if (inherits(comm2, "communities")) {
    as.numeric(membership(comm2))
  } else {
    as.numeric(as.factor(comm2))
  }
  res <- split_join_distance_impl(
    comm1 = comm1,
    comm2 = comm2
  )
  unlist(res)
}

#' Groups of a vertex partitioning
#'
#' Create a list of vertex groups from some graph clustering or community
#' structure.
#'
#' Currently two methods are defined for this function. The default method
#' works on the output of [components()]. (In fact it works on any
#' object that is a list with an entry called `membership`.)
#'
#' The second method works on [communities()] objects.
#'
#' @aliases groups.default groups.communities
#' @param x Some object that represents a grouping of the vertices. See details
#'   below.
#' @return A named list of numeric or character vectors. The names are just
#'   numbers that refer to the groups. The vectors themselves are numeric or
#'   symbolic vertex IDs.
#' @seealso [components()] and the various community finding
#' functions.
#' @examples
#' g <- make_graph("Zachary")
#' fgc <- cluster_fast_greedy(g)
#' groups(fgc)
#'
#' g2 <- make_ring(10) + make_full_graph(5)
#' groups(components(g2))
#' @family community
#' @export
groups <- function(x) {
  UseMethod("groups")
}

#' @method groups default
#' @family community
#' @export
groups.default <- function(x) {
  vids <- names(x$membership)
  if (is.null(vids)) {
    vids <- seq_along(x$membership)
  }
  tapply(vids, x$membership, simplify = FALSE, function(x) x)
}

#' @method groups communities
#' @family community
#' @export
groups.communities <- function(x) {
  m <- membership(x)
  groups.default(list(membership = m))
}

#' @rdname communities
#' @export
communities <- groups.communities

#' @method "[" communities
#' @family community
#' @export
`[.communities` <- function(x, i) {
  groups(x)[i]
}

#' @method "[[" communities
#' @family community
#' @export
`[[.communities` <- function(x, i) {
  groups(x)[[i]]
}


#' Contract several vertices into a single one
#'
#' This function creates a new graph, by merging several vertices into one. The
#' vertices in the new graph correspond to sets of vertices in the input graph.
#'
#' The attributes of the graph are kept. Graph and edge attributes are
#' unchanged, vertex attributes are combined, according to the
#' `vertex_attr_combine` parameter.
#'
#' @param graph The input graph, it can be directed or undirected.
#' @param mapping A numeric vector that specifies the mapping. Its elements
#'   correspond to the vertices, and for each element the ID in the new graph is
#'   given.
#' @inheritParams rlang::args_dots_empty
#' @param vertex_attr_combine Specifies how to combine the vertex attributes in
#'   the new graph. Please see [attribute.combination()] for details. The
#'   default `NULL` uses the `vertex_attr_combine` igraph option.
#' @return A new graph object.
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @keywords graphs
#' @examples
#'
#' g <- make_ring(10)
#' g$name <- "Ring"
#' V(g)$name <- letters[1:vcount(g)]
#' E(g)$weight <- runif(ecount(g))
#'
#' g2 <- contract(g, rep(1:5, each = 2),
#'   vertex_attr_combine = toString
#' )
#'
#' ## graph and edge attributes are kept, vertex attributes are
#' ## combined using the 'toString' function.
#' print(g2, g = TRUE, v = TRUE, e = TRUE)
#'
#' @export
#' @family functions for manipulating graph structure
contract <- function(
  graph,
  mapping,
  ...,
  vertex_attr_combine = NULL
) {
  # BEGIN GENERATED ARG_HANDLE: contract, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: contract(graph, mapping, vertex.attr.comb)
    .old_signature <- function(vertex.attr.comb, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn contract}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn contract}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(vertex.attr.comb)) base::c(vertex_attr_combine = "vertex.attr.comb")
      ))
    }
    .arg_handle <- .old_signature(...)
    .arg_recovered <- .arg_handle$recovered
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      .arg_conflict <- base::intersect(.arg_names, base::c(
        if (!base::missing(vertex_attr_combine)) "vertex_attr_combine"
      ))
      if (base::length(.arg_conflict) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn contract} was supplied more than once.", i = "Pass it exactly once, by its new name {.arg {(.arg_conflict)}}."))
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("vertex.attr.comb")[base::pmatch(.arg_tags, base::c("vertex.attr.comb"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `contract()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  contract(", base::paste(base::c("graph", "mapping", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    contract(", base::paste(base::c("graph", "mapping", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  if (is.null(vertex_attr_combine)) {
    vertex_attr_combine <- igraph_opt("vertex_attr_combine")
  }

  contract_vertices_impl(
    graph = graph,
    mapping = mapping,
    vertex_attr_comb = vertex_attr_combine
  )
}


#' Voronoi partitioning of a graph
#'
#' @description
#' `r lifecycle::badge("experimental")`
#'
#' This function partitions the vertices of a graph based on a set of generator
#' vertices. Each vertex is assigned to the generator vertex from (or to) which
#' it is closest.
#'
#' [groups()] may be used on the output of this function.
#'
#' @param graph The graph to partition into Voronoi cells.
#' @param generators The generator vertices of the Voronoi cells.
#' @param mode Character string. In directed graphs, whether to compute
#'   distances from generator vertices to other vertices (`"out"`), to
#'   generator vertices from other vertices (`"in"`), or ignore edge
#'   directions entirely (`"all"`). Ignored in undirected graphs.
#' @param tiebreaker Character string that specifies what to do when a vertex
#'   is at the same distance from multiple generators. `"random"` assigns
#'   a minimal-distance generator randomly, `"first"` takes the first one,
#'   and `"last"` takes the last one.
#' @inheritParams distances
#' @inheritParams rlang::args_dots_empty
#' @return A named list with two components:
#'   \describe{
#'     \item{membership}{
#'       numeric vector giving the cluster ID to which each vertex belongs.
#'       Cluster `i` belongs to the `i`-th generator vertex. Vertices that
#'       cannot be reached from any generator get `NA`.
#'     }
#'     \item{distances}{
#'       numeric vector giving the distance of each vertex from its generator
#'     }
#'   }
#' @seealso [distances()]
#' @examples
#'
#' g <- make_lattice(c(10, 10))
#' clu <- voronoi_cells(g, c(25, 43, 67))
#' groups(clu)
#' plot(g, vertex.color = clu$membership)
#'
#' @export
#' @family community
voronoi_cells <- function(
  graph,
  generators,
  ...,
  weights = NULL,
  mode = c("out", "in", "all", "total"),
  tiebreaker = c("random", "first", "last")
) {
  rlang::check_dots_empty()

  res <- voronoi_impl(
    graph = graph,
    generators = generators,
    weights = weights,
    mode = mode,
    tiebreaker = tiebreaker
  )
  # The C core numbers cells from 0 and marks unreachable vertices with -1
  membership <- res$membership + 1
  membership[membership == 0] <- NA
  res$membership <- membership
  res
}

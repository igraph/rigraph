#' Intersection of two or more sets
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `graph.intersection()` was renamed to [intersection()] to create a more
#' consistent API.
#' @inheritParams intersection
#' @keywords internal
#' @export
graph.intersection <- function(...) {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "graph.intersection()", "intersection()")
  intersection(...)
} # nocov end

#' Union of graphs
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `graph.union()` was renamed to [union.igraph()] to create a more
#' consistent API.
#' @inheritParams union.igraph
#' @keywords internal
#' @export
graph.union <- function(..., byname = "auto") {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "graph.union()", "union.igraph()")
  union.igraph(byname = byname, ...)
} # nocov end

#' Difference of two sets
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `graph.difference()` was renamed to [difference()] to create a more
#' consistent API.
#' @inheritParams difference
#' @keywords internal
#' @export
graph.difference <- function(...) {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "graph.difference()", "difference()")
  difference(...)
} # nocov end

#' Disjoint union of graphs
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `graph.disjoint.union()` was renamed to [disjoint_union()] to create a more
#' consistent API.
#' @inheritParams disjoint_union
#' @keywords internal
#' @export
graph.disjoint.union <- function(...) {
  # nocov start
  lifecycle::deprecate_warn(
    "2.0.0",
    "graph.disjoint.union()",
    "disjoint_union()"
  )
  disjoint_union(...)
} # nocov end

#' Compose two graphs as binary relations
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `graph.compose()` was renamed to [compose()] to create a more
#' consistent API.
#' @inheritParams compose
#' @keywords internal
#' @export
graph.compose <- function(g1, g2, byname = "auto") {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "graph.compose()", "compose()")
  compose(g1 = g1, g2 = g2, byname = byname)
} # nocov end

#' Complementer of a graph
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `graph.complementer()` was renamed to [complementer()] to create a more
#' consistent API.
#' @inheritParams complementer
#' @keywords internal
#' @export
graph.complementer <- function(graph, loops = FALSE) {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "graph.complementer()", "complementer()")
  complementer(graph = graph, loops = loops)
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

combine.attrs <- function(
  type = c("g", "v", "e"),
  graphs,
  newsize = NULL,
  maps = NULL,
  maps2 = NULL,
  ignore = character(),
  comb = list("rename")
) {
  type <- igraph_match_arg(type)

  listfun <- switch(
    type,
    "g" = graph_attr_names,
    "v" = vertex_attr_names,
    "e" = edge_attr_names
  )
  getfun <- switch(
    type,
    "g" = graph_attr,
    "v" = vertex_attr,
    "e" = edge_attr
  )
  alist <- lapply(graphs, listfun)
  an <- unique(unlist(alist))
  an <- setdiff(an, ignore)

  getval <- function(which, name) {
    newval <- getfun(graphs[[which]], name)
    if (type == "g") {
      return(newval)
    }
    if (!is.null(maps)) {
      tmpval <- newval[maps[[which]] >= 0]
      mm <- maps[[which]][maps[[which]] >= 0] + 1
      newval <- rep(NA, newsize)
      newval[mm] <- tmpval
    }
    if (!is.null(maps2)) {
      newval <- newval[maps2[[which]] + 1]
    }
    if (!is.null(newsize)) {
      length(newval) <- newsize
    }
    newval
  }

  default_idx <- which(names(comb) == "" | is.na(names(comb)))
  default_comb <- if (length(default_idx) > 0) {
    comb[[default_idx[1]]]
  } else {
    # Backward-compatible standard
    "rename"
  }
  resolve_comb <- function(name) {
    if (nzchar(name) && name %in% names(comb)) {
      comb[[name]]
    } else {
      default_comb
    }
  }

  attr <- list()
  for (name in an) {
    w <- which(sapply(alist, function(x) name %in% x))
    this_comb <- resolve_comb(name)

    if (identical(this_comb, "rename")) {
      renamed <- rename_attr_if_needed(name, w, getval)
      # Assign element-wise (not `c()`) so a later clash that resolves to an
      # already-used `name_<i>` overwrites rather than duplicating it -- the
      # historical behaviour, e.g. under a chain of `%du%`.
      for (nm in names(renamed)) {
        attr[[nm]] <- renamed[[nm]]
      }
    } else if (identical(this_comb, 0) || identical(this_comb, 0L)) {
      # ignore: drop the attribute
    } else {
      vals <- lapply(w, function(w2) getval(w2, name))
      attr[[name]] <- apply_attr_combiner(this_comb, vals, type)
    }
  }
  attr
}

# Historical behaviour for clashing attributes: a value present in a single
# input graph is copied as-is, otherwise each copy is kept side-by-side under a
# disambiguated `name_1`, `name_2`, ... name. Returns a named list to splice
# into the result; `getval` is the per-graph accessor closure from
# `combine.attrs()`.
rename_attr_if_needed <- function(name, w, getval) {
  if (length(w) == 1) {
    stats::setNames(list(getval(w, name)), name)
  } else {
    out <- lapply(w, function(w2) getval(w2, name))
    names(out) <- paste(name, w, sep = "_")
    out
  }
}

apply_attr_combiner <- function(comb, vals, type) {
  if (type == "g") {
    x <- unlist(vals, recursive = FALSE)
    return(apply_one_combiner(comb, x))
  }
  m <- do.call(cbind, vals)
  out <- lapply(seq_len(nrow(m)), function(i) {
    x <- m[i, ]
    x <- x[!is.na(x)]
    apply_one_combiner(comb, x)
  })
  if (all(lengths(out) == 1L)) {
    unlist(out)
  } else {
    out
  }
}

apply_one_combiner <- function(comb, x) {
  if (is.function(comb)) {
    return(comb(x))
  }
  if (length(x) == 0) {
    return(NA)
  }
  switch(
    as.character(comb),
    "3" = sum(x),
    "4" = prod(x),
    "5" = min(x),
    "6" = max(x),
    "7" = sample(x, 1),
    "8" = x[[1]],
    "9" = x[[length(x)]],
    "10" = mean(x),
    "11" = stats::median(x),
    "12" = if (length(x) == 1) x[[1]] else x,
    cli::cli_abort("Unknown attribute combiner code: {.val {comb}}")
  )
}


#' Disjoint union of graphs
#'
#' The union of two or more graphs are created. The graphs are assumed to have
#' disjoint vertex sets.
#'
#' `disjoint_union()` creates a union of two or more disjoint graphs.
#' Thus first the vertices in the second, third, etc. graphs are relabeled to
#' have completely disjoint graphs. Then a simple union is created. This
#' function can also be used via the `%du%` operator.
#'
#' `disjoint_union()` handles graph, vertex and edge attributes.  In
#' particular, it merges vertex and edge attributes using the [vctrs::vec_c()]
#' function. For graphs that lack some vertex/edge attribute, the corresponding
#' values in the new graph are set to a missing value (`NA` for scalar attributes,
#' `NULL` for list attributes). Graph attributes are combined according to
#' `graph_attr_combine`; by default any name clash is resolved by adding
#' suffixes (`_1`, `_2`, ...). See [igraph-attribute-combination] for the
#' available combiners.
#'
#' Note that if both graphs have vertex names (i.e. a `name` vertex
#' attribute), then the concatenated vertex names might be non-unique in the
#' result. A warning is given if this happens.
#'
#' An error is generated if some input graphs are directed and others are
#' undirected.
#'
#' @aliases %du%
#' @param \dots Graph objects or lists of graph objects.
#' @param x,y Graph objects.
#' @param graph_attr_combine Specification for combining shared graph attributes.
#'   The default `NULL` uses the `graph_attr_combine` igraph option (`"rename"`
#'   unless changed via [igraph_options()]), which preserves the historical
#'   behaviour of appending `_1`, `_2`, ... suffixes to clashing attribute
#'   names. See [igraph-attribute-combination] for the available combiners.
#' @return A new graph object.
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @export
#' @keywords graphs
#' @examples
#'
#' ## A star and a ring
#' g1 <- make_star(10, mode = "undirected")
#' V(g1)$name <- letters[1:10]
#' g2 <- make_ring(10)
#' V(g2)$name <- letters[11:20]
#' print_all(g1 %du% g2)
#' @export
disjoint_union <- function(
  ...,
  graph_attr_combine = NULL
) {
  if (is.null(graph_attr_combine)) {
    graph_attr_combine <- igraph_opt("graph_attr_combine")
  }

  graphs <- unlist(
    recursive = FALSE,
    lapply(list(...), function(l) {
      if (is_igraph(l)) list(l) else l
    })
  )
  lapply(graphs, ensure_igraph)

  on.exit(.Call(Rx_igraph_finalizer))
  res <- .Call(Rx_igraph_disjoint_union, graphs)

  ## Graph attributes
  graph_attr_combine <- igraph.i.attribute.combination(
    graph_attr_combine,
    allow_rename = TRUE
  )
  graph.attributes(res) <- combine.attrs("g", graphs, comb = graph_attr_combine)

  ## Vertex attributes
  attr <- list()
  vc <- sapply(graphs, vcount)
  cumvc <- c(0, cumsum(vc))
  for (i in seq_along(graphs)) {
    va <- vertex.attributes(graphs[[i]])
    exattr <- intersect(names(va), names(attr)) # existing and present
    noattr <- setdiff(names(attr), names(va)) # existint and missing
    newattr <- setdiff(names(va), names(attr)) # new
    for (a in seq_along(exattr)) {
      attr[[exattr[a]]] <- vctrs::vec_c(attr[[exattr[a]]], va[[exattr[a]]])
    }
    for (a in seq_along(noattr)) {
      attr[[noattr[a]]] <- vctrs::vec_c(
        attr[[noattr[a]]],
        vctrs::unspecified(vc[[i]])
      )
    }
    for (a in seq_along(newattr)) {
      attr[[newattr[a]]] <- vctrs::vec_c(
        vctrs::unspecified(cumvc[[i]]),
        va[[newattr[a]]]
      )
    }
  }
  vertex.attributes(res) <- attr

  if ("name" %in% names(attr) && anyDuplicated(attr$name) > 0) {
    cli::cli_warn("Duplicate vertex names in disjoint union.")
  }

  ## Edge attributes
  attr <- list()
  ec <- sapply(graphs, ecount)
  cumec <- c(0, cumsum(ec))
  for (i in seq_along(graphs)) {
    ea <- edge.attributes(graphs[[i]])
    exattr <- intersect(names(ea), names(attr)) # existing and present
    noattr <- setdiff(names(attr), names(ea)) # existint and missing
    newattr <- setdiff(names(ea), names(attr)) # new
    for (a in seq_along(exattr)) {
      attr[[exattr[a]]] <- vctrs::vec_c(attr[[exattr[a]]], ea[[exattr[a]]])
    }
    for (a in seq_along(noattr)) {
      attr[[noattr[a]]] <- vctrs::vec_c(
        attr[[noattr[a]]],
        vctrs::unspecified(ec[[i]])
      )
    }
    for (a in seq_along(newattr)) {
      attr[[newattr[a]]] <- vctrs::vec_c(
        vctrs::unspecified(cumec[[i]]),
        ea[[newattr[a]]]
      )
    }
  }
  edge.attributes(res) <- attr

  res
}

#' @export
#' @rdname disjoint_union
#' @family functions for manipulating graph structure
"%du%" <- function(x, y) {
  disjoint_union(x, y)
}

.igraph.graph.union.or.intersection <- function(
  call,
  ...,
  byname,
  keep.all.vertices,
  graph_attr_combine = "rename",
  vertex_attr_combine = "rename",
  edge_attr_combine = "rename"
) {
  graphs <- unlist(
    recursive = FALSE,
    lapply(list(...), function(l) {
      if (is_igraph(l)) list(l) else l
    })
  )
  lapply(graphs, ensure_igraph)
  if (byname != "auto" && !is.logical(byname)) {
    cli::cli_abort("{.arg bynam} must be \"auto\", or \"logical\".")
  }
  nonamed <- sum(sapply(graphs, is_named))
  if (byname == "auto") {
    byname <- all(sapply(graphs, is_named))
    if (nonamed != 0 && nonamed != length(graphs)) {
      cli::cli_warn(
        "Some, but not all graphs are named, not using vertex names."
      )
    }
  } else if (byname && nonamed != length(graphs)) {
    cli::cli_abort("Some graphs are not named.")
  }

  graph_attr_combine <- igraph.i.attribute.combination(
    graph_attr_combine,
    allow_rename = TRUE
  )
  vertex_attr_combine <- igraph.i.attribute.combination(
    vertex_attr_combine,
    allow_rename = TRUE
  )
  edge_attr_combine <- igraph.i.attribute.combination(
    edge_attr_combine,
    allow_rename = TRUE
  )

  edgemaps <- length(unlist(lapply(graphs, edge_attr_names))) != 0

  if (byname) {
    allnames <- lapply(graphs, vertex_attr, "name")
    if (keep.all.vertices) {
      uninames <- unique(unlist(allnames))
      newgraphs <- lapply(graphs, function(g) {
        g <- g + setdiff(uninames, V(g)$name)
        permute(g, match(V(g)$name, uninames))
      })
    } else {
      uninames <- Reduce(intersect, allnames)
      newgraphs <- lapply(graphs, function(g) {
        g <- g - setdiff(V(g)$name, uninames)
        permute(g, match(V(g)$name, uninames))
      })
    }

    on.exit(.Call(Rx_igraph_finalizer))
    if (call == "union") {
      res <- .Call(Rx_igraph_union, newgraphs, edgemaps)
    } else {
      res <- .Call(Rx_igraph_intersection, newgraphs, edgemaps)
    }
    maps <- res$edgemaps
    res <- res$graph

    graph.attributes(res) <- combine.attrs(
      "g",
      newgraphs,
      comb = graph_attr_combine
    )
    vertex.attributes(res) <- combine.attrs(
      "v",
      newgraphs,
      vcount(res),
      ignore = "name",
      comb = vertex_attr_combine
    )
    V(res)$name <- uninames

    ## Edges are a bit more difficult, we need a mapping
    if (edgemaps) {
      edge.attributes(res) <- combine.attrs(
        "e",
        newgraphs,
        ecount(res),
        maps = maps,
        comb = edge_attr_combine
      )
    }
  } else {
    if (!keep.all.vertices) {
      minsize <- min(sapply(graphs, vcount))
      graphs <- lapply(graphs, function(g) {
        vc <- vcount(g)
        if (vc > minsize) {
          g <- g - (minsize + 1):vc
        }
        g
      })
    }

    on.exit(.Call(Rx_igraph_finalizer))
    if (call == "union") {
      res <- .Call(Rx_igraph_union, graphs, edgemaps)
    } else {
      res <- .Call(Rx_igraph_intersection, graphs, edgemaps)
    }
    maps <- res$edgemaps
    res <- res$graph

    graph.attributes(res) <- combine.attrs(
      "g",
      graphs,
      comb = graph_attr_combine
    )
    vertex.attributes(res) <- combine.attrs(
      "v",
      graphs,
      vcount(res),
      comb = vertex_attr_combine
    )

    ## Edges are a bit more difficult, we need a mapping
    if (edgemaps) {
      edge.attributes(res) <- combine.attrs(
        "e",
        graphs,
        ecount(res),
        maps = maps,
        comb = edge_attr_combine
      )
    }
  }

  res
}

#' Union of two or more sets
#'
#' This is an S3 generic function. See `methods("union")`
#' for the actual implementations for various S3 classes. Initially
#' it is implemented for igraph graphs and igraph vertex and edge
#' sequences. See
#' [union.igraph()], and
#' [union.igraph.vs()].
#'
#' @param ... Arguments, their number and interpretation depends on
#'   the function that implements `union()`.
#' @return Depends on the function that implements this method.
#'
#' @family functions for manipulating graph structure
#' @export
union <- function(...) {
  UseMethod("union")
}

#' @method union default
#' @family functions for manipulating graph structure
#' @export
union.default <- function(...) {
  base::union(...)
}

#' Union of graphs
#'
#' The union of two or more graphs are created. The graphs may have identical
#' or overlapping vertex sets.
#'
#' `union()` creates the union of two or more graphs.  Edges which are
#' included in at least one graph will be part of the new graph. This function
#' can be also used via the `%u%` operator.
#'
#' If the `byname` argument is `TRUE` (or `auto` and all graphs
#' are named), then the operation is performed on symbolic vertex names instead
#' of the internal numeric vertex IDs.
#'
#' `union()` keeps the attributes of all graphs. All graph, vertex and
#' edge attributes are copied to the result. By default, if an attribute is
#' present in multiple graphs and would result in a name clash, that attribute
#' is renamed by adding suffixes: `_1`, `_2`, etc. Pass `graph_attr_combine`,
#' `vertex_attr_combine` or `edge_attr_combine` to combine clashing attributes
#' instead, e.g. by summing or by taking the first non-`NA` value. See
#' [igraph-attribute-combination] for the available combiners.
#'
#' The `name` vertex attribute is treated specially if the operation is
#' performed based on symbolic vertex names. In this case `name` must be
#' present in all graphs, and it is not renamed in the result graph.
#'
#' An error is generated if some input graphs are directed and others are
#' undirected.
#'
#' @aliases %u%
#' @param \dots Graph objects or lists of graph objects.
#' @param byname A Logical, or the character scalar `auto`. Whether
#'   to perform the operation based on symbolic vertex names. If it is
#'   `auto`, that means `TRUE` if all graphs are named and `FALSE`
#'   otherwise. A warning is generated if `auto` and some (but not all)
#'   graphs are named.
#' @param graph_attr_combine,vertex_attr_combine,edge_attr_combine Specification for
#'   combining clashing graph, vertex and edge attributes. `vertex_attr_combine`
#'   and `edge_attr_combine` default to `"rename"`; `graph_attr_combine` defaults to
#'   the `graph_attr_combine` igraph option (`"rename"` unless changed via
#'   [igraph_options()]). `"rename"` preserves the historical behaviour of
#'   appending `_1`, `_2`, ... suffixes. See [igraph-attribute-combination] for
#'   the available combiners.
#' @return A new graph object.
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @method union igraph
#' @family functions for manipulating graph structure
#' @export
#' @keywords graphs
#' @examples
#'
#' ## Union of two social networks with overlapping sets of actors
#' net1 <- graph_from_literal(
#'   D - A:B:F:G, A - C - F - A, B - E - G - B, A - B, F - G,
#'   H - F:G, H - I - J
#' )
#' net2 <- graph_from_literal(D - A:F:Y, B - A - X - F - H - Z, F - Y)
#' print_all(net1 %u% net2)
union.igraph <- function(
  ...,
  byname = "auto",
  graph_attr_combine = igraph_opt("graph_attr_combine"),
  vertex_attr_combine = "rename",
  edge_attr_combine = "rename"
) {
  .igraph.graph.union.or.intersection(
    "union",
    ...,
    byname = byname,
    keep.all.vertices = TRUE,
    graph_attr_combine = graph_attr_combine,
    vertex_attr_combine = vertex_attr_combine,
    edge_attr_combine = edge_attr_combine
  )
}

#' @family functions for manipulating graph structure
#' @export
"%u%" <- function(x, y) {
  union(x, y)
}

#' Intersection of two or more sets
#'
#' This is an S3 generic function. See `methods("intersection")`
#' for the actual implementations for various S3 classes. Initially
#' it is implemented for igraph graphs and igraph vertex and edge
#' sequences. See
#' [intersection.igraph()], and
#' [intersection.igraph.vs()].
#'
#' @param ... Arguments, their number and interpretation depends on
#'   the function that implements `intersection()`.
#' @return Depends on the function that implements this method.
#'
#' @family functions for manipulating graph structure
#' @export
intersection <- function(...) {
  UseMethod("intersection")
}

#' Intersection of graphs
#'
#' The intersection of two or more graphs are created.  The graphs may have
#' identical or overlapping vertex sets.
#'
#' `intersection()` creates the intersection of two or more graphs:
#' only edges present in all graphs will be included.  The corresponding
#' operator is `%s%`.
#'
#' If the `byname` argument is `TRUE` (or `auto` and all graphs
#' are named), then the operation is performed on symbolic vertex names instead
#' of the internal numeric vertex IDs.
#'
#' `intersection()` keeps the attributes of all graphs. All graph,
#' vertex and edge attributes are copied to the result. By default, if an
#' attribute is present in multiple graphs and would result in a name clash,
#' that attribute is renamed by adding suffixes: `_1`, `_2`, etc. Pass
#' `graph_attr_combine`, `vertex_attr_combine` or `edge_attr_combine` to combine
#' clashing attributes instead; see [igraph-attribute-combination] for the
#' available combiners.
#'
#' The `name` vertex attribute is treated specially if the operation is
#' performed based on symbolic vertex names. In this case `name` must be
#' present in all graphs, and it is not renamed in the result graph.
#'
#' An error is generated if some input graphs are directed and others are
#' undirected.
#'
#' @aliases %s%
#' @param \dots Graph objects or lists of graph objects.
#' @param byname A Logical, or the character scalar `auto`. Whether
#'   to perform the operation based on symbolic vertex names. If it is
#'   `auto`, that means `TRUE` if all graphs are named and `FALSE`
#'   otherwise. A warning is generated if `auto` and some (but not all)
#'   graphs are named.
#' @param keep.all.vertices Logical, whether to keep vertices that only
#'   appear in a subset of the input graphs.
#' @param graph_attr_combine,vertex_attr_combine,edge_attr_combine Specification for
#'   combining clashing graph, vertex and edge attributes. `vertex_attr_combine`
#'   and `edge_attr_combine` default to `"rename"`; `graph_attr_combine` defaults to
#'   the `graph_attr_combine` igraph option (`"rename"` unless changed via
#'   [igraph_options()]). See [igraph-attribute-combination] for the available
#'   combiners.
#' @return A new graph object.
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @method intersection igraph
#' @family functions for manipulating graph structure
#' @export
#' @keywords graphs
#' @examples
#'
#' ## Common part of two social networks
#' net1 <- graph_from_literal(
#'   D - A:B:F:G, A - C - F - A, B - E - G - B, A - B, F - G,
#'   H - F:G, H - I - J
#' )
#' net2 <- graph_from_literal(D - A:F:Y, B - A - X - F - H - Z, F - Y)
#' print_all(net1 %s% net2)
intersection.igraph <- function(
  ...,
  byname = "auto",
  keep.all.vertices = TRUE,
  graph_attr_combine = igraph_opt("graph_attr_combine"),
  vertex_attr_combine = "rename",
  edge_attr_combine = "rename"
) {
  .igraph.graph.union.or.intersection(
    "intersection",
    ...,
    byname = byname,
    keep.all.vertices = keep.all.vertices,
    graph_attr_combine = graph_attr_combine,
    vertex_attr_combine = vertex_attr_combine,
    edge_attr_combine = edge_attr_combine
  )
}

#' @family functions for manipulating graph structure
#' @export
"%s%" <- function(x, y) {
  intersection(x, y)
}

#' Difference of two sets
#'
#' This is an S3 generic function. See `methods("difference")`
#' for the actual implementations for various S3 classes. Initially
#' it is implemented for igraph graphs (difference of edges in two graphs),
#' and igraph vertex and edge sequences. See
#' [difference.igraph()], and
#' [difference.igraph.vs()].
#'
#' @param ... Arguments, their number and interpretation depends on
#'   the function that implements `difference()`.
#' @return Depends on the function that implements this method.
#'
#' @family functions for manipulating graph structure
#' @export
difference <- function(...) {
  UseMethod("difference")
}


#' Difference of graphs
#'
#' The difference of two graphs are created.
#'
#' `difference()` creates the difference of two graphs. Only edges
#' present in the first graph but not in the second will be be included in the
#' new graph. The corresponding operator is `%m%`.
#'
#' If the `byname` argument is `TRUE` (or `auto` and the graphs
#' are all named), then the operation is performed based on symbolic vertex
#' names. Otherwise numeric vertex IDs are used.
#'
#' `difference()` keeps all attributes (graph, vertex and edge) of the
#' first graph.
#'
#' Note that `big` and `small` must both be directed or both be
#' undirected, otherwise an error message is given.
#'
#' @aliases %m%
#' @param big The left hand side argument of the minus operator. A directed or
#'   undirected graph.
#' @param small The right hand side argument of the minus operator. A directed
#'   ot undirected graph.
#' @param byname A Logical, or the character scalar `auto`. Whether
#'   to perform the operation based on symbolic vertex names. If it is
#'   `auto`, that means `TRUE` if both graphs are named and
#'   `FALSE` otherwise. A warning is generated if `auto` and one graph,
#'   but not both graphs are named.
#' @param ... Ignored, included for S3 compatibility.
#' @return A new graph object.
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @method difference igraph
#' @family functions for manipulating graph structure
#' @export
#' @keywords graphs
#' @examples
#'
#' ## Create a wheel graph
#' wheel <- union(
#'   make_ring(10),
#'   make_star(11, center = 11, mode = "undirected")
#' )
#' V(wheel)$name <- letters[seq_len(vcount(wheel))]
#'
#' ## Subtract a star graph from it
#' sstar <- make_star(6, center = 6, mode = "undirected")
#' V(sstar)$name <- letters[c(1, 3, 5, 7, 9, 11)]
#' G <- wheel %m% sstar
#' print_all(G)
#' plot(G, layout = layout_nicely(wheel))
difference.igraph <- function(big, small, byname = "auto", ...) {
  ensure_igraph(big)
  ensure_igraph(small)
  if (byname != "auto" && !is.logical(byname)) {
    cli::cli_abort("{.arg bynam} must be \"auto\", or \"logical\".")
  }
  nonamed <- is_named(big) + is_named(small)
  if (byname == "auto") {
    byname <- nonamed == 2
    if (nonamed == 1) {
      cli::cli_warn(
        "One, but not both graphs are named, not using vertex names."
      )
    }
  } else if (byname && nonamed != 2) {
    cli::cli_abort("Some graphs are not named.")
  }

  if (byname) {
    bnames <- V(big)$name
    snames <- V(small)$name
    if (!all(snames %in% bnames)) {
      small <- small - setdiff(snames, bnames)
      snames <- V(small)$name
    }
    perm <- match(bnames, snames)
    if (anyNA(perm)) {
      perm[is.na(perm)] <- seq(from = vcount(small) + 1, to = vcount(big))
    }
    big <- permute(big, perm)

    res <- difference_impl(orig = big, sub = small)
    permute(res, match(V(res)$name, bnames))
  } else {
    difference_impl(orig = big, sub = small)
  }
}

#' @family functions for manipulating graph structure
#' @export
"%m%" <- function(x, y) {
  difference(x, y)
}


#' Complementer of a graph
#'
#' A complementer graph contains all edges that were not present in the input
#' graph.
#'
#' `complementer()` creates the complementer of a graph. Only edges
#' which are *not* present in the original graph will be included in the
#' new graph.
#'
#' `complementer()` keeps graph and vertex attriubutes, edge
#' attributes are lost.
#'
#' @param graph The input graph, can be directed or undirected.
#' @inheritParams rlang::args_dots_empty
#' @param loops Logical, whether to generate loop edges.
#' @return A new graph object.
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @family functions for manipulating graph structure
#' @export
#' @keywords graphs
#' @examples
#'
#' ## Complementer of a ring
#' g <- make_ring(10)
#' complementer(g)
#'
#' ## A graph and its complementer give together the full graph
#' g <- make_ring(10)
#' gc <- complementer(g)
#' gu <- union(g, gc)
#' gu
#' isomorphic(gu, make_full_graph(vcount(g)))
#'
complementer <- function(
  graph,
  ...,
  loops = FALSE
) {
  # BEGIN GENERATED ARG_HANDLE: complementer, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: complementer(graph, loops)
    .old_signature <- function(loops, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn complementer}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn complementer}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(loops)) base::c(loops = "loops")
      ))
    }
    .arg_given <- base::c(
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
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("loops")[base::pmatch(.arg_tags, base::c("loops"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `complementer()` with positional or abbreviated arguments"),
        details = base::c(
          i = base::paste0("Detected call:  complementer(", base::paste(base::c("graph", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    complementer(", base::paste(base::c("graph", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  ensure_igraph(graph)

  complementer_impl(graph = graph, loops = as.logical(loops))
}


#' Compose two graphs as binary relations
#'
#' Relational composition of two graph.
#'
#' `compose()` creates the relational composition of two graphs. The
#' new graph will contain an (a,b) edge only if there is a vertex c, such that
#' edge (a,c) is included in the first graph and (c,b) is included in the
#' second graph. The corresponding operator is `%c%`.
#'
#' The function gives an error if one of the input graphs is directed and the
#' other is undirected.
#'
#' If the `byname` argument is `TRUE` (or `auto` and the graphs
#' are all named), then the operation is performed based on symbolic vertex
#' names. Otherwise numeric vertex IDs are used.
#'
#' `compose()` keeps the attributes of both graphs. All graph, vertex
#' and edge attributes are copied to the result. By default, if an attribute
#' is present in both graphs and would result in a name clash, that attribute
#' is renamed by adding suffixes: `_1`, `_2`. Pass `graph_attr_combine`,
#' `vertex_attr_combine` or `edge_attr_combine` to combine clashing attributes
#' instead; see [igraph-attribute-combination] for the available combiners.
#'
#' The `name` vertex attribute is treated specially if the operation is
#' performed based on symbolic vertex names. In this case `name` must be
#' present in both graphs, and it is not renamed in the result graph.
#'
#' Note that an edge in the result graph corresponds to two edges in the input,
#' one in the first graph, one in the second. This mapping is not injective and
#' several edges in the result might correspond to the same edge in the first
#' (and/or the second) graph. The edge attributes in the result graph are
#' updated accordingly.
#'
#' Also note that the function may generate multigraphs, if there are more than
#' one way to find edges (a,b) in g1 and (b,c) in g2 for an edge (a,c) in the
#' result. See [simplify()] if you want to get rid of the multiple
#' edges.
#'
#' The function may create loop edges, if edges (a,b) and (b,a) are present in
#' g1 and g2, respectively, then (a,a) is included in the result. See
#' [simplify()] if you want to get rid of the self-loops.
#'
#' @aliases %c%
#' @param g1 The first input graph.
#' @param g2 The second input graph.
#' @inheritParams rlang::args_dots_empty
#' @param byname A Logical, or the character scalar `auto`. Whether
#'   to perform the operation based on symbolic vertex names. If it is
#'   `auto`, that means `TRUE` if both graphs are named and
#'   `FALSE` otherwise. A warning is generated if `auto` and one graph,
#'   but not both graphs are named.
#' @param graph_attr_combine,vertex_attr_combine,edge_attr_combine Specification for
#'   combining clashing graph, vertex and edge attributes. `vertex_attr_combine`
#'   and `edge_attr_combine` default to `"rename"`; `graph_attr_combine` defaults to
#'   the `graph_attr_combine` igraph option (`"rename"` unless changed via
#'   [igraph_options()]). See [igraph-attribute-combination] for the available
#'   combiners.
#' @return A new graph object.
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @family functions for manipulating graph structure
#' @export
#' @keywords graphs
#' @examples
#'
#' g1 <- make_ring(10)
#' g2 <- make_star(10, mode = "undirected")
#' gc <- compose(g1, g2)
#' print_all(gc)
#' print_all(simplify(gc))
#'
compose <- function(
  g1,
  g2,
  ...,
  byname = "auto",
  graph_attr_combine = NULL,
  vertex_attr_combine = "rename",
  edge_attr_combine = "rename"
) {
  # BEGIN GENERATED ARG_HANDLE: compose, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    # Pre-3.0.0 signature: compose(g1, g2, byname, graph.attr.comb, vertex.attr.comb, edge.attr.comb)
    .old_signature <- function(byname, graph.attr.comb, vertex.attr.comb, edge.attr.comb, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn compose}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn compose}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(byname)) base::c(byname = "byname"),
        if (!base::missing(graph.attr.comb)) base::c(graph_attr_combine = "graph.attr.comb"),
        if (!base::missing(vertex.attr.comb)) base::c(vertex_attr_combine = "vertex.attr.comb"),
        if (!base::missing(edge.attr.comb)) base::c(edge_attr_combine = "edge.attr.comb")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(byname)) "byname"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      .arg_conflict <- base::intersect(.arg_names, base::c(
        if (!base::missing(graph_attr_combine)) "graph_attr_combine",
        if (!base::missing(vertex_attr_combine)) "vertex_attr_combine",
        if (!base::missing(edge_attr_combine)) "edge_attr_combine"
      ))
      if (base::length(.arg_conflict) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn compose} was supplied more than once.", i = "Pass it exactly once, by its new name {.arg {(.arg_conflict)}}."))
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("byname", "graph.attr.comb", "vertex.attr.comb", "edge.attr.comb")[base::pmatch(.arg_tags, base::c("byname", "graph.attr.comb", "vertex.attr.comb", "edge.attr.comb"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `compose()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  compose(", base::paste(base::c("g1", "g2", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    compose(", base::paste(base::c("g1", "g2", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  ensure_igraph(g1)
  ensure_igraph(g2)

  if (is.null(graph_attr_combine)) {
    graph_attr_combine <- igraph_opt("graph_attr_combine")
  }

  if (byname != "auto" && !is.logical(byname)) {
    cli::cli_abort("{.arg bynam} must be \"auto\", or \"logical\".")
  }
  nonamed <- is_named(g1) + is_named(g2)
  if (byname == "auto") {
    byname <- nonamed == 2
    if (nonamed == 1) {
      cli::cli_warn(
        "One, but not both graphs are named, not using vertex names."
      )
    }
  } else if (byname && nonamed != 2) {
    cli::cli_abort("Some graphs are not named.")
  }

  graph_attr_combine <- igraph.i.attribute.combination(
    graph_attr_combine,
    allow_rename = TRUE
  )
  vertex_attr_combine <- igraph.i.attribute.combination(
    vertex_attr_combine,
    allow_rename = TRUE
  )
  edge_attr_combine <- igraph.i.attribute.combination(
    edge_attr_combine,
    allow_rename = TRUE
  )

  if (byname) {
    uninames <- unique(c(V(g1)$name, V(g2)$name))
    if (vcount(g1) < length(uninames)) {
      g1 <- g1 + setdiff(uninames, V(g1)$name)
    }
    if (vcount(g2) < length(uninames)) {
      g2 <- g2 + setdiff(uninames, V(g2)$name)
    }
    if (any(uninames != V(g1)$name)) {
      g1 <- permute(g1, match(V(g1)$name, uninames))
    }
    if (any(uninames != V(g2)$name)) {
      g2 <- permute(g2, match(V(g2)$name, uninames))
    }
  }

  edgemaps <- (length(edge_attr_names(g1)) != 0 ||
    length(edge_attr_names(g2)) != 0)

  on.exit(.Call(Rx_igraph_finalizer))
  res <- .Call(Rx_igraph_compose, g1, g2, edgemaps)
  maps <- list(res$edge_map1, res$edge_map2)
  res <- res$graph

  graphs <- list(g1, g2)
  graph.attributes(res) <- combine.attrs("g", graphs, comb = graph_attr_combine)

  if (byname) {
    vertex.attributes(res) <- combine.attrs(
      "v",
      graphs,
      vcount(res),
      ignore = "name",
      comb = vertex_attr_combine
    )
    V(res)$name <- uninames
  } else {
    vertex.attributes(res) <- combine.attrs(
      "v",
      graphs,
      vcount(res),
      comb = vertex_attr_combine
    )
  }

  if (edgemaps) {
    edge.attributes(res) <- combine.attrs(
      "e",
      graphs,
      ecount(res),
      maps2 = maps,
      comb = edge_attr_combine
    )
  }

  res
}

#' @family functions for manipulating graph structure
#' @export
"%c%" <- function(x, y) {
  compose(x, y)
}

#' Helper function for adding and deleting edges
#'
#' This is a helper function that simplifies adding and deleting
#' edges to/from graphs.
#'
#' `edges()` is an alias for `edge()`.
#'
#' @details
#' When adding edges via `+`, all unnamed arguments of
#' `edge()` (or `edges()`) are concatenated, and then passed to
#' [add_edges()]. They are interpreted as pairs of vertex IDs,
#' and an edge will added between each pair. Named arguments will be
#' used as edge attributes for the new edges. Alternatively, a single
#' two-column matrix or data frame of edge endpoints can be passed as the
#' only unnamed argument.
#'
#' When deleting edges via `-`, all arguments of `edge()` (or
#' `edges()`) are concatenated via `c()` and passed to
#' [delete_edges()]. A single two-column matrix or data frame of edge
#' endpoints can also be passed as the only argument.
#'
#' @param ... See details below.
#' @return A special object that can be used with together with
#'   igraph graphs and the plus and minus operators.
#'
#' @family functions for manipulating graph structure
#'
#' @export
#' @examples
#' g <- make_ring(10) %>%
#'   set_edge_attr("color", value = "red")
#'
#' g <- g + edge(1, 5, color = "green") +
#'   edge(2, 6, color = "blue") -
#'   edge("8|9")
#'
#' E(g)[[]]
#'
#' g %>%
#'   add_layout_(in_circle()) %>%
#'   plot()
#'
#' g <- make_ring(10) + edges(1:10)
#' plot(g)
edge <- function(...) {
  structure(list(...), class = "igraph.edge")
}

#' @export
#' @rdname edge
edges <- edge

#' Helper function for adding and deleting vertices
#'
#' This is a helper function that simplifies adding and deleting
#' vertices to/from graphs.
#'
#' `vertices()` is an alias for `vertex()`.
#'
#' @details
#' When adding vertices via `+`, all unnamed arguments are interpreted
#' as vertex names of the new vertices. Named arguments are interpreted as
#' vertex attributes for the new vertices.
#'
#' When deleting vertices via `-`, all arguments of `vertex()` (or
#' `vertices()`) are concatenated via `c()` and passed to
#' [delete_vertices()].
#'
#' @param ... See details below.
#' @return A special object that can be used with together with
#'   igraph graphs and the plus and minus operators.
#'
#' @family functions for manipulating graph structure
#'
#' @export
#' @examples
#' g <- make_(ring(10), with_vertex_(name = LETTERS[1:10])) +
#'   vertices("X", "Y")
#' g
#' plot(g)
vertex <- function(...) {
  args <- list(...)
  arg_names <- names(args)

  # Check for duplicate named arguments
  if (!is.null(arg_names)) {
    named_args <- arg_names[nzchar(arg_names)]
    if (anyDuplicated(named_args)) {
      duplicates <- unique(named_args[duplicated(named_args)])
      cli::cli_abort(
        "Duplicate attribute {cli::qty(duplicates)}name{?s} in {.fn vertices}: {.val {duplicates}}."
      )
    }
  }

  structure(args, class = "igraph.vertex")
}

#' @export
#' @rdname vertex
vertices <- vertex

#' Helper function to add or delete edges along a path
#'
#' This function can be used to add or delete edges that form a path.
#'
#' @details
#' When adding edges via `+`, all unnamed arguments are
#' concatenated, and each element of a final vector is interpreted
#' as a vertex in the graph. For a vector of length \eqn{n+1}, \eqn{n}
#' edges are then added, from vertex 1 to vertex 2, from vertex 2 to vertex
#' 3, etc. Named arguments will be used as edge attributes for the new
#' edges.
#'
#' When deleting edges, all attributes are concatenated and then passed
#' to [delete_edges()].
#'
#' @param ... See details below.
#' @return A special object that can be used together with igraph
#'   graphs and the plus and minus operators.
#'
#' @family functions for manipulating graph structure
#'
#' @export
#' @examples
#' # Create a (directed) wheel
#' g <- make_star(11, center = 1) + path(2:11, 2)
#' plot(g)
#'
#' g <- make_empty_graph(directed = FALSE, n = 10) %>%
#'   set_vertex_attr("name", value = letters[1:10])
#'
#' g2 <- g + path("a", "b", "c", "d")
#' plot(g2)
#'
#' g3 <- g2 + path("e", "f", "g", weight = 1:2, color = "red")
#' E(g3)[[]]
#'
#' g4 <- g3 + path(c("f", "c", "j", "d"), width = 1:3, color = "green")
#' E(g4)[[]]
path <- function(...) {
  structure(list(...), class = "igraph.path")
}

#' Add vertices, edges or another graph to a graph
#'
#' @details
#'   The plus operator can be used to add vertices or edges to graph.
#'   The actual operation that is performed depends on the type of the
#'   right hand side argument.
#'
#'   - If is is another igraph graph object and they are both
#'     named graphs, then the union of the two graphs are calculated,
#'     see [union()].
#'   - If it is another igraph graph object, but either of the two
#'     are not named, then the disjoint union of
#'     the two graphs is calculated, see [disjoint_union()].
#'   - If it is a numeric scalar, then the specified number of vertices
#'     are added to the graph.
#'   - If it is a character scalar or vector, then it is interpreted as
#'     the names of the vertices to add to the graph.
#'   - If it is an object created with the [vertex()] or
#'     [vertices()] function, then new vertices are added to the
#'     graph. This form is appropriate when one wants to add some vertex
#'     attributes as well. The operands of the `vertices()` function
#'     specifies the number of vertices to add and their attributes as
#'     well.
#'
#'     The unnamed arguments of `vertices()` are concatenated and
#'     used as the \sQuote{`name`} vertex attribute (i.e. vertex
#'     names), the named arguments will be added as additional vertex
#'     attributes. Examples: \preformatted{  g <- g +
#'         vertex(shape="circle", color= "red")
#'   g <- g + vertex("foo", color="blue")
#'   g <- g + vertex("bar", "foobar")
#'   g <- g + vertices("bar2", "foobar2", color=1:2, shape="rectangle")}
#'
#'     `vertex()` is just an alias to `vertices()`, and it is
#'     provided for readability. The user should use it if a single vertex
#'     is added to the graph.
#'
#'   - If it is an object created with the [edge()] or
#'     [edges()] function, then new edges will be added to the
#'     graph. The new edges and possibly their attributes can be specified as
#'     the arguments of the `edges()` function.
#'
#'     The unnamed arguments of `edges()` are concatenated and used
#'     as vertex IDs of the end points of the new edges. The named
#'     arguments will be added as edge attributes.
#'
#'     Examples: \preformatted{  g <- make_empty_graph() +
#'          vertices(letters[1:10]) +
#'          vertices("foo", "bar", "bar2", "foobar2")
#'   g <- g + edge("a", "b")
#'   g <- g + edges("foo", "bar", "bar2", "foobar2")
#'   g <- g + edges(c("bar", "foo", "foobar2", "bar2"), color="red", weight=1:2)}
#'     See more examples below.
#'
#'     `edge()` is just an alias to `edges()` and it is provided
#'     for readability. The user should use it if a single edge is added to
#'     the graph.
#'
#'   - If it is an object created with the [path()] function, then
#'     new edges that form a path are added. The edges and possibly their
#'     attributes are specified as the arguments to the `path()`
#'     function. The non-named arguments are concatenated and interpreted
#'     as the vertex IDs along the path. The remaining arguments are added
#'     as edge attributes.
#'
#'     Examples: \preformatted{  g <- make_empty_graph() + vertices(letters[1:10])
#'   g <- g + path("a", "b", "c", "d")
#'   g <- g + path("e", "f", "g", weight=1:2, color="red")
#'   g <- g + path(c("f", "c", "j", "d"), width=1:3, color="green")}
#'
#'   It is important to note that, although the plus operator is
#'   commutative, i.e. is possible to write \preformatted{  graph <- "foo" + make_empty_graph()}
#'   it is not associative, e.g. \preformatted{  graph <- "foo" + "bar" + make_empty_graph()}
#'   results a syntax error, unless parentheses are used: \preformatted{  graph <- "foo" + ( "bar" + make_empty_graph() )}
#'   For clarity, we suggest to always put the graph object on the left
#'   hand side of the operator: \preformatted{  graph <- make_empty_graph() + "foo" + "bar"}
#'
#' @param e1 First argument, probably an igraph graph, but see details
#'    below.
#' @param e2 Second argument, see details below.
#'
#' @family functions for manipulating graph structure
#'
#' @method + igraph
#' @export
#' @examples
#' # 10 vertices named a,b,c,... and no edges
#' g <- make_empty_graph() + vertices(letters[1:10])
#'
#' # Add edges to make it a ring
#' g <- g + path(letters[1:10], letters[1], color = "grey")
#'
#' # Add some extra random edges
#' g <- g + edges(sample(V(g), 10, replace = TRUE), color = "red")
#' g$layout <- layout_in_circle
#' plot(g)
`+.igraph` <- function(e1, e2) {
  if (!is_igraph(e1) && is_igraph(e2)) {
    left_operand <- e1
    e1 <- e2
    e2 <- left_operand
  }
  if (is_igraph(e2) && is_named(e1) && is_named(e2)) {
    ## Union of graphs
    res <- union(e1, e2)
  } else if (is_igraph(e2)) {
    ## Disjoint union of graphs
    res <- disjoint_union(e1, e2)
  } else if (inherits(e2, "igraph.edge")) {
    ## Adding edges, possibly with attributes
    ## Non-named arguments define the edges
    if (is.null(names(e2))) {
      unnamed <- e2
      attr <- list()
    } else {
      unnamed <- e2[!nzchar(names(e2))]
      attr <- e2[nzchar(names(e2))]
    }
    if (
      length(unnamed) == 1 &&
        (is.data.frame(unnamed[[1]]) || inherits(unnamed[[1]], "matrix"))
    ) {
      ## A single two-column matrix or data frame of edge endpoints,
      ## normalized here so that a deprecation warning names the caller.
      toadd <- edge_pairs_arg(
        unnamed[[1]],
        arg = "edges",
        fn = "add_edges",
        user_env = parent.frame()
      )
      res <- add_edges(e1, toadd, attr = attr)
    } else {
      if (is.null(names(e2))) {
        toadd <- unlist(unnamed, recursive = FALSE)
      } else {
        toadd <- unlist(unnamed)
      }
      res <- add_edges(e1, as_igraph_vs(e1, toadd), attr = attr)
    }
  } else if (inherits(e2, "igraph.vertex")) {
    ## Adding vertices, possibly with attributes
    ## If there is a single unnamed argument, that contains the vertex names
    named <- rlang::have_name(e2)
    unnamed_indices <- which(!named)

    nn <- unlist(e2[unnamed_indices], recursive = FALSE)
    e2 <- c(
      if (!is.null(nn)) list(name = unname(nn)),
      e2[named]
    )

    # When adding vertices via +, all unnamed arguments are interpreted as vertex names of the new vertices.
    res <- add_vertices(e1, nv = vctrs::vec_size_common(!!!e2), attr = e2)
  } else if (inherits(e2, "igraph.path")) {
    ## Adding edges along a path, possibly with attributes
    ## Non-named arguments define the edges
    if (is.null(names(e2))) {
      to_add <- unlist(e2, recursive = FALSE)
      attr <- list()
    } else {
      to_add <- unlist(e2[!nzchar(names(e2))])
      attr <- e2[nzchar(names(e2))]
    }
    to_add <- as_igraph_vs(e1, to_add)
    lt <- length(to_add)
    if (lt > 2) {
      to_add <- c(to_add[1], rep(to_add[2:(lt - 1)], each = 2), to_add[lt])
      res <- add_edges(e1, to_add, attr = attr)
    } else if (lt == 2) {
      res <- add_edges(e1, to_add, attr = attr)
    } else {
      res <- e1
    }
  } else if (is.numeric(e2) && length(e2) == 1) {
    ## Adding some isolate vertices
    res <- add_vertices(e1, e2)
  } else if (is.character(e2)) {
    ## Adding named vertices
    res <- add_vertices(e1, length(e2), name = e2)
  } else {
    cli::cli_abort("Cannot add {.obj_type_friendly {type}} to igraph graph.")
  }
  res
}

#' Delete vertices or edges from a graph
#'
#' @details
#' The minus operator (\sQuote{`-`}) can be used to remove vertices
#' or edges from the graph. The operation performed is selected based on
#' the type of the right hand side argument:
#' \itemize{
#' \item If it is an igraph graph object, then the difference of the
#'   two graphs is calculated, see [difference()].
#' \item If it is a numeric or character vector, then it is interpreted
#'   as a vector of vertex IDs and the specified vertices will be
#'   deleted from the graph. Example: \preformatted{  g <- make_ring(10)
#' V(g)$name <- letters[1:10]
#' g <- g - c("a", "b")}
#' \item If `e2` is a vertex sequence (e.g. created by the
#'   [V()] function), then these vertices will be deleted from
#'   the graph.
#' \item If it is an edge sequence (e.g. created by the [E()]
#'   function), then these edges will be deleted from the graph.
#' \item If it is an object created with the [vertex()] (or the
#'   [vertices()]) function, then all arguments of [vertices()] are
#'   concatenated and the result is interpreted as a vector of vertex
#'   IDs. These vertices will be removed from the graph.
#' \item If it is an object created with the [edge()] (or the
#'   [edges()]) function, then all arguments of [edges()] are
#'   concatenated and then interpreted as edges to be removed from the
#'   graph.
#'   Example: \preformatted{  g <- make_ring(10)
#' V(g)$name <- letters[1:10]
#' E(g)$name <- LETTERS[1:10]
#' g <- g - edge("e|f")
#' g <- g - edge("H")}
#' \item If it is an object created with the [path()] function,
#'   then all [path()] arguments are concatenated and then interpreted
#'   as a path along which edges will be removed from the graph.
#'   Example: \preformatted{  g <- make_ring(10)
#' V(g)$name <- letters[1:10]
#' g <- g - path("a", "b", "c", "d")}
#' }
#'
#' @param e1 Left argument, see details below.
#' @param e2 Right argument, see details below.
#' @return An igraph graph.
#'
#' @family functions for manipulating graph structure
#' @name igraph-minus
#'
#' @method - igraph
#' @export
`-.igraph` <- function(e1, e2) {
  if (missing(e2)) {
    cli::cli_abort("Non-numeric argument to negation operator")
  }
  if (is_igraph(e2)) {
    res <- difference(e1, e2)
  } else if (inherits(e2, "igraph.vertex")) {
    res <- delete_vertices(e1, unlist(e2, recursive = FALSE))
  } else if (inherits(e2, "igraph.edge")) {
    if (
      length(e2) == 1 && (is.data.frame(e2[[1]]) || inherits(e2[[1]], "matrix"))
    ) {
      todel <- e2[[1]]
      if (is_legacy_edge_matrix(todel)) {
        warn_legacy_edge_matrix(
          todel,
          arg = "edges",
          fn = "delete_edges",
          user_env = parent.frame()
        )
        todel <- c(todel)
      }
    } else {
      todel <- unlist(e2, recursive = FALSE)
    }
    res <- delete_edges(e1, todel)
  } else if (inherits(e2, "igraph.path")) {
    todel <- unlist(e2, recursive = FALSE)
    lt <- length(todel)
    if (lt >= 2) {
      todel <- paste(todel[-lt], todel[-1], sep = "|")
      res <- delete_edges(e1, todel)
    } else {
      res <- e1
    }
  } else if (inherits(e2, "igraph.vs")) {
    res <- delete_vertices(e1, e2)
  } else if (inherits(e2, "igraph.es")) {
    res <- delete_edges(e1, e2)
  } else if (is.numeric(e2) || is.character(e2)) {
    res <- delete_vertices(e1, e2)
  } else {
    cli::cli_abort(
      "Cannot substract {.obj_type_friendly {type}} from igraph graph."
    )
  }
  res
}

#' Replicate a graph multiple times
#'
#' The new graph will contain the input graph the given number
#' of times, as unconnected components.
#'
#' @param x The input graph.
#' @param n Number of times to replicate it.
#' @param mark Whether to mark the vertices with a `which` attribute,
#'   an integer number denoting which replication the vertex is coming
#'   from.
#' @param ... Additional arguments to satisfy S3 requirements,
#'   currently ignored.
#'
#' @method rep igraph
#' @family functions for manipulating graph structure
#' @export
#'
#' @examples
#' rings <- make_ring(5) * 5
rep.igraph <- function(x, n, mark = TRUE, ...) {
  if (n < 0) {
    cli::cli_abort("Number of replications must be positive")
  }

  res <- do_call(disjoint_union, .args = replicate(n, x, simplify = FALSE))

  if (mark) {
    V(res)$which <- rep(seq_len(n), each = gorder(x))
  }

  res
}

#' @rdname rep.igraph
#' @method * igraph
#' @export
`*.igraph` <- function(x, n) {
  if (!is_igraph(x) && is_igraph(n)) {
    graph_candidate <- x
    x <- n
    n <- graph_candidate
  }

  if (is.numeric(n) && length(n) == 1) {
    rep.igraph(x, n)
  } else {
    cli::cli_abort(
      "Cannot multiply igraph graph with {.obj_type_friendly {type}}."
    )
  }
}

#' Reverse edges in a graph
#'
#' The new graph will contain the same vertices, edges and attributes as
#' the original graph, except that the direction of the edges selected by
#' their edge IDs in the `edges` argument will be reversed. When reversing
#' all edges, this operation is also known as graph transpose.
#'
#' @param graph The input graph.
#' @param edges The edge IDs of the edges to reverse. The default `NULL`
#'   reverses all edges.
#' @param eids `r lifecycle::badge("deprecated")` Use `edges` instead.
#' @return The result graph where the direction of the edges with the given
#'   IDs are reversed
#'
#' @examples
#'
#' g <- make_graph(~ 1 -+ 2, 2 -+ 3, 3 -+ 4)
#' reverse_edges(g, 2)
#' @family functions for manipulating graph structure
#' @export
reverse_edges <- function(graph, edges = NULL, eids = deprecated()) {
  if (lifecycle::is_present(eids)) {
    if (!missing(edges)) {
      cli::cli_abort(c(
        "Argument {.arg edges} of {.fn reverse_edges} was supplied more than once.",
        i = "It was also supplied via its legacy name {.arg eids}."
      ))
    }
    lifecycle::deprecate_soft(
      "3.0.0",
      "reverse_edges(eids = )",
      "reverse_edges(edges = )"
    )
    edges <- eids
  }

  if (is.null(edges)) {
    edges <- E(graph)
  }

  reverse_edges_impl(
    graph = graph,
    eids = edges
  )
}

#' @rdname reverse_edges
#' @param x The input graph.
#' @method t igraph
#' @export
t.igraph <- function(x) reverse_edges(x)


#' Mycielski transformation of a graph
#'
#' @description
#' `r lifecycle::badge("experimental")`
#'
#' The Mycielskian of a graph is a larger graph
#' formed using a construction due to Jan Mycielski
#' that increases the chromatic number by one
#' while preserving the triangle-free property.
#' The Mycielski construction can be used to create triangle-free graphs
#' with an arbitrarily large chromatic number.
#'
#' @details
#' Let the \eqn{n} vertices of the given graph \eqn{G}
#' be \eqn{v_1, \ldots, v_n}.
#' The Mycielskian of \eqn{G}, denoted \eqn{M(G)},
#' contains \eqn{G} itself as a subgraph,
#' together with \eqn{n + 1} additional vertices:
#' * A vertex \eqn{u_i} corresponding to each vertex \eqn{v_i} of \eqn{G}.
#' * An extra vertex \eqn{w}.
#'
#' The edges are added as follows:
#' * Each vertex \eqn{u_i} is connected to \eqn{w}, forming a star.
#' * For each edge \eqn{(v_i, v_j)} of \eqn{G}, two new edges are added:
#'   \eqn{(u_i, v_j)} and \eqn{(v_i, u_j)}.
#'
#' Thus, if \eqn{G} has \eqn{n} vertices and \eqn{m} edges,
#' the Mycielskian \eqn{M(G)} has \eqn{2n + 1} vertices and \eqn{3m + n} edges.
#'
#' igraph uses an alternative construction in two special cases:
#' * The Mycielskian of the null graph is the singleton graph.
#' * The Mycielskian of the singleton graph is the two-vertex path.
#'
#' This ensures that iterated applications of the construction,
#' starting from the null or singleton graph,
#' always yield connected graphs.
#' In fact, these are the Mycielski graphs
#' that [make_mycielski_graph()] produces.
#'
#' igraph extends the construction to directed graphs,
#' as well as to non-simple graphs,
#' by following the above construction rules literally.
#'
#' This function can apply the Mycielski transformation
#' an arbitrary number of times,
#' controlled by the parameter `k`.
#' The \eqn{k}-th iterated Mycielskian has
#' \eqn{n_k = (n + 1) \cdot 2^k - 1} vertices and
#' \eqn{m_k = ((2m + 2n + 1) \cdot 3^k - n_{k+1}) / 2} edges,
#' where \eqn{n} and \eqn{m} are the vertex and edge count
#' of the original graph, respectively.
#'
#' @param graph The input graph.
#' @param k Integer, the number of Mycielski iterations to perform.
#'   Must be non-negative.
#'   `k = 0` returns a copy of the input graph.
#' @inheritParams rlang::args_dots_empty
#' @return A new graph object, the Mycielskian of the input graph.
#'
#' @concept Mycielski graph
#' @family functions for manipulating graph structure
#' @seealso [make_mycielski_graph()] for creating Mycielski graphs directly.
#' @export
#' @examples
#' # The Mycielskian of a triangle
#' g <- make_full_graph(3)
#' mg <- mycielskian(g)
#' print_all(mg)
#' vcount(mg) # 2 * 3 + 1 = 7
#' ecount(mg) # 3 * 3 + 3 = 12
#'
#' # Two iterations of the Mycielski transformation
#' g <- make_ring(5)
#' mg <- mycielskian(g, k = 2)
#' vcount(mg)
#' ecount(mg)
mycielskian <- function(graph, k = 1, ...) {
  check_dots_empty()
  ensure_igraph(graph)
  mycielskian_impl(graph = graph, k = k)
}

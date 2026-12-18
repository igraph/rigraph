## IGraph library.
## Copyright (C) 2010-2012  Gabor Csardi <csardi.gabor@gmail.com>
## 334 Harvard street, Cambridge, MA 02139 USA

## This program is free software; you can redistribute it and/or modify
## it under the terms of the GNU General Public License as published by
## the Free Software Foundation; either version 2 of the License, or
## (at your option) any later version.

## This program is distributed in the hope that it will be useful,
## but WITHOUT ANY WARRANTY; without even the implied warranty of
## MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
## GNU General Public License for more details.

## You should have received a copy of the GNU General Public License
## along with this program; if not, write to the Free Software
## Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA
## 02110-1301 USA

# Indexing of igraph graphs.
#
# Goals:
# 1. flexible graph manipulation
# 2. to be as close to the usual matrix and adjacency list semantics,
#    as possible
# 3. simple
# 4. fast
# 5. orthogonal
#
# Rules:
# - [ is about the existence of the edges.
# - [ can be used for weights as well, if the graph is weighted.
# - [[ is about adjacent vertices, and essentially works as an
#   adjacency list.
#
# Use cases:
# - G[1,2]      is there an edge from vertex 1 to vertex 2?
# - G[1,1:3]    are there edges from vertex 1 to vertices 1:3?
# - G[1:2,1:3]  are there adges from vertices 1:2 to vertices 1:3?
#               this returns a (possibly sparse) matrix.
# - G[degree(G)==0,1:4]
#               logical vectors work
# - G[1,-1]     negative indices work
#
# - G[[1,]]     adjacent vertices of 1
# - G[[,1]]     adjacent predecessors of 1
# - G[[degree(G),]]
#               logical vectors work
# - G[[-1,]]    negative indices work
#
# - G[1,2,attr="value"]
#               query an edge attribute
# - G[1:3,2,eid=TRUE]
#               create an edge sequence

# The nonzero cells `i` x `j` of the adjacency matrix that
# `as_adjacency_matrix()` returns, found from the edges incident to `i` only:
# one row per edge, with its row and column position in `i` and `j` and its
# value, 1 or `attr`. Parallel edges give one row each, to be summed by the
# caller. A loop gives one row, also in undirected graphs where igraph lists
# it twice among the incident edges of its vertex.
adjacency_cells <- function(x, i, j, attr = NULL, call = rlang::caller_env()) {
  inc <- with_igraph_opt(
    list(return.vs.es = FALSE),
    incident_edges(x, i, mode = "out")
  )
  row <- rep(seq_along(i), lengths(inc))
  eid <- as.numeric(unlist(inc, use.names = FALSE))
  keep <- !duplicated((row - 1) * ecount(x) + eid)
  row <- row[keep]
  eid <- eid[keep]

  el <- ends(x, eid, names = FALSE)
  # For an undirected edge the row vertex may be either end
  other <- ifelse(el[, 1] == i[row], el[, 2], el[, 1])
  col <- match(other, j)
  keep <- !is.na(col)
  eid <- eid[keep]

  value <- if (is.null(attr)) {
    rep(1, length(eid))
  } else {
    value <- edge_attr(x, attr, eid)
    if (!is.numeric(value) && !is.logical(value)) {
      adjacency_attr_abort(attr, call)
    }
    as.numeric(value)
  }

  list(row = row[keep], col = col[keep], value = value)
}

adjacency_attr_abort <- function(attr, call) {
  cli::cli_abort(
    "Edge attribute {.val {attr}} must be numeric or logical to index the adjacency matrix.",
    call = call
  )
}

# The submatrix `i` x `j`, for vertex IDs without duplicates
get_adjacency_submatrix <- function(x, i, j, attr = NULL) {
  cells <- adjacency_cells(x, i, j, attr, call = rlang::caller_env())
  res <- Matrix::sparseMatrix(
    i = cells$row,
    j = cells$col,
    x = cells$value,
    dims = c(length(i), length(j))
  )

  if (is_named(x)) {
    rownames(res) <- vertex_attr(x, "name", i)
    colnames(res) <- vertex_attr(x, "name", j)
  }

  res
}

# The cells `from[k]`, `to[k]`, for vertex IDs
get_adjacency_cells <- function(x, from, to, attr = NULL) {
  if (!any_multiple(x)) {
    # At most one edge per cell: looking the pairs up is faster than
    # scanning the edges incident to `from`. `any_multiple()` is cached.
    eid <- get_edge_ids(x, c(rbind(from, to)), error = FALSE)
    res <- as.numeric(eid != 0)
    if (!is.null(attr) && any(eid != 0)) {
      value <- edge_attr(x, attr, eid[eid != 0])
      if (!is.numeric(value) && !is.logical(value)) {
        adjacency_attr_abort(attr, rlang::caller_env())
      }
      res[eid != 0] <- value
    }
    return(res)
  }

  from_u <- unique(from)
  to_u <- unique(to)
  cells <- adjacency_cells(x, from_u, to_u, attr, call = rlang::caller_env())
  # One key per cell, to sum the parallel edges and to look the pairs up
  key <- (cells$row - 1) * length(to_u) + cells$col
  key_u <- unique(key)
  sums <- as.vector(rowsum(cells$value, match(key, key_u)))
  idx <- match(
    (match(from, from_u) - 1) * length(to_u) + match(to, to_u),
    key_u
  )
  res <- numeric(length(from))
  res[!is.na(idx)] <- sums[idx[!is.na(idx)]]
  res
}


#' Query and manipulate a graph as it were an adjacency matrix
#'
#' @details
#' The single bracket indexes the (possibly weighted) adjacency matrix of
#' the graph. Here is what you can do with it:
#'
#' \enumerate{
#' \item Check whether there is an edge between two vertices (\eqn{v}
#'   and \eqn{w}) in the graph: \preformatted{  graph[v, w]}
#'    A numeric scalar is returned: the number of edges from \eqn{v}
#'     to \eqn{w}, so zero if there is none and more than one if there
#'     are parallel edges.
#'   \item Extract the (sparse) adjacency matrix of the graph, or part of
#'     it: \preformatted{  graph[]
#' graph[1:3,5:6]
#' graph[c(1,3,5),]}
#'     The first variants returns the full adjacency matrix, the other
#'     two return part of it. Every form returns cells of the matrix
#'     that [as_adjacency_matrix()] returns, so a loop counts once,
#'     also in undirected graphs.
#'   \item The `from` and `to` arguments can be used to check
#'     the existence of many edges. In this case, both `from` and
#'     `to` must be present and they must have the same length. They
#'     must contain vertex IDs or names. A numeric vector is returned, of
#'     the same length as `from` and `to`, it contains ones
#'     for existing edges edges and zeros for non-existing ones.
#'     Example: \preformatted{  graph[from=1:3, to=c(2,3,5)]}.
#'   \item For weighted graphs, the `[` operator returns the edge
#'     weights, summed over parallel edges.
#'     For non-existent edges zero weights are returned. Other
#'     edge attributes can be queried as well, by giving the `attr`
#'     argument.
#'   \item Querying edge IDs instead of the existance of edges or edge
#'     attributes. E.g. \preformatted{  graph[1, 2, edges=TRUE]}
#'     returns the ID of the edge between vertices 1 and 2, or zero if
#'     there is no such edge. With vectors of vertices it returns a
#'     matrix of edge IDs. If there are parallel edges, one of their
#'     IDs is returned; `graph[[v, w, edges = TRUE]]` returns all of them.
#'   \item Adding one or more edges to a graph. For this the element(s) of
#'     the imaginary adjacency matrix must be set to a non-zero numeric
#'     value (or `TRUE`): \preformatted{  graph[1, 2] <- 1
#' graph[1:3,1] <- 1
#' graph[from=1:3, to=c(2,3,5)] <- TRUE}
#'     This does not affect edges that are already present in the graph,
#'     i.e. no multiple edges are created.
#'   \item Adding weighted edges to a graph. The `attr` argument
#'     contains the name of the edge attribute to set, so it does not
#'     have to be \sQuote{weight}: \preformatted{  graph[1, 2, attr="weight"]<- 5
#' graph[from=1:3, to=c(2,3,5)] <- c(1,-1,4)}
#'     If an edge is already present in the network, then only its
#'     weights or other attribute are updated. If the graph is already
#'     weighted, then the `attr="weight"` setting is implicit, and
#'     one does not need to give it explicitly.
#'   \item Deleting edges. The replacement syntax allow the deletion of
#'     edges, by specifying `FALSE` or `NULL` as the
#'     replacement value: \preformatted{  graph[v, w] <- FALSE}
#'     removes the edge from vertex \eqn{v} to vertex \eqn{w}.
#'     As this can be used to delete edges between two sets of vertices,
#'     either pairwise: \preformatted{  graph[from=v, to=w] <- FALSE}
#'     or not: \preformatted{  graph[v, w] <- FALSE }
#'     if \eqn{v} and \eqn{w} are vectors of edge IDs or names.
#' }
#'
#' \sQuote{`[`} allows logical indices and negative indices as well,
#' with the usual R semantics. E.g. \preformatted{  graph[degree(graph)==0, 1] <- 1}
#' adds an edge from every isolate vertex to vertex one,
#' and \preformatted{  G <- make_empty_graph(10)
#' G[-1,1] <- TRUE}
#'  creates a star graph.
#'
#' Of course, the indexing operators support vertex names,
#' so instead of a numeric vertex ID a vertex can also be given to
#' \sQuote{`[`} and \sQuote{`[[`}.
#'
#' @param x The graph.
#' @param i Index. Vertex IDs or names or logical vectors. See details
#'   below.
#' @param j Index. Vertex IDs or names or logical vectors. See details
#'   below.
#' @param ... Currently ignored.
#' @param from A numeric or character vector giving vertex IDs or
#'   names. Together with the `to` argument, it can be used to
#'   query/set a sequence of edges. See details below. This argument cannot
#'   be present together with any of the `i` and `j` arguments
#'   and if it is present, then the `to` argument must be present as
#'   well.
#' @param to A numeric or character vector giving vertex IDs or
#'   names. Together with the `from` argument, it can be used to
#'   query/set a sequence of edges. See details below. This argument cannot
#'   be present together with any of the `i` and `j` arguments
#'   and if it is present, then the `from` argument must be present as
#'   well.
#' @param sparse Logical, whether to return sparse matrices.
#' @param edges Logical, whether to return edge IDs.
#' @param drop Logical, whether to drop the dimensions of extent one.
#' @param attr Name of an edge attribute. This attribute is queried and returned.
#'   Default: `NULL`.
#' @return A scalar or matrix. See details below.
#'
#' @family structural queries
#'
#' @method [ igraph
#' @export
`[.igraph` <- function(
  x,
  i,
  j,
  ...,
  from,
  to,
  sparse = igraph_opt("sparsematrices"),
  edges = FALSE,
  drop = TRUE,
  attr = if (is_weighted(x)) "weight"
) {
  ################################################################
  ## Argument checks
  if (
    (!missing(from) || !missing(to)) &&
      (!missing(i) || !missing(j))
  ) {
    cli::cli_abort(
      "Cannot use {.arg from}/{.arg to} together with regular indices"
    )
  }
  if (
    (!missing(from) && missing(to)) ||
      (missing(from) && !missing(to))
  ) {
    cli::cli_abort("Cannot use {.arg from}/{.arg to} without the other")
  }
  if (!missing(from)) {
    if ((!is.numeric(from) && !is.character(from)) || anyNA(from)) {
      cli::cli_abort(
        "{.arg from} must be a numeric or character vector without NAs"
      )
    }
    if ((!is.numeric(to) && !is.character(to)) || anyNA(to)) {
      cli::cli_abort(
        "{.arg to} must be a numeric or character vector without NAs"
      )
    }
    if (length(from) != length(to)) {
      cli::cli_abort("{.arg from} and {.arg to} must have the same length")
    }
  }

  ##################################################################

  if (!missing(from)) {
    if (edges) {
      return(get_edge_ids(x, data.frame(from, to), error = FALSE))
    }
    return(get_adjacency_cells(
      x,
      as_igraph_vs(x, from),
      as_igraph_vs(x, to),
      attr = attr
    ))
  }

  if (missing(i) && missing(j) && !edges) {
    return(as_adjacency_matrix(
      x,
      sparse = sparse,
      weights = if (is.null(attr)) NA else attr
    ))
  }

  # Logical, character or negative indices become vertex IDs.
  # Duplicated indices are looked up once and repeated afterwards.
  i <- if (missing(i)) as.numeric(V(x)) else as_igraph_vs(x, i)
  j <- if (missing(j)) as.numeric(V(x)) else as_igraph_vs(x, j)

  if (edges) {
    # Column-major order, as `matrix()` fills
    pairs <- vctrs::vec_expand_grid(j = j, i = i)
    ids <- get_edge_ids(x, c(rbind(pairs$i, pairs$j)), error = FALSE)
    res <- matrix(ids, nrow = length(i), ncol = length(j))
    if (is_named(x)) {
      dimnames(res) <- list(V(x)$name[i], V(x)$name[j])
    }
    return(res[,, drop = drop])
  }

  i_u <- unique(i)
  j_u <- unique(j)
  sub_adjmat <- get_adjacency_submatrix(x, i = i_u, j = j_u, attr = attr)
  if (length(i_u) != length(i)) {
    sub_adjmat <- sub_adjmat[match(i, i_u), , drop = FALSE]
  }
  if (length(j_u) != length(j)) {
    sub_adjmat <- sub_adjmat[, match(j, j_u), drop = FALSE]
  }

  if (!sparse) {
    as.matrix(sub_adjmat[,, drop = drop])
  } else {
    sub_adjmat[,, drop = drop]
  }
}

#' Query and manipulate a graph as it were an adjacency list
#'
#' @details
#' The double bracket operator indexes the (imaginary) adjacency list
#' of the graph. This can used for the following operations:
#' \enumerate{
#'   \item Querying the adjacent vertices for one or more
#'     vertices: \preformatted{  graph[[1:3,]]
#' graph[[,1:3]]}
#'     The first form gives the successors, the second the predecessors
#'     or the 1:3 vertices. (For undirected graphs they are equivalent.)
#'   \item Querying the incident edges for one or more vertices,
#'     if the `edges` argument is set to
#'     `TRUE`: \preformatted{  graph[[1:3, , edges=TRUE]]
#' graph[[, 1:3, edges=TRUE]]}
#'   \item Querying the edge IDs between two sets or vertices,
#'     if both indices are used. E.g. \preformatted{  graph[[v, w, edges=TRUE]]}
#'     gives the edge IDs of all the edges that exist from vertices
#'     \eqn{v} to vertices \eqn{w}.
#'  }
#'
#' The alternative argument names `from` and `to` can be used
#' instead of the usual `i` and `j`, to make the code more
#' readable: \preformatted{ graph[[from = 1:3]]
#' graph[[from = v, to = w, edges = TRUE]]}
#'
#' \sQuote{`[[`} operators allows logical indices and negative indices
#' as well, with the usual R semantics.
#'
#' Vertex names are also supported, so instead of a numeric vertex ID a
#' vertex can also be given to \sQuote{`[`} and \sQuote{`[[`}.
#'
#' @param x The graph.
#' @param i Index, integer, character or logical, see details below.
#' @param j Index, integer, character or logical, see details below.
#' @param from A numeric or character vector giving vertex IDs or
#'   names. Together with the `to` argument, it can be used to
#'   query/set a sequence of edges. See details below. This argument cannot
#'   be present together with any of the `i` and `j` arguments
#'   and if it is present, then the `to` argument must be present as
#'   well.
#' @param to A numeric or character vector giving vertex IDs or
#'   names. Together with the `from` argument, it can be used to
#'   query/set a sequence of edges. See details below. This argument cannot
#'   be present together with any of the `i` and `j` arguments
#'   and if it is present, then the `from` argument must be present as
#'   well.
#' @param ... Additional arguments are not used currently.
#' @param directed Logical, whether to consider edge directions
#'   in directed graphs. It is ignored for undirected graphs.
#' @param edges Logical, whether to return edge IDs.
#' @param exact Ignored.
#'
#' @family structural queries
#'
#' @method [[ igraph
#' @export
`[[.igraph` <- function(
  x,
  i,
  j,
  from,
  to,
  ...,
  directed = TRUE,
  edges = FALSE,
  exact = TRUE
) {
  getfun <- if (edges) as_adj_edge_list else as_adj_list

  if (!missing(i) && !missing(from)) {
    cli::cli_abort("Cannot use both {.arg i} and {.arg from}")
  }
  if (!missing(j) && !missing(to)) {
    cli::cli_abort("Cannot use both {.arg j} and {.arg to}")
  }
  if (missing(i) && !missing(from)) {
    i <- from
  }
  if (missing(j) && !missing(to)) {
    j <- to
  }

  directed_mode_in <-
    if (missing(i) && missing(j)) {
      getfun(x, mode = if (directed) "out" else "all")
    } else if (missing(j)) {
      if (!edges) {
        adjacent_vertices(x, i, mode = if (directed) "out" else "all")
      } else {
        incident_edges(x, i, mode = if (directed) "out" else "all")
      }
    } else if (missing(i)) {
      if (!edges) {
        adjacent_vertices(x, j, mode = if (directed) "in" else "all")
      } else {
        incident_edges(x, j, mode = if (directed) "in" else "all")
      }
    } else {
      if (!edges) {
        lapply(
          adjacent_vertices(x, i, mode = if (directed) "out" else "all"),
          intersection,
          V(x)[.env$j]
        )
      } else {
        i <- as_igraph_vs(x, i)
        j <- as_igraph_vs(x, j)
        ee <- incident_edges(x, i, mode = if (directed) "out" else "all")
        lapply(seq_along(i), function(yy) {
          from <- i[yy]
          el <- ends(x, ee[[yy]], names = FALSE)
          other <- ifelse(el[, 1] == from, el[, 2], el[, 1])
          ee[[yy]][other %in% j]
        })
      }
    }
}

#' @method length igraph
#' @family structural queries
#' @export
length.igraph <- function(x) {
  vcount(x)
}

expand.grid.unordered <- function(i, j, loops = FALSE, directed = FALSE) {
  grid <- vctrs::vec_expand_grid(i = i, j = j)
  if (!directed) {
    grid <- vctrs::vec_unique(data.frame(
      i = pmin(grid$i, grid$j),
      j = pmax(grid$i, grid$j)
    ))
  }
  if (!loops) {
    grid <- grid[grid[, 1] != grid[, 2], ]
  }
  grid
}

#' @method [<- igraph
#' @family functions for manipulating graph structure
#' @export
`[<-.igraph` <- function(
  x,
  i,
  j,
  ...,
  from,
  to,
  attr = if (is_weighted(x)) "weight",
  loops = FALSE,
  value
) {
  ################################################################
  ## Argument checks
  if (
    (!missing(from) || !missing(to)) &&
      (!missing(i) || !missing(j))
  ) {
    cli::cli_abort(
      "Cannot use {.arg from}/{.arg to} together with regular indices"
    )
  }
  if (
    (!missing(from) && missing(to)) ||
      (missing(from) && !missing(to))
  ) {
    cli::cli_abort("Cannot use {.arg from}/{.arg to} without the other")
  }
  if (
    is.null(attr) &&
      (!is.null(value) && !is.numeric(value) && !is.logical(value))
  ) {
    cli::cli_abort("New value should be NULL, numeric or logical")
  }
  if (is.null(attr) && !is.null(value) && length(value) != 1) {
    cli::cli_abort("Logical or numeric value must be of length 1")
  }
  if (!missing(from)) {
    if ((!is.numeric(from) && !is.character(from)) || anyNA(from)) {
      cli::cli_abort(
        "{.arg from} must be a numeric or character vector without NAs"
      )
    }
    if ((!is.numeric(to) && !is.character(to)) || anyNA(to)) {
      cli::cli_abort(
        "{.arg to} must be a numeric or character vector without NAs"
      )
    }
    if (length(from) != length(to)) {
      cli::cli_abort("{.arg from} and {.arg to} must have the same length")
    }
  }

  ##################################################################

  if (!missing(from)) {
    if (
      is.null(value) ||
        (is.logical(value) && !value) ||
        (is.null(attr) && is.numeric(value) && value == 0)
    ) {
      ## Delete edges
      todel <- get_edge_ids(x, to_vertex_pairs(from, to))
      x <- delete_edges(x, todel)
    } else {
      ## Addition or update of an attribute (or both)
      ids <- get_edge_ids(x, to_vertex_pairs(from, to))
      if (any(ids == 0)) {
        x <- add_edges(x, to_vertex_pairs(from[ids == 0], to[ids == 0]))
      }
      if (!is.null(attr)) {
        ids <- get_edge_ids(x, to_vertex_pairs(from, to))
        x <- set_edge_attr(x, attr, ids, value = value)
      }
    }
  } else if (
    is.null(value) ||
      (is.logical(value) && !value) ||
      (is.null(attr) && is.numeric(value) && value == 0)
  ) {
    ## Delete edges
    if (missing(i) && missing(j)) {
      todel <- seq_len(ecount(x))
    } else if (missing(j)) {
      todel <- unlist(incident_edges(x, vertices = i, mode = "out"))
    } else if (missing(i)) {
      todel <- unlist(incident_edges(x, vertices = j, mode = "in"))
    } else {
      edge_pairs <- expand.grid(i, j)
      edge_ids <- get_edge_ids(x, c(rbind(edge_pairs[, 1], edge_pairs[, 2])))
      todel <- edge_ids[edge_ids != 0]
    }
    x <- delete_edges(x, todel)
  } else {
    ## Addition or update of an attribute (or both)
    i <- if (missing(i)) as.numeric(V(x)) else as_igraph_vs(x, i)
    j <- if (missing(j)) as.numeric(V(x)) else as_igraph_vs(x, j)
    if (length(i) != 0 && length(j) != 0) {
      edge_pairs <- expand.grid.unordered(
        i,
        j,
        loops = loops,
        directed = is_directed(x)
      )

      edge_ids <- get_edge_ids(x, c(rbind(edge_pairs[, 1], edge_pairs[, 2])))
      toadd <- c(rbind(
        edge_pairs[edge_ids == 0, 1],
        edge_pairs[edge_ids == 0, 2]
      ))

      if (is.null(attr)) {
        if (value > 1) {
          cli::cli_abort(
            "{.arg value} greater than one but graph is not weighted and {.arg attr} was not specified."
          )
        }
        x <- add_edges(x, toadd)
      } else {
        x <- add_edges(x, toadd, attr = structure(list(value), names = attr))
        toupdate <- edge_ids[edge_ids != 0]
        x <- set_edge_attr(x, attr, toupdate, value)
      }
    }
  }
  x
}

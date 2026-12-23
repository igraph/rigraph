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
# `as_adjacency_matrix()` returns, for vertex IDs without duplicates:
# one row per edge, with its row and column position in `i` and `j` and its
# ID. Parallel edges give one row each. A loop gives one row, also in
# undirected graphs where igraph lists it twice among the incident edges of
# its vertex; `cell_values()` counts it twice there. The edges are found from
# the smaller of `i` and `j`, so that `graph[, j]` does not visit every edge.
adjacency_cells <- function(x, i, j) {
  from_j <- length(j) < length(i)
  scan <- if (from_j) j else i
  other_side <- if (from_j) i else j

  inc <- with_igraph_opt(
    list(return.vs.es = FALSE),
    incident_edges(x, scan, mode = if (from_j) "in" else "out")
  )
  pos <- rep(seq_along(scan), lengths(inc))
  eid <- as.numeric(unlist(inc, use.names = FALSE))
  keep <- !duplicated((pos - 1) * ecount(x) + eid)
  pos <- pos[keep]
  eid <- eid[keep]

  el <- ends(x, eid, names = FALSE)
  # The scanned vertex may be either end of an undirected edge, and is both
  # ends of a loop
  other <- ifelse(el[, 1] == scan[pos], el[, 2], el[, 1])
  other_pos <- match(other, other_side)
  keep <- !is.na(other_pos)
  pos <- pos[keep]
  other_pos <- other_pos[keep]

  list(
    row = if (from_j) other_pos else pos,
    col = if (from_j) pos else other_pos,
    eid = eid[keep]
  )
}

# The values of `attr` that `[` sums, checked once for all routes
adjacency_attr_values <- function(x, attr, call = rlang::caller_env()) {
  if (is.null(attr)) {
    return(NULL)
  }
  if (!attr %in% edge_attr_names(x)) {
    cli::cli_abort(
      "The graph has no edge attribute {.val {attr}}.",
      call = call
    )
  }
  values <- edge_attr(x, attr)
  if (!is.numeric(values) && !is.logical(values)) {
    cli::cli_abort(
      "Edge attribute {.val {attr}} must be numeric or logical to index the adjacency matrix.",
      call = call
    )
  }
  as.numeric(values)
}

# What each edge adds to its cell: 1 or its value of `attr`, twice for a loop
# of an undirected graph, as in `as_adjacency_matrix()`
cell_values <- function(x, eid, values) {
  res <- if (is.null(values)) rep(1, length(eid)) else values[eid]
  if (!is_directed(x)) {
    loop <- which_loop(x, eid)
    res[loop] <- 2 * res[loop]
  }
  res
}

# The submatrix `i` x `j`, for vertex IDs without duplicates.
# `values` from `adjacency_attr_values()`, or `NULL` to count the edges.
get_adjacency_submatrix <- function(x, i, j, values = NULL) {
  cells <- adjacency_cells(x, i, j)
  adjacency_cells_matrix(
    x,
    i,
    j,
    cells$row,
    cells$col,
    cell_values(x, cells$eid, values)
  )
}

# The submatrix `i` x `j` of edge IDs, zero where there is no edge and one
# of the IDs where there are parallel edges, for vertex IDs without duplicates
get_adjacency_edge_ids <- function(x, i, j) {
  cells <- adjacency_cells(x, i, j)
  first <- !duplicated((cells$row - 1) * length(j) + cells$col)
  adjacency_cells_matrix(
    x,
    i,
    j,
    cells$row[first],
    cells$col[first],
    cells$eid[first]
  )
}

adjacency_cells_matrix <- function(x, i, j, row, col, value) {
  res <- Matrix::sparseMatrix(
    i = row,
    j = col,
    x = value,
    dims = c(length(i), length(j))
  )
  if (is_named(x)) {
    rownames(res) <- vertex_attr(x, "name", i)
    colnames(res) <- vertex_attr(x, "name", j)
  }
  res
}

# The cells `from[k]`, `to[k]`, for vertex IDs
get_adjacency_cells <- function(x, from, to, values = NULL) {
  # Looking the pairs up finds one edge per cell, which is all there is
  # unless the graph has parallel edges. `any_multiple()` is cached.
  eid <- get_edge_ids(x, c(rbind(from, to)), error = FALSE)
  res <- numeric(length(eid))
  hit <- eid != 0
  if (!any_multiple(x)) {
    res[hit] <- cell_values(x, eid[hit], values)
    return(res)
  }

  # Sum the parallel edges, scanning only the cells that have an edge
  from_h <- from[hit]
  to_h <- to[hit]
  from_u <- unique(from_h)
  to_u <- unique(to_h)
  cells <- adjacency_cells(x, from_u, to_u)
  # One key per cell, to sum the parallel edges and to look the pairs up
  key <- (cells$row - 1) * length(to_u) + cells$col
  key_u <- unique(key)
  sums <- as.vector(rowsum(
    cell_values(x, cells$eid, values),
    match(key, key_u)
  ))
  idx <- match(
    (match(from_h, from_u) - 1) * length(to_u) + match(to_h, to_u),
    key_u
  )
  res[hit] <- sums[idx]
  res
}


# All edge IDs of each cell `from[k]`, `to[k]`, for vertex IDs: a list.
# `get_edge_ids()` finds only one of several parallel edges.
get_cell_edge_ids <- function(x, from, to) {
  eid <- get_edge_ids(x, c(rbind(from, to)), error = FALSE)
  res <- as.list(eid)
  res[eid == 0] <- list(numeric())
  hit <- eid != 0
  if (!any_multiple(x) || !any(hit)) {
    return(res)
  }

  # Collect the parallel edges, scanning only the cells that have an edge
  from_h <- from[hit]
  to_h <- to[hit]
  from_u <- unique(from_h)
  to_u <- unique(to_h)
  cells <- adjacency_cells(x, from_u, to_u)
  key <- (cells$row - 1) * length(to_u) + cells$col
  by_key <- split(cells$eid, key)
  res[hit] <- unname(by_key[as.character(
    (match(from_h, from_u) - 1) * length(to_u) + match(to_h, to_u)
  )])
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
#'     that [as_adjacency_matrix()] returns, so a loop of an undirected
#'     graph counts twice, and a loop of a directed graph once.
#'   \item The `from` and `to` arguments can be used to check
#'     the existence of many edges. In this case, both `from` and
#'     `to` must be present and they must have the same length. They
#'     must contain vertex IDs or names. A numeric vector is returned, of
#'     the same length as `from` and `to`, with the same cells as
#'     `graph[v, w]`: the number of edges, or the summed weights.
#'     With `edges = TRUE` it contains edge IDs, zero for no edge.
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
#'     the imaginary adjacency matrix must be set to a positive whole
#'     number (or `TRUE`): \preformatted{  graph[1, 2] <- 1
#' graph[1:3,1] <- 1
#' graph[from=1:3, to=c(2,3,5)] <- TRUE}
#'     Without an edge attribute, the value is the number of edges the
#'     cell gets, as in the adjacency matrix: `graph[1, 2] <- 2` makes
#'     two parallel edges, and `TRUE` or `1` leaves exactly one edge,
#'     removing parallel edges. On the diagonal of an undirected graph,
#'     a number counts each loop twice, as reading does: `graph[1, 1] <- 2`
#'     makes one loop, and an odd number is an error; `TRUE` makes one loop.
#'     So, without an attribute,
#'     `graph[i, j] <- graph[i, j]` leaves the graph unchanged. With an attribute it does not, as zero cells add edges
#'     with value zero.
#'   \item Adding weighted edges to a graph. The `attr` argument
#'     contains the name of the edge attribute to set, so it does not
#'     have to be \sQuote{weight}: \preformatted{  graph[1, 2, attr="weight"]<- 5
#' graph[from=1:3, to=c(2,3,5), attr="weight"] <- c(1,-1,4)}
#'     If an edge is already present in the network, then only its
#'     weights or other attribute are updated. On the diagonal of an
#'     undirected graph, a loop gets half the value, as reading counts
#'     it twice. A cell with parallel
#'     edges is an error, as it is unclear which edge to update; use
#'     `E(graph)[...]$weight <- value` for those.
#'     A vector of values is recycled over the cells in column-major
#'     order, as for a matrix. In an undirected graph, the cells
#'     `[v, w]` and `[w, v]` are the same edges and must get the same
#'     value. If the graph is already
#'     weighted, then the `attr="weight"` setting is implicit, and
#'     one does not need to give it explicitly.
#'   \item Deleting edges. The replacement syntax allow the deletion of
#'     edges, by specifying `FALSE` or `NULL` as the
#'     replacement value: \preformatted{  graph[v, w] <- FALSE}
#'     removes the edges from vertex \eqn{v} to vertex \eqn{w},
#'     all of them if there are parallel edges.
#'     With an edge attribute, `0` is a value of the attribute, not a
#'     deletion: it keeps or adds the edge with value zero.
#'   \item With `graph[i, j] <- value`, the default `loops = FALSE` skips
#'     the diagonal cells when adding edges or setting an attribute, so
#'     that filling a block adds no loops; `loops = TRUE` includes them.
#'     Deleting removes loops in the block either way.
#'     The `from`/`to` form changes the cells it names, loops included.
#'     As this can be used to delete edges between two sets of vertices,
#'     either pairwise: \preformatted{  graph[from=v, to=w] <- FALSE}
#'     or not: \preformatted{  graph[v, w] <- FALSE }
#'     if \eqn{v} and \eqn{w} are vectors of vertex IDs or names.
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
#' @param edges Logical, whether to return edge IDs, zero where there is
#'   no edge.
#' @param drop Logical, whether to drop the dimensions of extent one.
#' @param attr Name of a numeric or logical edge attribute. This attribute
#'   is queried and returned, summed over parallel edges.
#'   Default: `"weight"` for weighted graphs, `NULL` otherwise,
#'   which counts the edges.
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

  if (!missing(from) && edges) {
    return(get_edge_ids(x, data.frame(from, to), error = FALSE))
  }

  values <- if (!edges) adjacency_attr_values(x, attr)

  if (!missing(from)) {
    return(get_adjacency_cells(
      x,
      as_igraph_vs(x, from),
      as_igraph_vs(x, to),
      values = values
    ))
  }

  if (missing(i) && missing(j) && !edges) {
    return(as_adjacency_matrix(
      x,
      sparse = sparse,
      weights = if (is.null(attr)) NA else attr,
      loops = "twice"
    ))
  }

  # Logical, character or negative indices become vertex IDs.
  # Duplicated indices are looked up once and repeated afterwards.
  i <- if (missing(i)) as.numeric(V(x)) else as_igraph_vs(x, i)
  j <- if (missing(j)) as.numeric(V(x)) else as_igraph_vs(x, j)
  i_u <- unique(i)
  j_u <- unique(j)

  res <- if (edges) {
    get_adjacency_edge_ids(x, i_u, j_u)
  } else {
    get_adjacency_submatrix(x, i_u, j_u, values)
  }
  if (length(i_u) != length(i)) {
    res <- res[match(i, i_u), , drop = FALSE]
  }
  if (length(j_u) != length(j)) {
    res <- res[, match(j, j_u), drop = FALSE]
  }

  if (!sparse) {
    res <- as.matrix(res)
  }
  res[,, drop = drop]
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

# `FALSE` deletes, and so does `0` unless it is the value of an attribute
is_deleting_value <- function(value, attr) {
  res <- if (is.logical(value)) {
    !value
  } else if (is.null(attr) && is.numeric(value)) {
    value == 0
  } else {
    rep(FALSE, length(value))
  }
  res & !is.na(res)
}

# Whether `a` and `b` are equal element by element, `NA` only equal to `NA`
same_values <- function(a, b) {
  res <- a == b
  na <- is.na(a) | is.na(b)
  res[na] <- is.na(a[na]) & is.na(b[na])
  res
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
  if (inherits(value, "Matrix")) {
    # What `graph[i, j]` returns
    value <- as.matrix(value)
  }
  if (
    is.null(attr) &&
      (!is.null(value) && !is.numeric(value) && !is.logical(value))
  ) {
    cli::cli_abort("New value should be NULL, numeric or logical")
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

  # The cells to change, in column-major order for `i` x `j`
  by_pairs <- !missing(from)
  if (by_pairs) {
    from <- as_igraph_vs(x, from)
    to <- as_igraph_vs(x, to)
  } else {
    i <- if (missing(i)) as.numeric(V(x)) else as_igraph_vs(x, i)
    j <- if (missing(j)) as.numeric(V(x)) else as_igraph_vs(x, j)
    if (
      is.null(value) ||
        (length(value) == 1 && is_deleting_value(value, attr))
    ) {
      # Every cell goes: take the edges incident to `i`,
      # without listing the cells of the block
      todel <- adjacency_cells(x, unique(i), unique(j))$eid
      return(delete_edges(x, unique(todel)))
    }
    cells <- vctrs::vec_expand_grid(j = j, i = i)
    from <- cells$i
    to <- cells$j
  }
  n_cells <- length(from)
  if (n_cells == 0) {
    return(x)
  }

  delete <- is.null(value)
  if (!delete) {
    if (length(value) != 1 && length(value) != n_cells) {
      cli::cli_abort(
        "{.arg value} must have length 1 or one element per cell ({n_cells}), not {length(value)}."
      )
    }
    value <- rep_len(value, n_cells)
    delete <- is_deleting_value(value, attr)
  } else {
    delete <- rep(TRUE, n_cells)
  }

  if (!by_pairs && !loops) {
    # `loops = FALSE` skips the diagonal when adding or updating
    keep <- delete | from != to
    from <- from[keep]
    to <- to[keep]
    value <- value[keep]
    delete <- delete[keep]
  }

  # A cell may be given more than once, and in an undirected graph the cells
  # `v, w` and `w, v` are the same edges: change each cell once
  if (!is_directed(x)) {
    lo <- pmin(from, to)
    to <- pmax(from, to)
    from <- lo
  }
  cell_id <- vctrs::vec_group_id(data.frame(from, to))
  first <- !duplicated(cell_id)
  if (!all(first)) {
    if (!is.null(value)) {
      same <- same_values(value, value[first][cell_id]) &
        delete == delete[first][cell_id]
      if (!all(same)) {
        cli::cli_abort(c(
          "Cannot assign different values to the same cell.",
          i = if (!is_directed(x)) {
            "In an undirected graph, {.code [v, w]} and {.code [w, v]} are the same cell."
          }
        ))
      }
    }
    from <- from[first]
    to <- to[first]
    value <- value[first]
    delete <- delete[first]
  }

  eids <- get_cell_edge_ids(x, from, to)
  n_edges <- lengths(eids)
  todel <- unlist(eids[delete])
  set <- !delete
  # A cell of the diagonal of an undirected graph counts each loop twice,
  # as `as_adjacency_matrix()` does
  twice <- set & !is_directed(x) & from == to & is.numeric(value)

  if (is.null(attr)) {
    # The value is the number of edges the cell gets
    count <- as.numeric(value)
    if (any(set & (!is.finite(count) | count < 0 | count != round(count)))) {
      cli::cli_abort(c(
        "{.arg value} must be a number of edges: a whole number, zero or more.",
        i = "To set an edge attribute, give its name in {.arg attr}."
      ))
    }
    if (any(twice & count %% 2 != 0)) {
      cli::cli_abort(c(
        "{.arg value} must be even on the diagonal of an undirected graph.",
        i = "A loop counts twice there: {.code 2} makes one loop. {.code TRUE} makes one loop, too."
      ))
    }
    count[twice] <- count[twice] / 2
    count[!set] <- 0
    surplus <- set & n_edges > count
    todel <- c(
      todel,
      unlist(Map(
        function(e, k) e[-seq_len(k)],
        eids[surplus],
        count[surplus]
      ))
    )
    missing_edges <- pmax(count - n_edges, 0)
    toadd <- rep(seq_along(from), missing_edges)
    x <- add_edges(x, c(rbind(from[toadd], to[toadd])))
  } else {
    multi <- set & n_edges > 1
    if (any(multi)) {
      cli::cli_abort(c(
        "Cannot set edge attribute {.val {attr}} of a cell with parallel edges.",
        i = "Set the attribute of the edges with {.code E(graph)[...]${attr} <- value} instead."
      ))
    }
    if (any(twice)) {
      value[twice] <- value[twice] / 2
    }
    toset <- set & n_edges == 1
    if (any(toset)) {
      x <- set_edge_attr(x, attr, unlist(eids[toset]), value[toset])
    }
    toadd <- set & n_edges == 0
    if (any(toadd)) {
      x <- add_edges(
        x,
        c(rbind(from[toadd], to[toadd])),
        attr = structure(list(value[toadd]), names = attr)
      )
    }
  }

  # Last, so that the edge IDs looked up above stay valid
  if (length(todel) > 0) {
    x <- delete_edges(x, todel)
  }
  x
}

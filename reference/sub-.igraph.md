# Query and manipulate a graph as it were an adjacency matrix

Query and manipulate a graph as it were an adjacency matrix

## Usage

``` r
# S3 method for class 'igraph'
`[`(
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
)
```

## Arguments

- x:

  The graph.

- i:

  Index. Vertex IDs or names or logical vectors. See details below.

- j:

  Index. Vertex IDs or names or logical vectors. See details below.

- ...:

  Currently ignored.

- from:

  A numeric or character vector giving vertex IDs or names. Together
  with the `to` argument, it can be used to query/set a sequence of
  edges. See details below. This argument cannot be present together
  with any of the `i` and `j` arguments and if it is present, then the
  `to` argument must be present as well.

- to:

  A numeric or character vector giving vertex IDs or names. Together
  with the `from` argument, it can be used to query/set a sequence of
  edges. See details below. This argument cannot be present together
  with any of the `i` and `j` arguments and if it is present, then the
  `from` argument must be present as well.

- sparse:

  Logical, whether to return sparse matrices.

- edges:

  Logical, whether to return edge IDs, zero where there is no edge.

- drop:

  Logical, whether to drop the dimensions of extent one.

- attr:

  Name of a numeric or logical edge attribute. This attribute is queried
  and returned, summed over parallel edges. Default: `"weight"` for
  weighted graphs, `NULL` otherwise, which counts the edges.

## Value

A scalar or matrix. See details below.

## Details

The single bracket indexes the (possibly weighted) adjacency matrix of
the graph. Here is what you can do with it:

1.  Check whether there is an edge between two vertices (\\v\\ and
    \\w\\) in the graph:

          graph[v, w]

    A numeric scalar is returned: the number of edges from \\v\\ to
    \\w\\, so zero if there is none and more than one if there are
    parallel edges.

2.  Extract the (sparse) adjacency matrix of the graph, or part of it:

          graph[]
        graph[1:3,5:6]
        graph[c(1,3,5),]

    The first variants returns the full adjacency matrix, the other two
    return part of it. Every form returns cells of the matrix that
    [`as_adjacency_matrix()`](https://r.igraph.org/reference/as_adjacency_matrix.md)
    returns, so a loop of an undirected graph counts twice, and a loop
    of a directed graph once.

3.  The `from` and `to` arguments can be used to check the existence of
    many edges. In this case, both `from` and `to` must be present and
    they must have the same length. They must contain vertex IDs or
    names. A numeric vector is returned, of the same length as `from`
    and `to`, with the same cells as `graph[v, w]`: the number of edges,
    or the summed weights. With `edges = TRUE` it contains edge IDs,
    zero for no edge. Example:

          graph[from=1:3, to=c(2,3,5)]

    .

4.  For weighted graphs, the `[` operator returns the edge weights,
    summed over parallel edges. For non-existent edges zero weights are
    returned. Other edge attributes can be queried as well, by giving
    the `attr` argument.

5.  Querying edge IDs instead of the existance of edges or edge
    attributes. E.g.

          graph[1, 2, edges=TRUE]

    returns the ID of the edge between vertices 1 and 2, or zero if
    there is no such edge. With vectors of vertices it returns a matrix
    of edge IDs. If there are parallel edges, one of their IDs is
    returned; `graph[[v, w, edges = TRUE]]` returns all of them.

6.  Adding one or more edges to a graph. For this the element(s) of the
    imaginary adjacency matrix must be set to a positive whole number
    (or `TRUE`):

          graph[1, 2] <- 1
        graph[1:3,1] <- 1
        graph[from=1:3, to=c(2,3,5)] <- TRUE

    Without an edge attribute, the value is the number of edges the cell
    gets, as in the adjacency matrix: `graph[1, 2] <- 2` makes two
    parallel edges, and `TRUE` or `1` leaves exactly one edge, removing
    parallel edges. On the diagonal of an undirected graph, a number
    counts each loop twice, as reading does: `graph[1, 1] <- 2` makes
    one loop, and an odd number is an error; `TRUE` makes one loop. So,
    without an attribute, `graph[i, j] <- graph[i, j]` leaves the graph
    unchanged. With an attribute it does not, as zero cells add edges
    with value zero.

7.  Adding weighted edges to a graph. The `attr` argument contains the
    name of the edge attribute to set, so it does not have to be
    ‘weight’:

          graph[1, 2, attr="weight"]<- 5
        graph[from=1:3, to=c(2,3,5), attr="weight"] <- c(1,-1,4)

    If an edge is already present in the network, then only its weights
    or other attribute are updated. On the diagonal of an undirected
    graph, a loop gets half the value, as reading counts it twice. A
    cell with parallel edges is an error, as it is unclear which edge to
    update; use `E(graph)[...]$weight <- value` for those. A vector of
    values is recycled over the cells in column-major order, as for a
    matrix. In an undirected graph, the cells `[v, w]` and `[w, v]` are
    the same edges and must get the same value. If the graph is already
    weighted, then the `attr="weight"` setting is implicit, and one does
    not need to give it explicitly.

8.  Deleting edges. The replacement syntax allow the deletion of edges,
    by specifying `FALSE` or `NULL` as the replacement value:

          graph[v, w] <- FALSE

    removes the edges from vertex \\v\\ to vertex \\w\\, all of them if
    there are parallel edges. With an edge attribute, `0` is a value of
    the attribute, not a deletion: it keeps or adds the edge with value
    zero.

9.  With `graph[i, j] <- value`, the default `loops = FALSE` skips the
    diagonal cells when adding edges or setting an attribute, so that
    filling a block adds no loops; `loops = TRUE` includes them.
    Deleting removes loops in the block either way. The `from`/`to` form
    changes the cells it names, loops included. As this can be used to
    delete edges between two sets of vertices, either pairwise:

          graph[from=v, to=w] <- FALSE

    or not:

          graph[v, w] <- FALSE 

    if \\v\\ and \\w\\ are vectors of vertex IDs or names.

‘`[`’ allows logical indices and negative indices as well, with the
usual R semantics. E.g.

      graph[degree(graph)==0, 1] <- 1

adds an edge from every isolate vertex to vertex one, and

      G <- make_empty_graph(10)
    G[-1,1] <- TRUE

creates a star graph.

Of course, the indexing operators support vertex names, so instead of a
numeric vertex ID a vertex can also be given to ‘`[`’ and ‘`[[`’.

## See also

Other structural queries:
[`[[.igraph()`](https://r.igraph.org/reference/sub-sub-.igraph.md),
[`adjacent_vertices()`](https://r.igraph.org/reference/adjacent_vertices.md),
[`are_adjacent()`](https://r.igraph.org/reference/are_adjacent.md),
[`ends()`](https://r.igraph.org/reference/ends.md),
[`get_edge_ids()`](https://r.igraph.org/reference/get_edge_ids.md),
[`gorder()`](https://r.igraph.org/reference/gorder.md),
[`gsize()`](https://r.igraph.org/reference/gsize.md),
[`head_of()`](https://r.igraph.org/reference/head_of.md),
[`incident()`](https://r.igraph.org/reference/incident.md),
[`incident_edges()`](https://r.igraph.org/reference/incident_edges.md),
[`is_directed()`](https://r.igraph.org/reference/is_directed.md),
[`neighbors()`](https://r.igraph.org/reference/neighbors.md),
[`tail_of()`](https://r.igraph.org/reference/tail_of.md)

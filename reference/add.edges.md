# Add edges to a graph

**\[deprecated\]**

`add.edges()` was renamed to
[`add_edges()`](https://r.igraph.org/reference/add_edges.md) to create a
more consistent API.

## Usage

``` r
add.edges(graph, edges, ..., attr = list())
```

## Arguments

- graph:

  The input graph

- edges:

  The edges to add. Either a two-column matrix or data frame, each row
  giving the two endpoints of an edge, or a vertex sequence with an even
  number of vertices, interpreted pairwise (the first and second
  vertices form the first edge, the third and fourth the second edge,
  etc.).

- ...:

  Additional arguments, they must be named, and they will be added as
  edge attributes, for the newly added edges. See also details below.

- attr:

  A named list, its elements will be added as edge attributes, for the
  newly added edges. See also details below.

## Related documentation in the C library

[`add_edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_add_edges),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed)

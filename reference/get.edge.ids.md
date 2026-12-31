# Find the edge IDs based on the incident vertices of the edges

**\[deprecated\]**

`get.edge.ids()` was renamed to
[`get_edge_ids()`](https://r.igraph.org/reference/get_edge_ids.md) to
create a more consistent API.

## Usage

``` r
get.edge.ids(graph, vp, directed = TRUE, error = FALSE, multi = deprecated())
```

## Arguments

- graph:

  The input graph.

- vp:

  The incident vertices, given as a two-column data frame, two-column
  matrix, or vector of vertex IDs or symbolic vertex names. For a
  vector, the values are interpreted pairwise, i.e. the first and second
  are used for the first edge, the third and fourth for the second, etc.

- directed:

  Logical, whether to consider edge directions in directed graphs. This
  argument is ignored for undirected graphs.

- error:

  Logical, whether to report an error if an edge is not found in the
  graph. If `FALSE`, then no error is reported, and zero is returned for
  the non-existant edge(s).

- multi:

  **\[deprecated\]**

## Related documentation in the C library

[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist)

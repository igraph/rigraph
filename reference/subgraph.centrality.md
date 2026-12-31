# Find subgraph centrality scores of network positions

**\[deprecated\]**

`subgraph.centrality()` was renamed to
[`subgraph_centrality()`](https://r.igraph.org/reference/subgraph_centrality.md)
to create a more consistent API.

## Usage

``` r
subgraph.centrality(graph, diag = FALSE)
```

## Arguments

- graph:

  The input graph. It will be treated as undirected.

- diag:

  Logical, whether to include the diagonal of the adjacency matrix in
  the analysis. Giving `FALSE` here effectively eliminates the loops
  edges from the graph before the calculation. With `TRUE`, a loop
  counts twice on the diagonal, as in
  [`as_adjacency_matrix()`](https://r.igraph.org/reference/as_adjacency_matrix.md).

## Related documentation in the C library

[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_adjacency()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_adjacency),
[`get_adjacency_sparse()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_adjacency_sparse),
[`has_loop()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_loop),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)

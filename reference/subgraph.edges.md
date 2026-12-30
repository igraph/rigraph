# Subgraph of a graph

**\[deprecated\]**

`subgraph.edges()` was renamed to
[`subgraph_from_edges()`](https://r.igraph.org/reference/subgraph.md) to
create a more consistent API.

## Usage

``` r
subgraph.edges(graph, eids, delete.vertices = TRUE)
```

## Arguments

- graph:

  The original graph.

- eids:

  **\[deprecated\]** Use `edges` instead.

## Related documentation in the C library

[`subgraph_from_edges()`](https://igraph.org/c/html/1.0.1/igraph-Operators.html#igraph_subgraph_from_edges),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed)

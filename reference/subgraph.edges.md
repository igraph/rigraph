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
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)

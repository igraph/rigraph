# Minimum spanning tree

**\[deprecated\]**

`minimum.spanning.tree()` was renamed to
[`mst()`](https://r.igraph.org/reference/mst.md) to create a more
consistent API.

## Usage

``` r
minimum.spanning.tree(graph, weights = NULL, algorithm = NULL, ...)
```

## Arguments

- graph:

  The graph object to analyze.

- weights:

  Numeric vector giving the weights of the edges in the graph. The order
  is determined by the edge IDs. This is ignored if the `unweighted`
  algorithm is chosen. Edge weights are interpreted as distances. If
  this is `NULL` and the graph has a `weight` edge attribute, then the
  attribute is used. Set this to `NA` to ignore the `weight` edge
  attribute.

- algorithm:

  The algorithm to use for calculation. `unweighted` can be used for
  unweighted graphs, and `prim` runs Prim's algorithm for weighted
  graphs. If this is `NULL` then igraph will select the algorithm
  automatically: if the graph has an edge attribute called `weight` or
  the `weights` argument is not `NULL` then Prim's algorithm is chosen,
  otherwise the unweighted algorithm is used.

- ...:

  Additional arguments, unused.

## Related documentation in the C library

[`minimum_spanning_tree()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_minimum_spanning_tree),
[`subgraph_from_edges()`](https://igraph.org/c/html/1.0.1/igraph-Operators.html#igraph_subgraph_from_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist)

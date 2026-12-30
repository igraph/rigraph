# Vertex and edge betweenness centrality

**\[deprecated\]**

`edge.betweenness()` was renamed to
[`edge_betweenness()`](https://r.igraph.org/reference/betweenness.md) to
create a more consistent API.

## Usage

``` r
edge.betweenness(
  graph,
  e = E(graph),
  directed = TRUE,
  weights = NULL,
  cutoff = -1
)
```

## Arguments

- graph:

  The graph to analyze.

- e:

  **\[deprecated\]** Use `edges` instead.

- directed:

  Logical, whether directed paths should be considered while determining
  the shortest paths.

- weights:

  Optional positive weight vector for calculating weighted betweenness.
  If the graph has a `weight` edge attribute, then this is used by
  default. Weights are used to calculate weighted shortest paths, so
  they are interpreted as distances. Set this to `NA` to ignore the
  `weight` edge attribute. See
  [`is_weighted()`](https://r.igraph.org/reference/is_weighted.md) for
  how igraph functions use `weights`.

- cutoff:

  The maximum shortest path length to consider when calculating
  betweenness. If negative, then there is no such limit.

## Related documentation in the C library

[`edge_betweenness_cutoff()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_edge_betweenness_cutoff),
[`edge_betweenness_subset()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_edge_betweenness_subset),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed)

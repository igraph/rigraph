# Infomap community finding

**\[deprecated\]**

`infomap.community()` was renamed to
[`cluster_infomap()`](https://r.igraph.org/reference/cluster_infomap.md)
to create a more consistent API.

## Usage

``` r
infomap.community(
  graph,
  e.weights = NULL,
  v.weights = NULL,
  nb.trials = 10,
  modularity = TRUE
)
```

## Arguments

- graph:

  The input graph. Edge directions will be taken into account.

- e.weights:

  **\[deprecated\]** Use `weights` in
  [`cluster_infomap()`](https://r.igraph.org/reference/cluster_infomap.md)
  instead.

- v.weights:

  **\[deprecated\]** Use `vertex_weights` in
  [`cluster_infomap()`](https://r.igraph.org/reference/cluster_infomap.md)
  instead.

- modularity:

  Logical, whether to calculate the modularity score of the detected
  community structure.

## Related documentation in the C library

[`community_infomap()`](https://igraph.org/c/html/1.0.1/igraph-Community.html#igraph_community_infomap),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed)

# Finding community structure by multi-level optimization of modularity

**\[deprecated\]**

`multilevel.community()` was renamed to
[`cluster_louvain()`](https://r.igraph.org/reference/cluster_louvain.md)
to create a more consistent API.

## Usage

``` r
multilevel.community(graph, weights = NULL, resolution = 1)
```

## Arguments

- graph:

  The input graph. It must be undirected.

- weights:

  The weights of the edges. It must be a positive numeric vector, `NULL`
  or `NA`. If it is `NULL` and the input graph has a ‘weight’ edge
  attribute, then that attribute will be used. If `NULL` and no such
  attribute is present, then the edges will have equal weights. Set this
  to `NA` if the graph was a ‘weight’ edge attribute, but you don't want
  to use it for community detection. A larger edge weight means a
  stronger connection for this function. See
  [`is_weighted()`](https://r.igraph.org/reference/is_weighted.md) for
  how igraph functions use `weights`.

- resolution:

  Optional resolution parameter that allows the user to adjust the
  resolution parameter of the modularity function that the algorithm
  uses internally. Lower values typically yield fewer, larger clusters.
  The original definition of modularity is recovered when the resolution
  parameter is set to 1.

## Related documentation in the C library

[`community_multilevel()`](https://igraph.org/c/html/1.0.1/igraph-Community.html#igraph_community_multilevel),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)

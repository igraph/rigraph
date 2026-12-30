# Graph density

**\[deprecated\]**

`graph.density()` was renamed to
[`edge_density()`](https://r.igraph.org/reference/edge_density.md) to
create a more consistent API.

## Usage

``` r
graph.density(graph, loops = FALSE)
```

## Arguments

- graph:

  The input graph. It may be directed or undirected, and may have
  multi-edges.

- loops:

  Logical, whether to assume that self-loops are possible in the graph.
  This affects only how the number of vertex pairs that could be
  connected is calculated. Existing self-loops are always counted as
  edges. Therefore, with `FALSE`, the default, the result is only
  correct if the graph has no self-loops. This function does not check
  whether self-loops are present, use
  [`any_loop()`](https://r.igraph.org/reference/which_multiple.md) to do
  so.

## Related documentation in the C library

[`density()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_density),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed)

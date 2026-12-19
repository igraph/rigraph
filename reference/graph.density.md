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

  The input graph.

- loops:

  Logical, whether loop edges may exist in the graph. This affects the
  calculation of the largest possible number of edges in the graph. If
  this parameter is set to FALSE yet the graph contains self-loops, the
  result will not be meaningful.

## Related documentation in the C library

[`density()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_density),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges)

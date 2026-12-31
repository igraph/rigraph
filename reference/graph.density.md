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
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)

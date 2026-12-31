# The Davidson-Harel layout algorithm

**\[deprecated\]**

`layout.davidson.harel()` was renamed to
[`layout_with_dh()`](https://r.igraph.org/reference/layout_with_dh.md)
to create a more consistent API.

## Usage

``` r
layout.davidson.harel(
  graph,
  coords = NULL,
  maxiter = 10,
  fineiter = max(10, log2(vcount(graph))),
  cool.fact = 0.75,
  weight.node.dist = 1,
  weight.border = 0,
  weight.edge.lengths = edge_density(graph)/10,
  weight.edge.crossings = 1 - sqrt(edge_density(graph)),
  weight.node.edge.dist = 0.2 * (1 - edge_density(graph))
)
```

## Arguments

- graph:

  The graph to lay out. Edge directions are ignored.

- coords:

  Optional starting positions for the vertices. If this argument is not
  `NULL` then it should be an appropriate matrix of starting
  coordinates.

## Related documentation in the C library

[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`layout_davidson_harel()`](https://igraph.org/c/html/1.0.1/igraph-Layout.html#igraph_layout_davidson_harel),
[`density()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_density),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)

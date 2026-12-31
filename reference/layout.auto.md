# Choose an appropriate graph layout algorithm automatically

**\[deprecated\]**

`layout.auto()` was renamed to
[`layout_nicely()`](https://r.igraph.org/reference/layout_nicely.md) to
create a more consistent API.

## Usage

``` r
layout.auto(graph, dim = 2, ...)
```

## Arguments

- graph:

  The input graph

- dim:

  Dimensions, should be 2 or 3.

- ...:

  Extra arguments are passed to the real layout function that
  [`layout_nicely()`](https://r.igraph.org/reference/layout_nicely.md)
  ends up calling.

## Related documentation in the C library

[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`layout_align()`](https://igraph.org/c/html/1.0.1/igraph-Layout.html#igraph_layout_align),
[`is_forest()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_is_forest),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)

# Union of graphs

**\[deprecated\]**

`graph.union()` was renamed to
[`union.igraph()`](https://r.igraph.org/reference/union.igraph.md) to
create a more consistent API.

## Usage

``` r
graph.union(..., byname = "auto")
```

## Arguments

- ...:

  Graph objects or lists of graph objects.

- byname:

  A Logical, or the character scalar `auto`. Whether to perform the
  operation based on symbolic vertex names. If it is `auto`, that means
  `TRUE` if all graphs are named and `FALSE` otherwise. A warning is
  generated if `auto` and some (but not all) graphs are named.

## Related documentation in the C library

[`delete_vertices()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_delete_vertices),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`permute_vertices()`](https://igraph.org/c/html/1.0.1/igraph-Isomorphism.html#igraph_permute_vertices),
[`add_vertices()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_add_vertices),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed)

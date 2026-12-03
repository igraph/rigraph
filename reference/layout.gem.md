# The GEM layout algorithm

**\[deprecated\]**

`layout.gem()` was renamed to
[`layout_with_gem()`](https://r.igraph.org/reference/layout_with_gem.md)
to create a more consistent API.

## Usage

``` r
layout.gem(
  graph,
  coords = NULL,
  maxiter = 40 * vcount(graph)^2,
  temp.max = max(vcount(graph), 1),
  temp.min = 1/10,
  temp.init = sqrt(max(vcount(graph), 1))
)
```

## Arguments

- graph:

  The input graph. Edge directions are ignored.

- coords:

  Starting coordinates in a two or three column matrix, depending on the
  `dim` argument. Default: `NULL`.

## Related documentation in the C library

[`vcount()`](https://igraph.org/c/html/0.10.17/igraph-Basic.html#igraph_vcount),
[`layout_gem()`](https://igraph.org/c/html/0.10.17/igraph-Layout.html#igraph_layout_gem)

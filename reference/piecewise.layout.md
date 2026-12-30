# Merging graph layouts

**\[deprecated\]**

`piecewise.layout()` was renamed to
[`layout_components()`](https://r.igraph.org/reference/merge_coords.md)
to create a more consistent API.

## Usage

``` r
piecewise.layout(graph, layout = layout_with_kk, ...)
```

## Arguments

- graph:

  The input graph.

- layout:

  A function object, the layout function to use. The default `NULL` uses
  `layout_with_kk`.

- ...:

  For
  [`layout_components()`](https://r.igraph.org/reference/merge_coords.md),
  additional arguments to pass to the `layout` layout function. For
  [`merge_coords()`](https://r.igraph.org/reference/merge_coords.md),
  these dots must be empty.

## Related documentation in the C library

[`decompose()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_decompose),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`layout_merge_dla()`](https://igraph.org/c/html/1.0.1/igraph-Layout.html#igraph_layout_merge_dla)

# Find triangles in graphs

**\[deprecated\]**

`adjacent.triangles()` was renamed to
[`count_triangles()`](https://r.igraph.org/reference/count_triangles.md)
to create a more consistent API.

## Usage

``` r
adjacent.triangles(graph, vids = V(graph))
```

## Arguments

- graph:

  The input graph. It might be directed, but edge directions are
  ignored.

- vids:

  **\[deprecated\]** Use `vertices` instead.

## Related documentation in the C library

[`count_adjacent_triangles()`](https://igraph.org/c/html/0.10.17/igraph-Motifs.html#igraph_count_adjacent_triangles),
[`vcount()`](https://igraph.org/c/html/0.10.17/igraph-Basic.html#igraph_vcount)

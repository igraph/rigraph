# Centralization of a graph

**\[deprecated\]**

`centralize.scores()` was renamed to
[`centralize()`](https://r.igraph.org/reference/centralize.md) to create
a more consistent API.

## Usage

``` r
centralize.scores(scores, theoretical.max = 0, normalized = TRUE)
```

## Arguments

- scores:

  The vertex level centrality scores.

- normalized:

  Logical. Whether to normalize the graph level centrality score by
  dividing by the supplied theoretical maximum.

## Related documentation in the C library

[`centralization()`](https://igraph.org/c/html/0.10.17/igraph-Structural.html#igraph_centralization)

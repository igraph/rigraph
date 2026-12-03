# Decompose a graph into components

**\[deprecated\]**

`decompose.graph()` was renamed to
[`decompose()`](https://r.igraph.org/reference/decompose.md) to create a
more consistent API.

## Usage

``` r
decompose.graph(
  graph,
  mode = c("weak", "strong"),
  max.comps = NA,
  min.vertices = 0
)
```

## Arguments

- graph:

  The original graph.

- mode:

  Character constant giving the type of the components, wither `weak`
  for weakly connected components or `strong` for strongly connected
  components.

## Related documentation in the C library

[`decompose()`](https://igraph.org/c/html/0.10.17/igraph-Structural.html#igraph_decompose)

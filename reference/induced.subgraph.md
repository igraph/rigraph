# Subgraph of a graph

**\[deprecated\]**

`induced.subgraph()` was renamed to
[`induced_subgraph()`](https://r.igraph.org/reference/subgraph.md) to
create a more consistent API.

## Usage

``` r
induced.subgraph(
  graph,
  vids,
  impl = c("auto", "copy_and_delete", "create_from_scratch")
)
```

## Arguments

- graph:

  The original graph.

- vids:

  **\[deprecated\]** Use `vertices` instead.

## Related documentation in the C library

[`induced_subgraph()`](https://igraph.org/c/html/0.10.17/igraph-Operators.html#igraph_induced_subgraph),
[`vcount()`](https://igraph.org/c/html/0.10.17/igraph-Basic.html#igraph_vcount)

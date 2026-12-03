# Trait-based random generation

**\[deprecated\]**

`preference.game()` was renamed to
[`sample_pref()`](https://r.igraph.org/reference/sample_pref.md) to
create a more consistent API.

## Usage

``` r
preference.game(
  nodes,
  types,
  type.dist = rep(1, types),
  fixed.sizes = FALSE,
  pref.matrix = matrix(1, types, types),
  directed = FALSE,
  loops = FALSE
)
```

## Arguments

- nodes:

  **\[deprecated\]** Use `n` instead.

- types:

  The number of different vertex types.

- directed:

  Logical, whether to create a directed graph.

- loops:

  Logical, whether self-loops are allowed in the graph.

## Related documentation in the C library

[`preference_game()`](https://igraph.org/c/html/0.10.17/igraph-Generators.html#igraph_preference_game),
[`vcount()`](https://igraph.org/c/html/0.10.17/igraph-Basic.html#igraph_vcount)

# Forest Fire Network Model

**\[deprecated\]**

`forest.fire.game()` was renamed to
[`sample_forestfire()`](https://r.igraph.org/reference/sample_forestfire.md)
to create a more consistent API.

## Usage

``` r
forest.fire.game(nodes, fw.prob, bw.factor = 1, ambs = 1, directed = TRUE)
```

## Arguments

- nodes:

  **\[deprecated\]** Use `n` instead.

- fw.prob:

  **\[deprecated\]** Use `fw_prob` instead.

- ambs:

  The number of ambassador vertices.

- directed:

  Logical, whether to create a directed graph.

## Related documentation in the C library

[`forest_fire_game()`](https://igraph.org/c/html/0.10.17/igraph-Generators.html#igraph_forest_fire_game)

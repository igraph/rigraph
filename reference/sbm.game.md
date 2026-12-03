# Sample stochastic block model

**\[deprecated\]**

`sbm.game()` was renamed to
[`sample_sbm()`](https://r.igraph.org/reference/sample_sbm.md) to create
a more consistent API.

## Usage

``` r
sbm.game(n, pref.matrix, block.sizes, directed = FALSE, loops = FALSE)
```

## Arguments

- n:

  Number of vertices in the graph.

- pref.matrix:

  **\[deprecated\]** Use `pref_matrix` instead.

- block.sizes:

  **\[deprecated\]** Use `block_sizes` instead.

- directed:

  Logical, whether to create a directed graph.

- loops:

  Logical, whether self-loops are allowed in the graph.

## Related documentation in the C library

[`sbm_game()`](https://igraph.org/c/html/0.10.17/igraph-Generators.html#igraph_sbm_game)

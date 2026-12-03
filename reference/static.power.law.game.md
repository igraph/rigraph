# Scale-free random graphs, from vertex fitness scores

**\[deprecated\]**

`static.power.law.game()` was renamed to
[`sample_fitness_pl()`](https://r.igraph.org/reference/sample_fitness_pl.md)
to create a more consistent API.

## Usage

``` r
static.power.law.game(
  no.of.nodes,
  no.of.edges,
  exponent.out,
  exponent.in = -1,
  loops = FALSE,
  multiple = FALSE,
  finite.size.correction = TRUE
)
```

## Arguments

- no.of.nodes:

  **\[deprecated\]** Use `n` instead.

- no.of.edges:

  **\[deprecated\]** Use `n_edges` instead.

- exponent.out:

  **\[deprecated\]** Use `exponent_out` instead.

- exponent.in:

  **\[deprecated\]** Use `exponent_in` instead.

- loops:

  Logical, whether to allow loop edges in the graph.

- multiple:

  Logical, whether to allow multiple edges in the graph.

## Related documentation in the C library

[`static_power_law_game()`](https://igraph.org/c/html/0.10.17/igraph-Generators.html#igraph_static_power_law_game)

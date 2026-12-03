# Generate an evolving random graph with preferential attachment and aging

**\[deprecated\]**

`aging.barabasi.game()` was renamed to
[`sample_pa_age()`](https://r.igraph.org/reference/sample_pa_age.md) to
create a more consistent API.

## Usage

``` r
aging.barabasi.game(
  n,
  pa.exp,
  aging.exp,
  m = NULL,
  aging.bin = 300,
  out.dist = NULL,
  out.seq = NULL,
  out.pref = FALSE,
  directed = TRUE,
  zero.deg.appeal = 1,
  zero.age.appeal = 0,
  deg.coef = 1,
  age.coef = 1,
  time.window = NULL
)
```

## Arguments

- n:

  The number of vertices in the graph.

- pa.exp:

  **\[deprecated\]** Use `pa_exp` instead.

- aging.exp:

  **\[deprecated\]** Use `aging_exp` instead.

- m:

  The number of edges each new vertex creates (except the very first
  vertex). This argument is used only if both the `out_dist` and
  `out_seq` arguments are NULL.

- directed:

  Logical, whether to generate a directed graph. See details below.

## Related documentation in the C library

[`barabasi_aging_game()`](https://igraph.org/c/html/0.10.17/igraph-Generators.html#igraph_barabasi_aging_game),
[`recent_degree_aging_game()`](https://igraph.org/c/html/0.10.17/igraph-Generators.html#igraph_recent_degree_aging_game)

# A graph with subgraphs that are each a random graph.

Create a number of Erdős-Rényi random graphs with identical parameters,
and connect them with the specified number of edges.

## Usage

``` r
sample_islands(
  n_islands,
  islands_size,
  islands_pin,
  n_inter,
  islands.n = deprecated(),
  islands.size = deprecated(),
  islands.pin = deprecated(),
  n.inter = deprecated()
)
```

## Arguments

- n_islands:

  The number of islands in the graph.

- islands_size:

  The size of islands in the graph.

- islands_pin:

  The probability to create each possible edge into each island.

- n_inter:

  The number of edges to create between two islands.

- islands.n:

  **\[deprecated\]** Use `n_islands` instead.

- islands.size:

  **\[deprecated\]** Use `islands_size` instead.

- islands.pin:

  **\[deprecated\]** Use `islands_pin` instead.

- n.inter:

  **\[deprecated\]** Use `n_inter` instead.

## Value

An igraph graph.

## Examples


    g <- sample_islands(3, 10, 5/10, 1)
    oc <- cluster_optimal(g)
    oc

## Related documentation in the C library

[`simple_interconnected_islands_game()`](https://igraph.org/c/html/0.10.17/igraph-Generators.html#igraph_simple_interconnected_islands_game)

## See also

[`sample_gnp()`](https://r.igraph.org/reference/sample_gnp.md)

Random graph models (games):
[`bipartite_gnm()`](https://r.igraph.org/reference/sample_bipartite_gnm.md),
[`erdos.renyi.game()`](https://r.igraph.org/reference/erdos.renyi.game.md),
[`sample_()`](https://r.igraph.org/reference/sample_.md),
[`sample_bipartite()`](https://r.igraph.org/reference/sample_bipartite.md),
[`sample_chung_lu()`](https://r.igraph.org/reference/sample_chung_lu.md),
[`sample_correlated_gnp()`](https://r.igraph.org/reference/sample_correlated_gnp.md),
[`sample_correlated_gnp_pair()`](https://r.igraph.org/reference/sample_correlated_gnp_pair.md),
[`sample_degseq()`](https://r.igraph.org/reference/sample_degseq.md),
[`sample_dot_product()`](https://r.igraph.org/reference/sample_dot_product.md),
[`sample_fitness()`](https://r.igraph.org/reference/sample_fitness.md),
[`sample_fitness_pl()`](https://r.igraph.org/reference/sample_fitness_pl.md),
[`sample_forestfire()`](https://r.igraph.org/reference/sample_forestfire.md),
[`sample_gnm()`](https://r.igraph.org/reference/sample_gnm.md),
[`sample_gnp()`](https://r.igraph.org/reference/sample_gnp.md),
[`sample_grg()`](https://r.igraph.org/reference/sample_grg.md),
[`sample_growing()`](https://r.igraph.org/reference/sample_growing.md),
[`sample_hierarchical_sbm()`](https://r.igraph.org/reference/sample_hierarchical_sbm.md),
[`sample_k_regular()`](https://r.igraph.org/reference/sample_k_regular.md),
[`sample_last_cit()`](https://r.igraph.org/reference/sample_last_cit.md),
[`sample_pa()`](https://r.igraph.org/reference/sample_pa.md),
[`sample_pa_age()`](https://r.igraph.org/reference/sample_pa_age.md),
[`sample_pref()`](https://r.igraph.org/reference/sample_pref.md),
[`sample_sbm()`](https://r.igraph.org/reference/sample_sbm.md),
[`sample_smallworld()`](https://r.igraph.org/reference/sample_smallworld.md),
[`sample_traits_callaway()`](https://r.igraph.org/reference/sample_traits_callaway.md),
[`sample_tree()`](https://r.igraph.org/reference/sample_tree.md)

## Author

Samuel Thiriot

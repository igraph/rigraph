# Random graphs from vertex fitness scores

This function generates a non-growing random graph with edge
probabilities proportional to node fitness scores.

## Usage

``` r
sample_fitness(
  n_edges,
  fitness_out,
  fitness_in = NULL,
  ...,
  loops = FALSE,
  multiple = FALSE,
  no.of.edges = deprecated(),
  fitness.out = deprecated(),
  fitness.in = deprecated()
)
```

## Arguments

- n_edges:

  The number of edges in the generated graph.

- fitness_out:

  A numeric vector containing the fitness of each vertex. For directed
  graphs, this specifies the out-fitness of each vertex.

- fitness_in:

  Numeric vector that specifies the in-fitness of each vertex. The
  generated graph will be directed. Default: `NULL`, the generated graph
  will be undirected.

- ...:

  These dots are for future extensions and must be empty.

- loops:

  Logical, whether to allow loop edges in the graph.

- multiple:

  Logical, whether to allow multiple edges in the graph.

- no.of.edges:

  **\[deprecated\]** Use `n_edges` instead.

- fitness.out:

  **\[deprecated\]** Use `fitness_out` instead.

- fitness.in:

  **\[deprecated\]** Use `fitness_in` instead.

## Value

An igraph graph, directed or undirected.

## Details

This game generates a directed or undirected random graph where the
probability of an edge between vertices \\i\\ and \\j\\ depends on the
fitness scores of the two vertices involved. For undirected graphs, each
vertex has a single fitness score. For directed graphs, each vertex has
an out- and an in-fitness, and the probability of an edge from \\i\\ to
\\j\\ depends on the out-fitness of vertex \\i\\ and the in-fitness of
vertex \\j\\.

The generation process goes as follows. We start from \\N\\ disconnected
nodes (where \\N\\ is given by the length of the fitness vector). Then
we randomly select two vertices \\i\\ and \\j\\, with probabilities
proportional to their fitnesses. (When the generated graph is directed,
\\i\\ is selected according to the out-fitnesses and \\j\\ is selected
according to the in-fitnesses). If the vertices are not connected yet
(or if multiple edges are allowed), we connect them; otherwise we select
a new pair. This is repeated until the desired number of links are
created.

It can be shown that the *expected* degree of each vertex will be
proportional to its fitness, although the actual, observed degree will
not be. If you need to generate a graph with an exact degree sequence,
consider
[`sample_degseq()`](https://r.igraph.org/reference/sample_degseq.md)
instead.

This model is commonly used to generate static scale-free networks. To
achieve this, you have to draw the fitness scores from the desired
power-law distribution. Alternatively, you may use
[`sample_fitness_pl()`](https://r.igraph.org/reference/sample_fitness_pl.md)
which generates the fitnesses for you with a given exponent.

## Related documentation in the C library

[`static_fitness_game()`](https://igraph.org/c/html/0.10.17/igraph-Generators.html#igraph_static_fitness_game)

## References

Goh K-I, Kahng B, Kim D: Universal behaviour of load distribution in
scale-free networks. *Phys Rev Lett* 87(27):278701, 2001.

## See also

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
[`sample_fitness_pl()`](https://r.igraph.org/reference/sample_fitness_pl.md),
[`sample_forestfire()`](https://r.igraph.org/reference/sample_forestfire.md),
[`sample_gnm()`](https://r.igraph.org/reference/sample_gnm.md),
[`sample_gnp()`](https://r.igraph.org/reference/sample_gnp.md),
[`sample_grg()`](https://r.igraph.org/reference/sample_grg.md),
[`sample_growing()`](https://r.igraph.org/reference/sample_growing.md),
[`sample_hierarchical_sbm()`](https://r.igraph.org/reference/sample_hierarchical_sbm.md),
[`sample_islands()`](https://r.igraph.org/reference/sample_islands.md),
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

Tamas Nepusz <ntamas@gmail.com>

## Examples

``` r

N <- 10000
g <- sample_fitness(5 * N, sample((1:50)^-2, N, replace = TRUE))
degree_distribution(g)
#>   [1] 0.4506 0.2030 0.0879 0.0439 0.0303 0.0206 0.0139 0.0110 0.0098 0.0080
#>  [11] 0.0074 0.0051 0.0045 0.0038 0.0048 0.0041 0.0028 0.0030 0.0018 0.0019
#>  [21] 0.0019 0.0024 0.0033 0.0014 0.0020 0.0020 0.0020 0.0019 0.0016 0.0016
#>  [31] 0.0010 0.0005 0.0007 0.0004 0.0012 0.0007 0.0013 0.0016 0.0010 0.0014
#>  [41] 0.0012 0.0016 0.0012 0.0015 0.0016 0.0009 0.0002 0.0015 0.0007 0.0004
#>  [51] 0.0007 0.0003 0.0003 0.0003 0.0003 0.0003 0.0001 0.0000 0.0000 0.0001
#>  [61] 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0001 0.0002
#>  [71] 0.0001 0.0002 0.0001 0.0000 0.0002 0.0002 0.0001 0.0003 0.0003 0.0005
#>  [81] 0.0005 0.0007 0.0007 0.0005 0.0005 0.0009 0.0009 0.0010 0.0012 0.0009
#>  [91] 0.0009 0.0009 0.0005 0.0012 0.0004 0.0007 0.0003 0.0007 0.0007 0.0006
#> [101] 0.0006 0.0003 0.0006 0.0004 0.0001 0.0002 0.0002 0.0000 0.0000 0.0001
#> [111] 0.0002 0.0003 0.0000 0.0001 0.0001 0.0001 0.0000 0.0001 0.0000 0.0000
#> [121] 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000
#> [131] 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000
#> [141] 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000
#> [151] 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000
#> [161] 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000
#> [171] 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000
#> [181] 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000
#> [191] 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000
#> [201] 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000
#> [211] 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000
#> [221] 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000
#> [231] 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000
#> [241] 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000 0.0000
#> [251] 0.0000 0.0000 0.0001 0.0000 0.0000 0.0000 0.0000 0.0000 0.0002 0.0001
#> [261] 0.0001 0.0001 0.0003 0.0000 0.0002 0.0002 0.0004 0.0003 0.0005 0.0004
#> [271] 0.0003 0.0010 0.0005 0.0008 0.0006 0.0007 0.0003 0.0001 0.0008 0.0004
#> [281] 0.0009 0.0005 0.0007 0.0003 0.0008 0.0002 0.0006 0.0003 0.0005 0.0004
#> [291] 0.0001 0.0003 0.0003 0.0004 0.0005 0.0004 0.0004 0.0002 0.0003 0.0001
#> [301] 0.0002 0.0002 0.0002 0.0001 0.0000 0.0001 0.0002 0.0001 0.0001 0.0000
#> [311] 0.0000 0.0000 0.0003 0.0000 0.0000 0.0000 0.0000 0.0002
plot(degree_distribution(g, cumulative = TRUE), log = "xy")
```

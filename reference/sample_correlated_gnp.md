# Generate a new random graph from a given graph by randomly adding/removing edges

Sample a new graph by perturbing the adjacency matrix of a given graph
and shuffling its vertices.

## Usage

``` r
sample_correlated_gnp(
  old_graph,
  corr,
  ...,
  p = NULL,
  permutation = NULL,
  old.graph = deprecated()
)
```

## Arguments

- old_graph:

  The original graph.

- corr:

  A scalar in the unit interval, the target Pearson correlation between
  the adjacency matrices of the original and the generated graph (the
  adjacency matrix being used as a vector).

- ...:

  These dots are for future extensions and must be empty.

- p:

  A numeric scalar, the probability of an edge between two vertices, it
  must in the open (0,1) interval. The default `NULL` uses the empirical
  edge density of the graph. If you are resampling an Erdős-Rényi graph
  and you know the original edge probability of the Erdős-Rényi model,
  you should supply that explicitly.

- permutation:

  A numeric vector, a permutation vector that is applied on the vertices
  of the first graph, to get the second graph. If `NULL`, the vertices
  are not permuted.

- old.graph:

  **\[deprecated\]** Use `old_graph` instead.

## Value

An unweighted graph of the same size as `old_graph` such that the
correlation coefficient between the entries of the two adjacency
matrices is `corr`. Note each pair of corresponding matrix entries is a
pair of correlated Bernoulli random variables.

## Details

Please see the reference given below.

## Related documentation in the C library

[`correlated_game()`](https://igraph.org/c/html/1.0.1/igraph-Games.html#igraph_correlated_game),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`density()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_density),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges)

## References

Lyzinski, V., Fishkind, D. E., Priebe, C. E. (2013). Seeded graph
matching for correlated Erdős-Rényi graphs.
<https://arxiv.org/abs/1304.7844>

## See also

Random graph models (games):
[`bipartite_gnm()`](https://r.igraph.org/reference/sample_bipartite_gnm.md),
[`erdos.renyi.game()`](https://r.igraph.org/reference/erdos.renyi.game.md),
[`sample_()`](https://r.igraph.org/reference/sample_.md),
[`sample_bipartite()`](https://r.igraph.org/reference/sample_bipartite.md),
[`sample_chung_lu()`](https://r.igraph.org/reference/sample_chung_lu.md),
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

## Examples

``` r
g <- sample_gnp(1000, 0.1)
g2 <- sample_correlated_gnp(g, corr = 0.5)
cor(as.vector(g[]), as.vector(g2[]))
#> [1] 0.4993548
g
#> ── <igraph> Erdos-Renyi (gnp) graph ───────────────────────────────── 624bdcf ──
#> ℹ undirected
#> ℹ 1000 vertices · 49954 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → graph:  name <chr>, type <chr>, loops <lgl>, p <dbl>
#> 
#> ── Edges ───────────────────────────────────────────────────────────────────────
#>     [1] 3 ─ 4       2 ─ 6       3 ─ 6       5 ─ 6       4 ─ 9       8 ─ 11     
#>     [7] 9 ─ 15      11 ─ 15     2 ─ 16      3 ─ 16      4 ─ 16      13 ─ 16    
#>    [13] 15 ─ 16     6 ─ 17      4 ─ 18      6 ─ 18      10 ─ 18     3 ─ 19     
#>    [19] 3 ─ 20      5 ─ 20      15 ─ 20     7 ─ 21      12 ─ 21     7 ─ 22     
#>    [25] 14 ─ 23     1 ─ 24      2 ─ 25      18 ─ 25     20 ─ 25     21 ─ 25    
#>    [31] 2 ─ 26      4 ─ 26      10 ─ 26     24 ─ 26     7 ─ 27      21 ─ 27    
#>    [37] 25 ─ 27     19 ─ 28     6 ─ 29      25 ─ 29     14 ─ 30     29 ─ 30    
#>    [43] 4 ─ 31      20 ─ 31     25 ─ 31     29 ─ 31     30 ─ 31     14 ─ 32    
#>    [49] 30 ─ 32     16 ─ 33     21 ─ 33     9 ─ 34      13 ─ 34     25 ─ 34    
#>    [55] 4 ─ 35      5 ─ 35      9 ─ 35      10 ─ 35     15 ─ 35     26 ─ 35    
#> + ... omitted several edges
g2
#> ── <igraph> Correlated random graph ───────────────────────────────── 83d292b ──
#> ℹ undirected
#> ℹ 1000 vertices · 50123 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → graph:  name <chr>, corr <dbl>, p <dbl>
#> 
#> ── Edges ───────────────────────────────────────────────────────────────────────
#>     [1] 2 ─ 4       3 ─ 4       2 ─ 6       3 ─ 6       5 ─ 7       1 ─ 11     
#>     [7] 2 ─ 11      8 ─ 11      6 ─ 13      2 ─ 14      6 ─ 14      5 ─ 15     
#>    [13] 9 ─ 15      11 ─ 15     2 ─ 16      3 ─ 16      4 ─ 16      13 ─ 16    
#>    [19] 6 ─ 17      2 ─ 18      1 ─ 19      8 ─ 19      9 ─ 19      13 ─ 19    
#>    [25] 18 ─ 19     5 ─ 20      10 ─ 20     15 ─ 20     7 ─ 21      12 ─ 21    
#>    [31] 15 ─ 21     3 ─ 23      2 ─ 25      8 ─ 25      18 ─ 25     24 ─ 26    
#>    [37] 19 ─ 27     21 ─ 27     25 ─ 27     19 ─ 28     13 ─ 29     14 ─ 30    
#>    [43] 11 ─ 31     14 ─ 31     20 ─ 31     26 ─ 31     29 ─ 31     13 ─ 32    
#>    [49] 14 ─ 32     22 ─ 32     30 ─ 32     14 ─ 33     21 ─ 33     9 ─ 34     
#>    [55] 25 ─ 34     1 ─ 35      4 ─ 35      5 ─ 35      10 ─ 35     26 ─ 35    
#> + ... omitted several edges
```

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
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)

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
#> [1] 0.502682
g
#> ── <igraph> Erdos-Renyi (gnp) graph ───────────────────────────────── 529af00 ──
#> ℹ undirected
#> ℹ 1000 vertices · 49904 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → graph:  name <chr>, type <chr>, loops <lgl>, p <dbl>
#> 
#> ── Edges ───────────────────────────────────────────────────────────────────────
#>     [1] 1 ─ 5       2 ─ 5       1 ─ 6       1 ─ 8       5 ─ 8       8 ─ 9      
#>     [7] 6 ─ 11      10 ─ 11     6 ─ 13      3 ─ 14      6 ─ 14      11 ─ 14    
#>    [13] 12 ─ 16     12 ─ 17     4 ─ 19      10 ─ 19     16 ─ 19     18 ─ 19    
#>    [19] 16 ─ 20     19 ─ 20     4 ─ 21      14 ─ 22     3 ─ 23      9 ─ 23     
#>    [25] 18 ─ 23     21 ─ 23     4 ─ 24      9 ─ 24      10 ─ 24     1 ─ 25     
#>    [31] 18 ─ 25     10 ─ 26     19 ─ 26     23 ─ 26     4 ─ 27      12 ─ 27    
#>    [37] 26 ─ 27     8 ─ 28      12 ─ 28     17 ─ 28     13 ─ 29     23 ─ 29    
#>    [43] 1 ─ 30      8 ─ 30      28 ─ 30     9 ─ 31      4 ─ 32      6 ─ 32     
#>    [49] 7 ─ 32      9 ─ 32      13 ─ 32     18 ─ 32     22 ─ 32     25 ─ 32    
#>    [55] 29 ─ 32     14 ─ 33     27 ─ 33     32 ─ 33     10 ─ 34     11 ─ 34    
#> + ... omitted several edges
g2
#> ── <igraph> Correlated random graph ───────────────────────────────── 2fb7671 ──
#> ℹ undirected
#> ℹ 1000 vertices · 49818 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → graph:  name <chr>, corr <dbl>, p <dbl>
#> 
#> ── Edges ───────────────────────────────────────────────────────────────────────
#>     [1] 1 ─ 5       2 ─ 5       1 ─ 6       1 ─ 8       5 ─ 8       2 ─ 9      
#>     [7] 6 ─ 11      11 ─ 12     5 ─ 14      6 ─ 14      11 ─ 14     4 ─ 15     
#>    [13] 12 ─ 15     5 ─ 17      10 ─ 17     12 ─ 17     8 ─ 18      10 ─ 19    
#>    [19] 16 ─ 19     18 ─ 19     9 ─ 20      14 ─ 20     16 ─ 20     3 ─ 23     
#>    [25] 9 ─ 23      18 ─ 23     21 ─ 23     9 ─ 24      1 ─ 25      7 ─ 25     
#>    [31] 15 ─ 25     18 ─ 25     2 ─ 26      19 ─ 26     23 ─ 26     3 ─ 27     
#>    [37] 4 ─ 27      10 ─ 27     12 ─ 28     2 ─ 29      13 ─ 29     1 ─ 30     
#>    [43] 13 ─ 31     27 ─ 31     7 ─ 32      22 ─ 32     31 ─ 32     27 ─ 33    
#>    [49] 11 ─ 34     13 ─ 34     14 ─ 34     18 ─ 34     8 ─ 35      18 ─ 35    
#>    [55] 20 ─ 35     22 ─ 35     24 ─ 35     2 ─ 36      6 ─ 36      21 ─ 36    
#> + ... omitted several edges
```

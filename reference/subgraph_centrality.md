# Find subgraph centrality scores of network positions

Subgraph centrality of a vertex measures the number of subgraphs a
vertex participates in, weighting them according to their size.

## Usage

``` r
subgraph_centrality(graph, ..., weights = NA, diag = FALSE)
```

## Arguments

- graph:

  The input graph. It will be treated as undirected.

- ...:

  These dots are for future extensions and must be empty.

- weights:

  Numeric vector giving edge weights, `NULL` or `NA`. The default, `NA`,
  ignores edge weights, unlike in most other functions. If it is `NULL`
  and the graph has a `weight` edge attribute, then that attribute is
  used. With weights, the calculation uses the weighted adjacency
  matrix, so each closed walk counts with the product of the weights of
  its edges. The vertex ranking is not invariant to scaling the weights.

- diag:

  Logical, whether to include the diagonal of the adjacency matrix in
  the analysis. Giving `FALSE` here effectively eliminates the loops
  edges from the graph before the calculation. With `TRUE`, a loop
  counts twice on the diagonal, as in
  [`as_adjacency_matrix()`](https://r.igraph.org/reference/as_adjacency_matrix.md).

## Value

A numeric vector, the subgraph centrality scores of the vertices.

## Details

The subgraph centrality of a vertex is defined as the number of closed
walks originating at the vertex, where longer walks are downweighted by
the factorial of their length.

Currently the calculation is performed by explicitly calculating all
eigenvalues and eigenvectors of the adjacency matrix of the graph. This
effectively means that the measure can only be calculated for small
graphs.

## Related documentation in the C library

[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_adjacency()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_adjacency),
[`get_adjacency_sparse()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_adjacency_sparse),
[`has_loop()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_loop),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)

## References

Ernesto Estrada, Juan A. Rodriguez-Velazquez: Subgraph centrality in
Complex Networks. *Physical Review E* 71, 056103 (2005).

## See also

[`eigen_centrality()`](https://r.igraph.org/reference/eigen_centrality.md),
[`page_rank()`](https://r.igraph.org/reference/page_rank.md)

Centrality measures:
[`alpha_centrality()`](https://r.igraph.org/reference/alpha_centrality.md),
[`authority_score()`](https://r.igraph.org/reference/hub_score.md),
[`betweenness()`](https://r.igraph.org/reference/betweenness.md),
[`closeness()`](https://r.igraph.org/reference/closeness.md),
[`diversity()`](https://r.igraph.org/reference/diversity.md),
[`eigen_centrality()`](https://r.igraph.org/reference/eigen_centrality.md),
[`harmonic_centrality()`](https://r.igraph.org/reference/harmonic_centrality.md),
[`hits_scores()`](https://r.igraph.org/reference/hits_scores.md),
[`page_rank()`](https://r.igraph.org/reference/page_rank.md),
[`power_centrality()`](https://r.igraph.org/reference/power_centrality.md),
[`spectrum()`](https://r.igraph.org/reference/spectrum.md),
[`strength()`](https://r.igraph.org/reference/strength.md)

## Author

Gabor Csardi <csardi.gabor@gmail.com> based on the Matlab code by
Ernesto Estrada

## Examples

``` r

g <- sample_pa(100, m = 4, dir = FALSE)
#> Warning: Calling `sample_pa()` with positional, abbreviated or renamed arguments was
#> deprecated in igraph 3.0.0.
#> ℹ Detected call: sample_pa(n, power, m, dir = )
#> ℹ Use instead: sample_pa(n, power, m, directed = )
sc <- subgraph_centrality(g)
cor(degree(g), sc)
#> [1] 0.929038
```

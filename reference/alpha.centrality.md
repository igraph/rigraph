# Find Bonacich alpha centrality scores of network positions

**\[deprecated\]**

`alpha.centrality()` was renamed to
[`alpha_centrality()`](https://r.igraph.org/reference/alpha_centrality.md)
to create a more consistent API.

## Usage

``` r
alpha.centrality(
  graph,
  nodes = V(graph),
  alpha = 1,
  loops = FALSE,
  exo = 1,
  weights = NULL,
  tol = 1e-07,
  sparse = TRUE
)
```

## Arguments

- graph:

  The input graph, can be directed or undirected. In undirected graphs,
  edges are treated as if they were reciprocal directed ones.

- nodes:

  **\[deprecated\]** Use `vertices` instead.

- alpha:

  Parameter specifying the relative importance of endogenous versus
  exogenous factors in the determination of centrality. See details
  below.

- loops:

  Whether to keep loop edges in the calculation; `FALSE` eliminates them
  first. A loop of an undirected graph counts twice on the diagonal, as
  in
  [`as_adjacency_matrix()`](https://r.igraph.org/reference/as_adjacency_matrix.md).

- exo:

  The exogenous factors, in most cases this is either a constant – the
  same factor for every node, or a vector giving the factor for every
  vertex. Note that too long vectors will be truncated and too short
  vectors will be replicated to match the number of vertices.

- weights:

  One of the following:

  - `NULL` (default): use the `weight` edge attribute if the graph has
    one, otherwise return a traditional (unweighted) adjacency matrix.

  - `NA`: explicitly unweighted, ignoring any `weight` edge attribute.

  - A numeric or logical vector of length
    [`ecount()`](https://r.igraph.org/reference/gsize.md): use these
    values directly as edge weights.

  - A character scalar: the name of an edge attribute whose values are
    used as weights. The attribute must be numeric or logical.

  If multiple edges share endpoints, their weights are summed.

- tol:

  Tolerance for near-singularities during matrix inversion, see
  [`Matrix::solve()`](https://rdrr.io/pkg/Matrix/man/solve-methods.html).

- sparse:

  Logical, whether to use sparse matrices for the calculation. The
  ‘Matrix’ package is required for sparse matrix support

## Related documentation in the C library

[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_adjacency()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_adjacency),
[`get_adjacency_sparse()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_adjacency_sparse),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`has_loop()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_loop),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)

# Eigenvector centrality of vertices

Eigenvector centrality measures the importance of a vertex based on the
importance of its neighbors: the score of each vertex is proportional to
the sum of the scores of its neighbors.

## Usage

``` r
eigen_centrality(
  graph,
  ...,
  mode = c("all", "out", "in", "total"),
  weights = NULL,
  options = NULL,
  directed = deprecated(),
  scale = deprecated()
)
```

## Arguments

- graph:

  Graph to be analyzed.

- ...:

  These dots are for future extensions and must be empty.

- mode:

  Character string, how to treat edge directions in directed graphs.
  `"out"` follows them: the centrality of a vertex is proportional to
  the sum of centralities of vertices pointing to it. `"all"` ignores
  them. `"in"` reverses them. It is ignored for undirected graphs. The
  default `"all"` is the behavior of the earlier default
  `directed = FALSE`; for directed graphs it will change to `"out"` in a
  later release, and relying on it gives a soft deprecation warning.

- weights:

  A numerical vector or `NULL`. This argument can be used to give edge
  weights for calculating the weighted eigenvector centrality of
  vertices. If this is `NULL` and the graph has a `weight` edge
  attribute then that is used. If `weights` is a numerical vector then
  it is used, even if the graph has a `weight` edge attribute. If this
  is `NA`, then no edge weights are used (even if the graph has a
  `weight` edge attribute). Note that if there are negative edge weights
  and the direction of the edges is considered, then the eigenvector
  might be complex. In this case only the real part is reported. This
  function interprets weights as connection strength. Higher weights
  spread the centrality better.

- options:

  A named list, to override some ARPACK options. See
  [`arpack()`](https://r.igraph.org/reference/arpack.md) for details.
  `NULL` means
  [`arpack_defaults()`](https://r.igraph.org/reference/arpack.md).

- directed:

  **\[deprecated\]** Use `mode` instead: `directed = TRUE` is
  `mode = "out"`, `directed = FALSE` is `mode = "all"`.

- scale:

  **\[defunct\]** Passing it is an error. Normalization always takes
  place.

## Value

A named list with components:

- vector:

  A numeric vector containing the centrality scores, scaled so that the
  largest one is 1.

- value:

  The eigenvalue that belongs to the centrality scores.

- options:

  A named list, information about the underlying ARPACK computation. See
  [`arpack()`](https://r.igraph.org/reference/arpack.md) for the
  details.

## Details

Connections to high-scoring vertices contribute more to the score of a
vertex than connections to low-scoring ones. Vertices thus tend to have
high scores when they are connected to many vertices which are, in turn,
connected to many others, as in large cliques and other dense parts of
the graph.

The centralities \\c_i\\ satisfy \$\$\lambda c_j = \sum_i w\_{ij}
c_i,\$\$ where \\w\_{ij}\\ is the total weight of the edges from vertex
\\i\\ to vertex \\j\\, or the number of these edges if the graph is not
weighted. In other words, they form an eigenvector of the adjacency
matrix. The one that belongs to the largest eigenvalue \\\lambda\\ is
used, as it is guaranteed to have no negative elements when the weights
are not negative. The scores are scaled so that the largest one is 1.

In undirected graphs, self-loops are counted *twice* in the adjacency
matrix, as each has *two* endpoints connected to the same vertex. In
directed graphs, they are counted once.

With `mode = "out"`, the left eigenvector of the adjacency matrix is
calculated, as in the formula above. `mode = "in"` uses the right
eigenvector instead.

Eigenvector centrality is meaningful only for (strongly) connected
graphs. Undirected graphs that are not connected should be decomposed
into connected components, and the eigenvector centrality calculated for
each separately. This function does not directly verify that the graph
is connected. If it is not, in the undirected case the scores of all but
one component will typically be zeros. A warning is given when some
scores are nearly zero.

When working with directed graphs, consider
[`hits_scores()`](https://r.igraph.org/reference/hits_scores.md) as
well. Hub and authority scores are different measures, based on similar
ideas, and are often a better choice for directed graphs, which are
frequently not strongly connected.

The adjacency matrix of a directed acyclic graph or of a graph without
edges has no positive eigenvalues, therefore eigenvector centrality is
not meaningful for these graphs. igraph gives a warning and returns an
eigenvalue of zero in such cases. In a graph without edges, all scores
will be 1. In a directed acyclic graph, the scores will be 1 for
vertices without outgoing edges (`mode = "out"`) or without incoming
edges (`mode = "in"`), and 0 for the others.

Eigenvector centrality was developed for non-negative edge weights. The
calculation is carried out with negative weights as well, but a warning
is given, and some scores may be negative.

## Related documentation in the C library

[`eigenvector_centrality()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_eigenvector_centrality),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)

## References

Bonacich, P. (1987). Power and Centrality: A Family of Measures.
*American Journal of Sociology*, 92, 1170-1182.

## See also

Centrality measures:
[`alpha_centrality()`](https://r.igraph.org/reference/alpha_centrality.md),
[`authority_score()`](https://r.igraph.org/reference/hub_score.md),
[`betweenness()`](https://r.igraph.org/reference/betweenness.md),
[`closeness()`](https://r.igraph.org/reference/closeness.md),
[`diversity()`](https://r.igraph.org/reference/diversity.md),
[`harmonic_centrality()`](https://r.igraph.org/reference/harmonic_centrality.md),
[`hits_scores()`](https://r.igraph.org/reference/hits_scores.md),
[`page_rank()`](https://r.igraph.org/reference/page_rank.md),
[`power_centrality()`](https://r.igraph.org/reference/power_centrality.md),
[`spectrum()`](https://r.igraph.org/reference/spectrum.md),
[`strength()`](https://r.igraph.org/reference/strength.md),
[`subgraph_centrality()`](https://r.igraph.org/reference/subgraph_centrality.md)

## Author

Gabor Csardi <csardi.gabor@gmail.com> and Carter T. Butts
(<https://www.faculty.uci.edu/profile.cfm?faculty_id=5057>) for the
manual page.

## Examples

``` r

karate <- make_graph("Zachary")
ec <- eigen_centrality(karate)
ec$value
#> [1] 6.725698
plot(karate, vertex.size = 25 * ec$vector)


# Compare incoming and outgoing directions
g <- make_graph(~ A -+ B -+ C -+ A, A -+ C, B -+ D -+ A, D -+ C)
eigen_centrality(g, mode = "out")$vector
#>        A        B        C        D 
#> 0.809017 0.500000 1.000000 0.309017 
eigen_centrality(g, mode = "in")$vector
#>        A        B        C        D 
#> 1.000000 1.000000 0.618034 1.000000 
```

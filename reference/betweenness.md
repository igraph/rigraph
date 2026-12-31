# Vertex and edge betweenness centrality

The vertex and edge betweenness are (roughly) defined by the number of
geodesics (shortest paths) going through a vertex or an edge.

## Usage

``` r
betweenness(
  graph,
  vertices = NULL,
  ...,
  directed = TRUE,
  weights = NULL,
  normalized = FALSE,
  cutoff = -1,
  sources = NULL,
  targets = NULL,
  v = deprecated()
)

edge_betweenness(
  graph,
  edges = NULL,
  ...,
  directed = TRUE,
  weights = NULL,
  normalized = FALSE,
  cutoff = -1,
  sources = NULL,
  targets = NULL,
  e = deprecated()
)
```

## Arguments

- graph:

  The graph to analyze.

- vertices:

  The vertices for which the vertex betweenness will be calculated. The
  default `NULL` selects all vertices.

- ...:

  These dots are for future extensions and must be empty.

- directed:

  Logical, whether directed paths should be considered while determining
  the shortest paths.

- weights:

  Optional positive weight vector for calculating weighted betweenness.
  If the graph has a `weight` edge attribute, then this is used by
  default. Weights are used to calculate weighted shortest paths, so
  they are interpreted as distances. Set this to `NA` to ignore the
  `weight` edge attribute. See
  [`is_weighted()`](https://r.igraph.org/reference/is_weighted.md) for
  how igraph functions use `weights`.

- normalized:

  Logical, whether to normalize the betweenness scores. If `TRUE`, then
  the score of each vertex is divided by the number of ordered or
  unordered pairs of other vertices in directed and undirected graphs,
  respectively. In an undirected graph,
  \$\$B^n=\frac{2B}{(n-1)(n-2)},\$\$ where \\B^n\\ is the normalized,
  \\B\\ the raw betweenness, and \\n\\ is the number of vertices in the
  graph. Note that the same normalization factor is used even when
  setting a `cutoff` on the considered shortest path lengths, even
  though the number of vertex pairs reachable from each other may be
  less than \\(n-1)(n-2)/2\\. In graphs with fewer than three vertices,
  there are no such pairs and all normalized scores are zero.

  For `edge_betweenness()`, the score of each edge is divided by the
  number of ordered vertex pairs, \\n(n-1)\\, or, when paths are treated
  as undirected (undirected graphs or `directed = FALSE`), by the number
  of unordered vertex pairs, \\n(n-1)/2\\. In graphs with a single
  vertex, all normalized scores are zero.

  See the "Subset betweenness" section for the normalization used with
  `sources` or `targets`.

- cutoff:

  The maximum shortest path length to consider when calculating
  betweenness. If negative, then there is no such limit.

- sources, targets:

  The vertices at which the shortest paths start and end, respectively.
  The default `NULL` means all vertices. If either is given, subset
  betweenness is computed, see the "Subset betweenness" section. They
  must not contain duplicate vertices.

- v:

  **\[deprecated\]** Use `vertices` instead.

- edges:

  The edges for which the edge betweenness will be calculated. The
  default `NULL` selects all edges.

- e:

  **\[deprecated\]** Use `edges` instead.

## Value

A numeric vector with the betweenness score for each vertex in
`vertices` for `betweenness()`.

A numeric vector with the edge betweenness score for each edge in
`edges` for `edge_betweenness()`.

## Details

The vertex betweenness of vertex `v` is defined by

\$\$\sum\_{i\ne j, i\ne v, j\ne v} g\_{ivj}/g\_{ij}\$\$

The edge betweenness of edge `e` is defined by

\$\$\sum\_{i\ne j} g\_{iej}/g\_{ij}.\$\$

`betweenness()` calculates vertex betweenness, `edge_betweenness()`
calculates edge betweenness.

Here \\g\_{ij}\\ is the total number of shortest paths between vertices
\\i\\ and \\j\\ while \\g\_{ivj}\\ is the number of those shortest paths
which pass though vertex \\v\\.

Both functions allow you to consider only paths of length `cutoff` or
smaller; this can be run for larger graphs, as the running time is not
quadratic (if `cutoff` is small). If `cutoff` is negative (the default),
then the function calculates the exact betweenness scores. Since igraph
1.6.0, a `cutoff` value of zero is treated literally, i.e. paths of
length larger than zero are ignored.

For calculating the betweenness a similar algorithm to the one proposed
by Brandes (see References) is used.

## Note

`edge_betweenness()` might give false values for graphs with multiple
edges.

## Subset betweenness

If `sources` or `targets` is given, only shortest paths that start at a
vertex in `sources` and end at a vertex in `targets` are counted.
Omitting one of them is the same as passing all vertices, so supplying
all vertices as both sources and targets gives the ordinary betweenness.
Paths from targets back to sources are not counted in directed graphs.
When paths are treated as undirected (undirected graphs or
`directed = FALSE`), the result is half of that for the directed graph
in which each edge is replaced by a mutual pair. Thus an unordered pair
\\\\s, t\\\\ with both vertices in both sets counts once, and any other
pair counts half. Subset betweenness has no `cutoff`; combining a finite
non-negative `cutoff` with `sources` or `targets` is an error.

With `normalized = TRUE`, the subset betweenness of a vertex \\v\\ is
divided by the number of ordered pairs \\(s, t)\\ with \\s\\ in
`sources`, \\t\\ in `targets`, and \\s\\, \\t\\ and \\v\\ all distinct.
For edges, the pairs are those with \\s \neq t\\. In both cases, the
pair count is halved when paths are treated as undirected (undirected
graphs or `directed = FALSE`). Normalized scores lie between 0 and 1.
Vertices or edges for which there are no such pairs get a score of 0.

## Related documentation in the C library

[`betweenness_cutoff()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_betweenness_cutoff),
[`betweenness_subset()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_betweenness_subset),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount),
[`edge_betweenness_cutoff()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_edge_betweenness_cutoff),
[`edge_betweenness_subset()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_edge_betweenness_subset)

## References

Freeman, L.C. (1979). Centrality in Social Networks I: Conceptual
Clarification. *Social Networks*, 1, 215-239.
[doi:10.1016/0378-8733(78)90021-7](https://doi.org/10.1016/0378-8733%2878%2990021-7)

Ulrik Brandes, A Faster Algorithm for Betweenness Centrality. *Journal
of Mathematical Sociology* 25(2):163-177, 2001.
[doi:10.1080/0022250X.2001.9990249](https://doi.org/10.1080/0022250X.2001.9990249)

## See also

[`closeness()`](https://r.igraph.org/reference/closeness.md),
[`degree()`](https://r.igraph.org/reference/degree.md),
[`harmonic_centrality()`](https://r.igraph.org/reference/harmonic_centrality.md)

Centrality measures:
[`alpha_centrality()`](https://r.igraph.org/reference/alpha_centrality.md),
[`authority_score()`](https://r.igraph.org/reference/hub_score.md),
[`closeness()`](https://r.igraph.org/reference/closeness.md),
[`diversity()`](https://r.igraph.org/reference/diversity.md),
[`eigen_centrality()`](https://r.igraph.org/reference/eigen_centrality.md),
[`harmonic_centrality()`](https://r.igraph.org/reference/harmonic_centrality.md),
[`hits_scores()`](https://r.igraph.org/reference/hits_scores.md),
[`page_rank()`](https://r.igraph.org/reference/page_rank.md),
[`power_centrality()`](https://r.igraph.org/reference/power_centrality.md),
[`spectrum()`](https://r.igraph.org/reference/spectrum.md),
[`strength()`](https://r.igraph.org/reference/strength.md),
[`subgraph_centrality()`](https://r.igraph.org/reference/subgraph_centrality.md)

## Author

Gabor Csardi <csardi.gabor@gmail.com>

## Examples

``` r

g <- sample_gnp(10, 3 / 10)
betweenness(g)
#>  [1]  0  0  0 14  0  6  6  0  0  0
edge_betweenness(g)
#>  [1]  4  2  7  8 12  1  4  2  7  7

# Only count shortest paths between the first three vertices
betweenness(g, sources = 1:3, targets = 1:3)
#>  [1] 0 0 0 0 0 1 0 0 0 0
edge_betweenness(g, sources = 1:3, targets = 1:3, normalized = TRUE)
#>  [1] 0.0000000 0.3333333 0.3333333 0.0000000 0.0000000 0.0000000 0.0000000
#>  [8] 0.0000000 0.0000000 0.0000000
```

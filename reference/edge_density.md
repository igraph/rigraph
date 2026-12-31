# Graph density

The density of a graph is the ratio of the actual number of its edges to
the largest possible number of edges between its vertices, not counting
multi-edges. `edge_density()` can also compute the density of
multigraphs and of weighted graphs.

## Usage

``` r
edge_density(graph, ..., weights = NA, loops = FALSE)
```

## Arguments

- graph:

  The input graph. It may be directed or undirected, and may have
  multi-edges.

- ...:

  These dots are for future extensions and must be empty.

- weights:

  `NA`, `NULL` or a numeric vector with one weight for each edge. With
  `NA`, the default, the unweighted density is computed, even if the
  graph has a `weight` edge attribute. With `NULL`, the `weight` edge
  attribute is used if the graph has one. Most other functions use this
  attribute by default. `edge_density()` does not, because density
  normally refers to the number of edges, and the weighted density is a
  less common generalization.

- loops:

  Logical, whether to assume that self-loops are possible in the graph.
  This affects only how the number of vertex pairs that could be
  connected is calculated. Existing self-loops are always counted as
  edges. Therefore, with `FALSE`, the default, the result is only
  correct if the graph has no self-loops. This function does not check
  whether self-loops are present, use
  [`any_loop()`](https://r.igraph.org/reference/which_multiple.md) to do
  so.

## Value

A single number, the density of the graph. It is `NaN` when no vertex
pair is possible: for a graph without vertices, or with one vertex and
`loops = FALSE`.

## Details

The density is \\m / M\\, where \\m\\ is the number of edges and \\M\\
is the number of vertex pairs that could be connected. In a graph with
\\n\\ vertices, \\M\\ is

- \\n(n-1)/2\\ if the graph is undirected and \\n(n-1)\\ if it is
  directed, when self-loops are not possible (`loops = FALSE`);

- \\n(n+1)/2\\ if the graph is undirected and \\n^2\\ if it is directed,
  when self-loops are possible (`loops = TRUE`).

The classic definition of density is for unweighted graphs without
multi-edges, for which its value is between 0 and 1. This function
generalizes it in two ways:

- In multigraphs, each parallel edge is counted separately. To count
  each connected vertex pair only once, eliminate multi-edges with
  [`simplify()`](https://r.igraph.org/reference/simplify.md) first.

- If `weights` are used, \\m\\ is the sum of all edge weights instead of
  the number of edges.

In both cases, the density may be larger than 1.

## Related documentation in the C library

[`density()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_density),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)

## References

Wasserman, S., and Faust, K. (1994). Social Network Analysis: Methods
and Applications. Cambridge: Cambridge University Press.

## See also

[`ecount()`](https://r.igraph.org/reference/gsize.md) for the number of
edges, [`mean_degree()`](https://r.igraph.org/reference/degree.md) for
the average vertex degree,
[`simplify()`](https://r.igraph.org/reference/simplify.md) to eliminate
multi-edges and self-loops.

Other structural.properties:
[`bfs()`](https://r.igraph.org/reference/bfs.md),
[`component_distribution()`](https://r.igraph.org/reference/components.md),
[`connect()`](https://r.igraph.org/reference/ego.md),
[`constraint()`](https://r.igraph.org/reference/constraint.md),
[`coreness()`](https://r.igraph.org/reference/coreness.md),
[`degree()`](https://r.igraph.org/reference/degree.md),
[`dfs()`](https://r.igraph.org/reference/dfs.md),
[`distance_table()`](https://r.igraph.org/reference/distances.md),
[`feedback_arc_set()`](https://r.igraph.org/reference/feedback_arc_set.md),
[`feedback_vertex_set()`](https://r.igraph.org/reference/feedback_vertex_set.md),
[`girth()`](https://r.igraph.org/reference/girth.md),
[`is_acyclic()`](https://r.igraph.org/reference/is_acyclic.md),
[`is_dag()`](https://r.igraph.org/reference/is_dag.md),
[`is_matching()`](https://r.igraph.org/reference/matching.md),
[`k_shortest_paths()`](https://r.igraph.org/reference/k_shortest_paths.md),
[`knn()`](https://r.igraph.org/reference/knn.md),
[`reciprocity()`](https://r.igraph.org/reference/reciprocity.md),
[`subcomponent()`](https://r.igraph.org/reference/subcomponent.md),
[`subgraph()`](https://r.igraph.org/reference/subgraph.md),
[`topo_sort()`](https://r.igraph.org/reference/topo_sort.md),
[`transitivity()`](https://r.igraph.org/reference/transitivity.md),
[`unfold_tree()`](https://r.igraph.org/reference/unfold_tree.md),
[`which_multiple()`](https://r.igraph.org/reference/which_multiple.md),
[`which_mutual()`](https://r.igraph.org/reference/which_mutual.md)

## Author

Gabor Csardi <csardi.gabor@gmail.com>

## Examples

``` r

edge_density(make_empty_graph(n = 10, directed = TRUE)) # graphs without edges have density 0
#> [1] 0
edge_density(make_full_graph(n = 10)) # complete graphs have density 1
#> [1] 1
edge_density(sample_gnp(n = 100, p = 0.4)) # density will be close to p
#> [1] 0.3921212

# if the graph may have self-loops, use loops = TRUE
g <- make_full_graph(n = 4, loops = TRUE)
edge_density(g, loops = TRUE)
#> [1] 1

# parallel edges are counted separately, unless they are eliminated first
g <- make_graph(c(1, 2, 1, 2, 1, 2, 2, 3), directed = FALSE)
edge_density(g)
#> [1] 1.333333
edge_density(simplify(g))
#> [1] 0.6666667

# edge weights are used only on request
g <- make_ring(4)
E(g)$weight <- 1:4
edge_density(g) # number of edges / number of vertex pairs
#> [1] 0.6666667
edge_density(g, weights = NULL) # total edge weight / number of vertex pairs
#> [1] 1.666667
```

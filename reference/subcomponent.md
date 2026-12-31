# In- or out- component of a vertex

Finds all vertices reachable from a given vertex, or the opposite: all
vertices from which a given vertex is reachable via a directed path.

## Usage

``` r
subcomponent(
  graph,
  vertex,
  ...,
  mode = c("all", "out", "in"),
  v = deprecated()
)
```

## Arguments

- graph:

  The graph to analyze.

- vertex:

  The vertex to start the search from.

- ...:

  These dots are for future extensions and must be empty.

- mode:

  Character string, either “in”, “out” or “all”. If “in” all vertices
  from which `vertex` is reachable are listed. If “out” all vertices
  reachable from `vertex` are returned. If “all” returns the union of
  these. It is ignored for undirected graphs.

- v:

  **\[deprecated\]** Use `vertex` instead.

## Value

Numeric vector, the IDs of the vertices in the same component as
`vertex`.

## Details

A breadth-first search is conducted starting from vertex `vertex`.

## Related documentation in the C library

[`subcomponent()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_subcomponent),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount)

## See also

[`components()`](https://r.igraph.org/reference/components.md)

Other structural.properties:
[`bfs()`](https://r.igraph.org/reference/bfs.md),
[`component_distribution()`](https://r.igraph.org/reference/components.md),
[`connect()`](https://r.igraph.org/reference/ego.md),
[`constraint()`](https://r.igraph.org/reference/constraint.md),
[`coreness()`](https://r.igraph.org/reference/coreness.md),
[`degree()`](https://r.igraph.org/reference/degree.md),
[`dfs()`](https://r.igraph.org/reference/dfs.md),
[`distance_table()`](https://r.igraph.org/reference/distances.md),
[`edge_density()`](https://r.igraph.org/reference/edge_density.md),
[`feedback_arc_set()`](https://r.igraph.org/reference/feedback_arc_set.md),
[`feedback_vertex_set()`](https://r.igraph.org/reference/feedback_vertex_set.md),
[`girth()`](https://r.igraph.org/reference/girth.md),
[`is_acyclic()`](https://r.igraph.org/reference/is_acyclic.md),
[`is_dag()`](https://r.igraph.org/reference/is_dag.md),
[`is_matching()`](https://r.igraph.org/reference/matching.md),
[`k_shortest_paths()`](https://r.igraph.org/reference/k_shortest_paths.md),
[`knn()`](https://r.igraph.org/reference/knn.md),
[`reciprocity()`](https://r.igraph.org/reference/reciprocity.md),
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

g <- sample_gnp(100, 1 / 200)
subcomponent(g, 1, "in")
#> Warning: Calling `subcomponent()` with positional or abbreviated arguments was
#> deprecated in igraph 3.0.0.
#> ℹ Detected call: subcomponent(graph, vertex, mode)
#> ℹ Use instead: subcomponent(graph, vertex, mode = )
#> ── <vertex sequence> 1/100 · from ebb5c28 ──────────────────────────────────────
#> [1] 1
subcomponent(g, 1, "out")
#> ── <vertex sequence> 1/100 · from ebb5c28 ──────────────────────────────────────
#> [1] 1
subcomponent(g, 1, "all")
#> ── <vertex sequence> 1/100 · from ebb5c28 ──────────────────────────────────────
#> [1] 1
```

# Eccentricity of the vertices in a graph

The eccentricity of a vertex is its shortest path distance from the
farthest other node in the graph.

## Usage

``` r
eccentricity(
  graph,
  vertices = NULL,
  ...,
  weights = NULL,
  mode = c("all", "out", "in", "total"),
  vids = deprecated()
)
```

## Arguments

- graph:

  The input graph, it can be directed or undirected.

- vertices:

  The vertices for which the eccentricity is calculated. The default
  `NULL` selects all vertices.

- ...:

  These dots are for future extensions and must be empty.

- weights:

  Possibly a numeric vector giving edge weights. If this is `NULL` and
  the graph has a `weight` edge attribute, then the attribute is used.
  If this is `NA` then no weights are used (even if the graph has a
  `weight` attribute). In a weighted graph, the length of a path is the
  sum of the weights of its constituent edges. See
  [`is_weighted()`](https://r.igraph.org/reference/is_weighted.md) for
  how igraph functions use `weights`.

- mode:

  Character constant, gives whether the shortest paths to or from the
  given vertices should be calculated for directed graphs. If `out` then
  the shortest paths *from* the vertex, if `in` then *to* it will be
  considered. If `all`, the default, then the graph is treated as
  undirected, i.e. edge directions are not taken into account. This
  argument is ignored for undirected graphs.

- vids:

  **\[deprecated\]** Use `vertices` instead.

## Value

`eccentricity()` returns a numeric vector, containing the eccentricity
score of each given vertex.

## Details

The eccentricity of a vertex is calculated by measuring the shortest
distance from (or to) the vertex, to (or from) all vertices in the
graph, and taking the maximum.

This implementation ignores vertex pairs that are in different
components. Isolate vertices have eccentricity zero.

## Related documentation in the C library

[`eccentricity()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_eccentricity),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)

## References

Harary, F. Graph Theory. Reading, MA: Addison-Wesley, p. 35, 1994.

## See also

[`radius()`](https://r.igraph.org/reference/radius.md) for a related
concept, [`distances()`](https://r.igraph.org/reference/distances.md)
for general shortest path calculations.

Other paths:
[`all_simple_paths()`](https://r.igraph.org/reference/all_simple_paths.md),
[`diameter()`](https://r.igraph.org/reference/diameter.md),
[`distance_table()`](https://r.igraph.org/reference/distances.md),
[`graph_center()`](https://r.igraph.org/reference/graph_center.md),
[`radius()`](https://r.igraph.org/reference/radius.md)

## Examples

``` r
g <- make_star(10, mode = "undirected")
eccentricity(g)
#>  [1] 1 2 2 2 2 2 2 2 2 2
```

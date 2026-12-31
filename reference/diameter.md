# Diameter of a graph

The diameter of a graph is the length of the longest geodesic.

## Usage

``` r
diameter(graph, ..., directed = TRUE, unconnected = TRUE, weights = NULL)

get_diameter(graph, ..., directed = TRUE, unconnected = TRUE, weights = NULL)

farthest_vertices(
  graph,
  ...,
  directed = TRUE,
  unconnected = TRUE,
  weights = NULL
)
```

## Arguments

- graph:

  The graph to analyze.

- ...:

  These dots are for future extensions and must be empty.

- directed:

  Logical, whether directed or undirected paths are to be considered.
  This is ignored for undirected graphs.

- unconnected:

  Logical, what to do if the graph is unconnected. If FALSE, the
  diameter is `Inf`, and `get_diameter()` and `farthest_vertices()`
  return no vertices. If TRUE, the diameters of the connected components
  will be calculated and the largest one will be returned.

- weights:

  Optional positive weight vector for calculating weighted distances. If
  the graph has a `weight` edge attribute, then this is used by default.
  Set this to `NA` to ignore the `weight` edge attribute.

## Value

A numeric constant for `diameter()`, a numeric vector for
`get_diameter()`. `farthest_vertices()` returns a list with two entries:

- `vertices`:

  The two vertices that are the farthest.

- `distance`:

  Their distance.

If no pair of vertices exists (the null graph, or a disconnected graph
with `unconnected = FALSE`), `vertices` is empty and `distance` equals
`diameter()` (`NaN` or `Inf`).

## Details

The diameter is calculated by using a breadth-first search like method.

`get_diameter()` returns a path with the actual diameter. If there are
many shortest paths of the length of the diameter, then it returns the
first one found.

`farthest_vertices()` returns two vertex IDs, the vertices which are
connected by the diameter path.

## Related documentation in the C library

[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)

## See also

[`distances()`](https://r.igraph.org/reference/distances.md)

Other paths:
[`all_simple_paths()`](https://r.igraph.org/reference/all_simple_paths.md),
[`distance_table()`](https://r.igraph.org/reference/distances.md),
[`eccentricity()`](https://r.igraph.org/reference/eccentricity.md),
[`graph_center()`](https://r.igraph.org/reference/graph_center.md),
[`radius()`](https://r.igraph.org/reference/radius.md)

## Author

Gabor Csardi <csardi.gabor@gmail.com>

## Examples

``` r

g <- make_ring(10)
g2 <- delete_edges(g, c(1, 2, 1, 10))
diameter(g2, unconnected = TRUE)
#> [1] 7
diameter(g2, unconnected = FALSE)
#> [1] Inf

## Weighted diameter
set.seed(1)
g <- make_ring(10)
E(g)$weight <- sample(seq_len(ecount(g)))
diameter(g)
#> [1] 27
get_diameter(g)
#> ── <vertex sequence> 5/10 · from d33ddd4 ───────────────────────────────────────
#> [1]  1 10  9  8  7
diameter(g, weights = NA)
#> [1] 5
get_diameter(g, weights = NA)
#> ── <vertex sequence> 6/10 · from d33ddd4 ───────────────────────────────────────
#> [1] 1 2 3 4 5 6
```

# Isomorphism tests that also return a mapping

These functions decide whether two graphs are isomorphic, or whether one
graph is isomorphic to a subgraph of another, like
[`isomorphic()`](https://r.igraph.org/reference/isomorphic.md) and
[`subgraph_isomorphic()`](https://r.igraph.org/reference/subgraph_isomorphic.md)
do. Unlike those, they return a list that also contains a mapping
between the vertices of the two graphs, if one exists.

- `graph.isomorphic.vf2()` decides isomorphism with the VF2 algorithm.
  It supports vertex and edge colors.

- `graph.isomorphic.bliss()` decides isomorphism with the BLISS
  algorithm. It supports vertex colors.

- `graph.subisomorphic.vf2()` decides whether `graph2` is isomorphic to
  a subgraph of `graph1`, with the VF2 algorithm. It supports vertex and
  edge colors.

- `graph.subisomorphic.lad()` decides whether `pattern` is isomorphic to
  a subgraph of `target`, with the LAD algorithm. It can restrict the
  vertices each `pattern` vertex may be matched to, search for induced
  subgraphs, and return all mappings instead of one.

Note the order of the graphs: `graph.subisomorphic.vf2()` takes the
larger graph first, `graph.subisomorphic.lad()` the smaller one.

The VF2 functions support only simple graphs. Graphs with self-loops are
rejected with an error. For performance reasons, multi-edges are not
checked for. It is your responsibility to ensure that neither graph has
multi-edges, otherwise the results may be incorrect. Use
[`any_multiple()`](https://r.igraph.org/reference/which_multiple.md) to
test for them.

To use VF2 on graphs with multi-edges or self-loops, convert both graphs
with
[`simplify_and_colorize()`](https://r.igraph.org/reference/simplify.md)
first. This stores the edge and self-loop multiplicities in the `color`
edge and vertex attributes, which VF2 uses by default. All existing
attributes, including colors, are discarded. In subgraph searches,
multiplicities must then match exactly: for example, a single edge in
`graph2` does not match a double edge in `graph1`.

To count or list all mappings, use
[`count_isomorphisms()`](https://r.igraph.org/reference/count_isomorphisms.md),
[`isomorphisms()`](https://r.igraph.org/reference/isomorphisms.md),
[`count_subgraph_isomorphisms()`](https://r.igraph.org/reference/count_subgraph_isomorphisms.md)
and
[`subgraph_isomorphisms()`](https://r.igraph.org/reference/subgraph_isomorphisms.md).

## Usage

``` r
graph.subisomorphic.lad(
  pattern,
  target,
  ...,
  domains = NULL,
  induced = FALSE,
  map = TRUE,
  all.maps = FALSE,
  time.limit = Inf
)

graph.isomorphic.bliss(
  graph1,
  graph2,
  ...,
  colors1 = NULL,
  colors2 = NULL,
  sh = c("fm", "f", "fs", "fl", "flm", "fsm")
)

graph.isomorphic.vf2(
  graph1,
  graph2,
  ...,
  vertex.color1 = NULL,
  vertex.color2 = NULL,
  edge.color1 = NULL,
  edge.color2 = NULL
)

graph.subisomorphic.vf2(
  graph1,
  graph2,
  ...,
  vertex.color1 = NULL,
  vertex.color2 = NULL,
  edge.color1 = NULL,
  edge.color2 = NULL
)
```

## Arguments

- pattern:

  The smaller graph, which is searched for in `target`.

- target:

  The larger graph.

- ...:

  These dots are for future extensions and must be empty.

- domains:

  Matching restrictions, or `NULL` for none. A list of `target` vertex
  sets, given as numeric vertex IDs or vertex names. It has one element
  for each vertex of `pattern`, which gives the `target` vertices it may
  be matched to.

- induced:

  Logical scalar, whether to search for an induced subgraph.

- map:

  Logical scalar, whether to return one mapping in `map`.

- all.maps:

  Logical scalar, whether to return all mappings in `maps`.

- time.limit:

  CPU time limit for the LAD search, in seconds. `Inf` (the default)
  means no limit.

- graph1, graph2:

  The two graphs. For `graph.subisomorphic.vf2()`, `graph1` is the
  larger graph and `graph2` the smaller one, which is searched for in
  `graph1`.

- colors1, colors2:

  Optional vectors giving the vertex colors of `graph1` and `graph2`.
  They are used in the same way as `vertex.color1` and `vertex.color2`.

- sh:

  Character constant, the heuristic to use in the BLISS algorithm, for
  both graphs. See the `sh` argument of
  [`canonical_permutation()`](https://r.igraph.org/reference/canonical_permutation.md)
  for the possible values.

- vertex.color1, vertex.color2:

  Optional vectors giving the vertex colors of `graph1` and `graph2`,
  for colored graph isomorphism. Colors can be numbers, strings or
  factors; only equal colors match, and factors are compared by their
  labels. If the argument is omitted, the “color” vertex attribute of
  the graph is used, if there is one. Supply `NULL` explicitly for both
  to ignore vertex colors.

- edge.color1, edge.color2:

  Optional vectors giving the edge colors of `graph1` and `graph2`, for
  edge-colored graph isomorphism. Colors can be numbers, strings or
  factors; only equal colors match, and factors are compared by their
  labels. If the argument is omitted, the “color” edge attribute of the
  graph is used, if there is one. Supply `NULL` explicitly for both to
  ignore edge colors.

## Value

A named list. For `graph.isomorphic.vf2()`, `graph.isomorphic.bliss()`
and `graph.subisomorphic.vf2()`, it has the following elements:

- iso:

  Logical scalar, the result of the test.

- map12:

  Numeric vector with one element for each vertex of `graph1`, giving
  the ID of the `graph2` vertex it is mapped to. For
  `graph.subisomorphic.vf2()`, vertices of `graph1` that are not part of
  the subgraph are mapped to zero. An empty vector if `iso` is `FALSE`.

- map21:

  Numeric vector with one element for each vertex of `graph2`, giving
  the ID of the `graph1` vertex it is mapped to. An empty vector if
  `iso` is `FALSE`.

`graph.isomorphic.bliss()` also returns `info1` and `info2`, statistics
about the BLISS computation for the two graphs, as described for
[`canonical_permutation()`](https://r.igraph.org/reference/canonical_permutation.md).

For `graph.subisomorphic.lad()`, it has the following elements:

- iso:

  Logical scalar, the result of the test.

- map:

  If `map` is `TRUE`, a numeric vector with one element for each vertex
  of `pattern`, giving the ID of the `target` vertex it is mapped to. It
  is named by the names of the `target` vertices if `target` has vertex
  names and the `add.vertex.names` option is `TRUE`, see
  [`igraph_options()`](https://r.igraph.org/reference/igraph_options.md).
  An empty vector if `iso` is `FALSE`, and `NULL` if `map` is `FALSE`.

- maps:

  If `all.maps` is `TRUE`, a list of all mappings, each a vertex
  sequence of `target`, in the order of the `pattern` vertices. `NULL`
  if `all.maps` is `FALSE`.

## Related documentation in the C library

[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`isomorphic_bliss()`](https://igraph.org/c/html/1.0.1/igraph-Isomorphism.html#igraph_isomorphic_bliss),
[`isomorphic_vf2()`](https://igraph.org/c/html/1.0.1/igraph-Isomorphism.html#igraph_isomorphic_vf2),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount),
[`subisomorphic_vf2()`](https://igraph.org/c/html/1.0.1/igraph-Isomorphism.html#igraph_subisomorphic_vf2)

## References

LP Cordella, P Foggia, C Sansone, and M Vento: An improved algorithm for
matching large graphs, *Proc. of the 3rd IAPR TC-15 Workshop on
Graph-based Representations in Pattern Recognition*, 149–159, 2001.

LP Cordella, P Foggia, C Sansone, and M Vento: A (sub)graph isomorphism
algorithm for matching large graphs, *IEEE Transactions on Pattern
Analysis and Machine Intelligence* 26(10):1367–1372, 2004.
[doi:10.1109/TPAMI.2004.75](https://doi.org/10.1109/TPAMI.2004.75)

Tommi Junttila and Petteri Kaski: Engineering an Efficient Canonical
Labeling Tool for Large and Sparse Graphs, *Proceedings of the Ninth
Workshop on Algorithm Engineering and Experiments and the Fourth
Workshop on Analytic Algorithms and Combinatorics.* 2007.
[doi:10.1137/1.9781611972870.13](https://doi.org/10.1137/1.9781611972870.13)

C. Solnon: AllDifferent-based Filtering for Subgraph Isomorphism,
*Artificial Intelligence* 174(12-13):850–864, 2010.
[doi:10.1016/j.artint.2010.05.002](https://doi.org/10.1016/j.artint.2010.05.002)

## See also

Other graph isomorphism:
[`canonical_permutation()`](https://r.igraph.org/reference/canonical_permutation.md),
[`count_isomorphisms()`](https://r.igraph.org/reference/count_isomorphisms.md),
[`count_subgraph_isomorphisms()`](https://r.igraph.org/reference/count_subgraph_isomorphisms.md),
[`graph_from_isomorphism_class()`](https://r.igraph.org/reference/graph_from_isomorphism_class.md),
[`isomorphic()`](https://r.igraph.org/reference/isomorphic.md),
[`isomorphism_class()`](https://r.igraph.org/reference/isomorphism_class.md),
[`isomorphisms()`](https://r.igraph.org/reference/isomorphisms.md),
[`subgraph_isomorphic()`](https://r.igraph.org/reference/subgraph_isomorphic.md),
[`subgraph_isomorphisms()`](https://r.igraph.org/reference/subgraph_isomorphisms.md)

## Examples

``` r
# Isomorphism, with a mapping
g1 <- make_ring(5)
g2 <- permute(g1, c(3, 1, 5, 2, 4))
res <- graph.isomorphic.vf2(g1, g2)
res
#> $iso
#> [1] TRUE
#> 
#> $map12
#> [1] 1 3 4 2 5
#> 
#> $map21
#> [1] 1 4 2 3 5
#> 
# map12 maps g1 to g2: permuting g1 by it gives the same edges as g2
g1_mapped <- permute(g1, res$map12)
all(as_adjacency_matrix(g1_mapped, sparse = FALSE) ==
  as_adjacency_matrix(g2, sparse = FALSE))
#> [1] TRUE

graph.isomorphic.bliss(g1, g2)[c("iso", "map12", "map21")]
#> $iso
#> [1] TRUE
#> 
#> $map12
#> [1] 1 5 2 4 3
#> 
#> $map21
#> [1] 1 3 5 4 2
#> 

# Subgraph isomorphism: find a 4-cycle in a 3 x 3 grid
pattern <- make_ring(4)
target <- make_lattice(c(3, 3))
graph.subisomorphic.vf2(target, pattern)
#> $iso
#> [1] TRUE
#> 
#> $map12
#> [1] 1 2 0 4 3 0 0 0 0
#> 
#> $map21
#> [1] 1 2 5 4
#> 
res <- graph.subisomorphic.lad(pattern, target)
res$map
#> [1] 1 4 5 2

# All mappings, restricted to those that map pattern vertex 1 to vertex 5
domains <- c(list(5), rep(list(V(target)), 3))
graph.subisomorphic.lad(pattern, target, domains = domains, all.maps = TRUE)$maps
#> [[1]]
#> ── <vertex sequence> 4/9 · from 4b7d678 ────────────────────────────────────────
#> [1] 5 8 9 6
#> 
#> [[2]]
#> ── <vertex sequence> 4/9 · from 4b7d678 ────────────────────────────────────────
#> [1] 5 8 7 4
#> 
#> [[3]]
#> ── <vertex sequence> 4/9 · from 4b7d678 ────────────────────────────────────────
#> [1] 5 2 1 4
#> 
#> [[4]]
#> ── <vertex sequence> 4/9 · from 4b7d678 ────────────────────────────────────────
#> [1] 5 2 3 6
#> 
#> [[5]]
#> ── <vertex sequence> 4/9 · from 4b7d678 ────────────────────────────────────────
#> [1] 5 6 3 2
#> 
#> [[6]]
#> ── <vertex sequence> 4/9 · from 4b7d678 ────────────────────────────────────────
#> [1] 5 6 9 8
#> 
#> [[7]]
#> ── <vertex sequence> 4/9 · from 4b7d678 ────────────────────────────────────────
#> [1] 5 4 1 2
#> 
#> [[8]]
#> ── <vertex sequence> 4/9 · from 4b7d678 ────────────────────────────────────────
#> [1] 5 4 7 8
#> 
```

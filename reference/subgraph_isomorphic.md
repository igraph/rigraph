# Decide if a graph is subgraph isomorphic to another one

Decide if a graph is subgraph isomorphic to another one

## Usage

``` r
subgraph_isomorphic(
  pattern,
  target,
  algorithm = c("auto", "lad", "vf2"),
  ...,
  method = deprecated()
)

is_subgraph_isomorphic_to(
  pattern,
  target,
  algorithm = c("auto", "lad", "vf2"),
  ...,
  method = deprecated()
)
```

## Arguments

- pattern:

  The smaller graph, it might be directed or undirected. Undirected
  graphs are treated as directed graphs with mutual edges.

- target:

  The bigger graph, it might be directed or undirected. Undirected
  graphs are treated as directed graphs with mutual edges.

- algorithm:

  The method to use. Possible values: ‘auto’, ‘lad’, ‘vf2’. See their
  details below.

- ...:

  Additional arguments, passed to the various methods.

- method:

  **\[deprecated\]** Use `algorithm` instead.

## Value

Logical scalar, `TRUE` if the `pattern` is isomorphic to a (possibly
induced) subgraph of `target`.
[`graph.subisomorphic.lad()`](https://r.igraph.org/reference/isomorphism_mapping.md)
and
[`graph.subisomorphic.vf2()`](https://r.igraph.org/reference/isomorphism_mapping.md)
also return one mapping between the vertices of `pattern` and `target`,
and
[`subgraph_isomorphisms()`](https://r.igraph.org/reference/subgraph_isomorphisms.md)
returns all of them.

## ‘auto’ method

This method currently selects ‘lad’, always, as it seems to be superior
on most graphs.

## ‘lad’ method

This is the LAD algorithm by Solnon, see the reference below. It has the
following extra arguments:

- domains:

  Matching restrictions. It must be a list of `target` vertex sets,
  given as numeric vertex IDs or symbolic vertex names. The length of
  the list must be `vcount(pattern)` and for each vertex in `pattern` it
  gives the allowed matching vertices in `target`. Defaults to `NULL`.

- induced:

  Logical scalar, whether to search for an induced subgraph. It is
  `FALSE` by default.

- time.limit:

  The processor time limit for the computation, in seconds. It defaults
  to `Inf`, which means no limit.

## ‘vf2’ method

This method uses the VF2 algorithm by Cordella, Foggia et al., see
references below.

Both graphs must be simple. Graphs with self-loops are rejected with an
error. For performance reasons, multi-edges are not checked for. It is
your responsibility to ensure that neither graph has multi-edges,
otherwise the results may be incorrect. Use
[`any_multiple()`](https://r.igraph.org/reference/which_multiple.md) to
test for them.

To use VF2 on graphs with multi-edges or self-loops, convert both graphs
with
[`simplify_and_colorize()`](https://r.igraph.org/reference/simplify.md)
first. This stores the edge and self-loop multiplicities in the `color`
edge and vertex attributes, which VF2 uses by default. All existing
attributes, including colors, are discarded. In subgraph searches,
multiplicities must then match exactly: for example, a single edge in
`pattern` does not match a double edge in `target`.

VF2 supports vertex and edge colors, and has the following extra
arguments:

- vertex.color1, vertex.color2:

  Optional vectors giving the colors of the vertices for colored graph
  isomorphism. Colors can be numbers, strings or factors; only equal
  colors match, and factors are compared by their labels. If they are
  not given, but the graph has a “color” vertex attribute, then it will
  be used. If you want to ignore these attributes, then supply `NULL`
  for both of these arguments. See also examples below.

- edge.color1, edge.color2:

  Optional vectors giving the colors of the edges for edge-colored
  (sub)graph isomorphism. Colors can be numbers, strings or factors;
  only equal colors match, and factors are compared by their labels. If
  they are not given, but the graph has a “color” edge attribute, then
  it will be used. If you want to ignore these attributes, then supply
  `NULL` for both of these arguments.

`vertex.color1` and `edge.color1` belong to `target`, and
`vertex.color2` and `edge.color2` to `pattern`.

## Related documentation in the C library

[`subisomorphic_vf2()`](https://igraph.org/c/html/1.0.1/igraph-Isomorphism.html#igraph_subisomorphic_vf2),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)

## References

LP Cordella, P Foggia, C Sansone, and M Vento: An improved algorithm for
matching large graphs, *Proc. of the 3rd IAPR TC-15 Workshop on
Graph-based Representations in Pattern Recognition*, 149–159, 2001.

LP Cordella, P Foggia, C Sansone, and M Vento: A (sub)graph isomorphism
algorithm for matching large graphs, *IEEE Transactions on Pattern
Analysis and Machine Intelligence* 26(10):1367–1372, 2004.
[doi:10.1109/TPAMI.2004.75](https://doi.org/10.1109/TPAMI.2004.75)

C. Solnon: AllDifferent-based Filtering for Subgraph Isomorphism,
*Artificial Intelligence* 174(12-13):850–864, 2010.
[doi:10.1016/j.artint.2010.05.002](https://doi.org/10.1016/j.artint.2010.05.002)

## See also

Other graph isomorphism:
[`canonical_permutation()`](https://r.igraph.org/reference/canonical_permutation.md),
[`count_isomorphisms()`](https://r.igraph.org/reference/count_isomorphisms.md),
[`count_subgraph_isomorphisms()`](https://r.igraph.org/reference/count_subgraph_isomorphisms.md),
[`graph.subisomorphic.lad()`](https://r.igraph.org/reference/isomorphism_mapping.md),
[`graph_from_isomorphism_class()`](https://r.igraph.org/reference/graph_from_isomorphism_class.md),
[`isomorphic()`](https://r.igraph.org/reference/isomorphic.md),
[`isomorphism_class()`](https://r.igraph.org/reference/isomorphism_class.md),
[`isomorphisms()`](https://r.igraph.org/reference/isomorphisms.md),
[`subgraph_isomorphisms()`](https://r.igraph.org/reference/subgraph_isomorphisms.md)

## Examples

``` r
# A LAD example
pattern <- make_graph(
  ~ 1:2:3:4:5,
  1 - 2:5, 2 - 1:5:3, 3 - 2:4, 4 - 3:5, 5 - 4:2:1
)
target <- make_graph(
  ~ 1:2:3:4:5:6:7:8:9,
  1 - 2:5:7, 2 - 1:5:3, 3 - 2:4, 4 - 3:5:6:8:9,
  5 - 1:2:4:6:7, 6 - 7:5:4:9, 7 - 1:5:6,
  8 - 4:9, 9 - 6:4:8
)
domains <- list(
  `1` = c(1, 3, 9), `2` = c(5, 6, 7, 8), `3` = c(2, 4, 6, 7, 8, 9),
  `4` = c(1, 3, 9), `5` = c(2, 4, 8, 9)
)
subgraph_isomorphisms(pattern, target)
#> [[1]]
#> ── <vertex sequence> 5/9 · named · from 3781751 ────────────────────────────────
#> [1] 2 1 7 6 5
#> 
#> [[2]]
#> ── <vertex sequence> 5/9 · named · from 3781751 ────────────────────────────────
#> [1] 1 2 3 4 5
#> 
#> [[3]]
#> ── <vertex sequence> 5/9 · named · from 3781751 ────────────────────────────────
#> [1] 6 4 3 2 5
#> 
#> [[4]]
#> ── <vertex sequence> 5/9 · named · from 3781751 ────────────────────────────────
#> [1] 8 4 5 6 9
#> 
#> [[5]]
#> ── <vertex sequence> 5/9 · named · from 3781751 ────────────────────────────────
#> [1] 5 4 8 9 6
#> 
#> [[6]]
#> ── <vertex sequence> 5/9 · named · from 3781751 ────────────────────────────────
#> [1] 9 4 5 7 6
#> 
#> [[7]]
#> ── <vertex sequence> 5/9 · named · from 3781751 ────────────────────────────────
#> [1] 1 5 4 6 7
#> 
#> [[8]]
#> ── <vertex sequence> 5/9 · named · from 3781751 ────────────────────────────────
#> [1] 1 5 4 3 2
#> 
#> [[9]]
#> ── <vertex sequence> 5/9 · named · from 3781751 ────────────────────────────────
#> [1] 4 5 1 7 6
#> 
#> [[10]]
#> ── <vertex sequence> 5/9 · named · from 3781751 ────────────────────────────────
#> [1] 7 5 4 9 6
#> 
#> [[11]]
#> ── <vertex sequence> 5/9 · named · from 3781751 ────────────────────────────────
#> [1] 6 5 2 3 4
#> 
#> [[12]]
#> ── <vertex sequence> 5/9 · named · from 3781751 ────────────────────────────────
#> [1] 6 5 2 1 7
#> 
#> [[13]]
#> ── <vertex sequence> 5/9 · named · from 3781751 ────────────────────────────────
#> [1] 2 5 6 7 1
#> 
#> [[14]]
#> ── <vertex sequence> 5/9 · named · from 3781751 ────────────────────────────────
#> [1] 9 6 7 5 4
#> 
#> [[15]]
#> ── <vertex sequence> 5/9 · named · from 3781751 ────────────────────────────────
#> [1] 5 6 9 8 4
#> 
#> [[16]]
#> ── <vertex sequence> 5/9 · named · from 3781751 ────────────────────────────────
#> [1] 4 6 7 1 5
#> 
#> [[17]]
#> ── <vertex sequence> 5/9 · named · from 3781751 ────────────────────────────────
#> [1] 7 6 9 4 5
#> 
#> [[18]]
#> ── <vertex sequence> 5/9 · named · from 3781751 ────────────────────────────────
#> [1] 1 7 6 4 5
#> 
#> [[19]]
#> ── <vertex sequence> 5/9 · named · from 3781751 ────────────────────────────────
#> [1] 6 7 1 2 5
#> 
#> [[20]]
#> ── <vertex sequence> 5/9 · named · from 3781751 ────────────────────────────────
#> [1] 8 9 6 5 4
#> 
subgraph_isomorphisms(pattern, target, induced = TRUE)
#> [[1]]
#> ── <vertex sequence> 5/9 · named · from 3781751 ────────────────────────────────
#> [1] 1 2 3 4 5
#> 
#> [[2]]
#> ── <vertex sequence> 5/9 · named · from 3781751 ────────────────────────────────
#> [1] 6 4 3 2 5
#> 
#> [[3]]
#> ── <vertex sequence> 5/9 · named · from 3781751 ────────────────────────────────
#> [1] 6 5 2 3 4
#> 
#> [[4]]
#> ── <vertex sequence> 5/9 · named · from 3781751 ────────────────────────────────
#> [1] 1 5 4 3 2
#> 
subgraph_isomorphisms(pattern, target, domains = domains)
#> [[1]]
#> ── <vertex sequence> 5/9 · named · from 3781751 ────────────────────────────────
#> [1] 1 5 4 3 2
#> 

# Directed LAD example
pattern <- make_graph(~ 1:2:3, 1 -+ 2:3)
dring <- make_ring(10, directed = TRUE)
subgraph_isomorphic(pattern, dring)
#> [1] FALSE
```

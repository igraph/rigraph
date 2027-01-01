# Count the number of isomorphic mappings between two graphs

Count the number of isomorphic mappings between two graphs

## Usage

``` r
count_isomorphisms(
  graph1,
  graph2,
  algorithm = "vf2",
  ...,
  method = deprecated()
)
```

## Arguments

- graph1:

  The first graph. Must be simple.

- graph2:

  The second graph. Must be simple.

- algorithm:

  Currently only ‘vf2’ is supported, see
  [`isomorphic()`](https://r.igraph.org/reference/isomorphic.md) for
  details about it and extra arguments.

- ...:

  Passed to the individual methods.

- method:

  **\[deprecated\]** Use `algorithm` instead.

## Value

Number of isomorphic mappings between the two graphs.

## Details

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
attributes, including colors, are discarded.

## Related documentation in the C library

[`count_isomorphisms_vf2()`](https://igraph.org/c/html/1.0.1/igraph-Isomorphism.html#igraph_count_isomorphisms_vf2),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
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

## See also

Other graph isomorphism:
[`canonical_permutation()`](https://r.igraph.org/reference/canonical_permutation.md),
[`count_subgraph_isomorphisms()`](https://r.igraph.org/reference/count_subgraph_isomorphisms.md),
[`graph.subisomorphic.lad()`](https://r.igraph.org/reference/isomorphism_mapping.md),
[`graph_from_isomorphism_class()`](https://r.igraph.org/reference/graph_from_isomorphism_class.md),
[`isomorphic()`](https://r.igraph.org/reference/isomorphic.md),
[`isomorphism_class()`](https://r.igraph.org/reference/isomorphism_class.md),
[`isomorphisms()`](https://r.igraph.org/reference/isomorphisms.md),
[`subgraph_isomorphic()`](https://r.igraph.org/reference/subgraph_isomorphic.md),
[`subgraph_isomorphisms()`](https://r.igraph.org/reference/subgraph_isomorphisms.md)

## Examples

``` r
# colored graph isomorphism
g1 <- make_ring(10)
g2 <- make_ring(10)
isomorphic(g1, g2)
#> [1] TRUE

V(g1)$color <- rep(1:2, length = vcount(g1))
V(g2)$color <- rep(2:1, length = vcount(g2))
# consider colors by default
count_isomorphisms(g1, g2)
#> [1] 10
# ignore colors
count_isomorphisms(g1, g2,
  vertex.color1 = NULL,
  vertex.color2 = NULL
)
#> [1] 20
```

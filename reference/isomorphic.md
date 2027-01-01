# Decide if two graphs are isomorphic

Decide if two graphs are isomorphic

## Usage

``` r
isomorphic(
  graph1,
  graph2,
  algorithm = c("auto", "direct", "vf2", "bliss"),
  ...,
  method = deprecated()
)

is_isomorphic_to(
  graph1,
  graph2,
  algorithm = c("auto", "direct", "vf2", "bliss"),
  ...,
  method = deprecated()
)
```

## Arguments

- graph1:

  The first graph.

- graph2:

  The second graph.

- algorithm:

  The method to use. Possible values: ‘auto’, ‘direct’, ‘vf2’, ‘bliss’.
  See their details below.

- ...:

  Additional arguments, passed to the various methods.

- method:

  **\[deprecated\]** Use `algorithm` instead.

## Value

Logical scalar, `TRUE` if the graphs are isomorphic.
[`graph.isomorphic.vf2()`](https://r.igraph.org/reference/isomorphism_mapping.md)
and
[`graph.isomorphic.bliss()`](https://r.igraph.org/reference/isomorphism_mapping.md)
also return one mapping between the vertices of the two graphs, and
[`isomorphisms()`](https://r.igraph.org/reference/isomorphisms.md)
returns all of them.

## ‘auto’ method

It tries to select the appropriate method based on the two graphs. This
is the algorithm it uses:

1.  If the two graphs do not agree on their order and size (i.e. number
    of vertices and edges), then return `FALSE`.

2.  If the graphs have three or four vertices, then the ‘direct’ method
    is used.

3.  If the graphs are directed, then the ‘vf2’ method is used.

4.  Otherwise the ‘bliss’ method is used.

## ‘direct’ method

This method only works on graphs with three or four vertices, and it is
based on a pre-calculated and stored table. It does not have any extra
arguments.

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
attributes, including colors, are discarded. Alternatively, use the
‘auto’ method, which supports multi-edges and self-loops, but ignores
colors.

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

## ‘bliss’ method

Uses the BLISS algorithm by Junttila and Kaski, and it works for
undirected graphs. For both graphs the
[`canonical_permutation()`](https://r.igraph.org/reference/canonical_permutation.md)
and then the [`permute()`](https://r.igraph.org/reference/permute.md)
function is called to transfer them into canonical form; finally the
canonical forms are compared. Extra arguments:

- sh:

  Character constant, the heuristics to use in the BLISS algorithm for
  `graph1` and `graph2`. See the `sh` argument of
  [`canonical_permutation()`](https://r.igraph.org/reference/canonical_permutation.md)
  for possible values.

`sh` defaults to ‘fm’.

## Related documentation in the C library

[`isomorphic()`](https://igraph.org/c/html/1.0.1/igraph-Isomorphism.html#igraph_isomorphic),
[`isomorphic_bliss()`](https://igraph.org/c/html/1.0.1/igraph-Isomorphism.html#igraph_isomorphic_bliss),
[`isomorphic_vf2()`](https://igraph.org/c/html/1.0.1/igraph-Isomorphism.html#igraph_isomorphic_vf2),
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

Tommi Junttila and Petteri Kaski: Engineering an Efficient Canonical
Labeling Tool for Large and Sparse Graphs, *Proceedings of the Ninth
Workshop on Algorithm Engineering and Experiments and the Fourth
Workshop on Analytic Algorithms and Combinatorics.* 2007.
[doi:10.1137/1.9781611972870.13](https://doi.org/10.1137/1.9781611972870.13)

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
[`count_isomorphisms()`](https://r.igraph.org/reference/count_isomorphisms.md),
[`count_subgraph_isomorphisms()`](https://r.igraph.org/reference/count_subgraph_isomorphisms.md),
[`graph.subisomorphic.lad()`](https://r.igraph.org/reference/isomorphism_mapping.md),
[`graph_from_isomorphism_class()`](https://r.igraph.org/reference/graph_from_isomorphism_class.md),
[`isomorphism_class()`](https://r.igraph.org/reference/isomorphism_class.md),
[`isomorphisms()`](https://r.igraph.org/reference/isomorphisms.md),
[`subgraph_isomorphic()`](https://r.igraph.org/reference/subgraph_isomorphic.md),
[`subgraph_isomorphisms()`](https://r.igraph.org/reference/subgraph_isomorphisms.md)

## Examples

``` r
# create some non-isomorphic graphs
g1 <- graph_from_isomorphism_class(3, 10, directed = TRUE)
g2 <- graph_from_isomorphism_class(3, 11, directed = TRUE)
isomorphic(g1, g2)
#> [1] FALSE

# create two isomorphic graphs, by permuting the vertices of the first
g1 <- sample_pa(30, m = 2, directed = FALSE)
g2 <- permute(g1, sample(vcount(g1)))
# should be TRUE
isomorphic(g1, g2)
#> [1] TRUE
isomorphic(g1, g2, algorithm = "bliss")
#> [1] TRUE
isomorphic(g1, g2, algorithm = "vf2")
#> [1] TRUE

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

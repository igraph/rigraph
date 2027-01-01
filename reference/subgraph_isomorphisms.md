# All isomorphic mappings between a graph and subgraphs of another graph

All isomorphic mappings between a graph and subgraphs of another graph

## Usage

``` r
subgraph_isomorphisms(
  pattern,
  target,
  algorithm = c("lad", "vf2"),
  ...,
  callback = NULL,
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

- callback:

  Optional callback function to call for each subisomorphism found. If
  provided, the function should accept two arguments: `map12` (integer
  vector mapping vertex IDs from pattern to target, 1-based indexing)
  and `map21` (integer vector mapping vertex IDs from target to pattern,
  1-based indexing, with 0 for target vertices outside the mapped
  subgraph). The function should return `FALSE` to continue the search
  or `TRUE` to stop it. If `NULL` (the default), all subisomorphisms are
  collected and returned as a list. Only supported for
  `algorithm = "vf2"`.

  **Important limitation:** Callback functions must NOT call any igraph
  functions (including simple queries like
  [`vcount()`](https://r.igraph.org/reference/gorder.md) or
  [`ecount()`](https://r.igraph.org/reference/gsize.md)). Doing so will
  cause R to crash due to reentrancy issues. Extract any needed graph
  information before calling the function with a callback, or use
  collector mode (the default) and process results afterward.

- method:

  **\[deprecated\]** Use `algorithm` instead.

## Value

If `callback` is `NULL`, returns a list of vertex sequences,
corresponding to all mappings from the pattern graph to the target
graph: the `i`-th element of each is the vertex of `target` that vertex
`i` of `pattern` maps to, the same mapping as `map12` in the callback.
If `callback` is provided, returns `NULL` invisibly.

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

[`get_subisomorphisms_vf2_callback()`](https://igraph.org/c/html/1.0.1/igraph-Isomorphism.html#igraph_get_subisomorphisms_vf2_callback),
[`get_subisomorphisms_vf2()`](https://igraph.org/c/html/1.0.1/igraph-Isomorphism.html#igraph_get_subisomorphisms_vf2),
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
[`subgraph_isomorphic()`](https://r.igraph.org/reference/subgraph_isomorphic.md)

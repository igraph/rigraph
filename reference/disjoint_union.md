# Disjoint union of graphs

The union of two or more graphs are created. The graphs are assumed to
have disjoint vertex sets.

## Usage

``` r
disjoint_union(..., graph_attr_combine = NULL)

x %du% y
```

## Arguments

- ...:

  Graph objects or lists of graph objects.

- graph_attr_combine:

  Specification for combining shared graph attributes. The default
  `NULL` uses the `graph_attr_combine` igraph option (`"rename"` unless
  changed via
  [`igraph_options()`](https://r.igraph.org/reference/igraph_options.md)),
  which preserves the historical behaviour of appending `_1`, `_2`, ...
  suffixes to clashing attribute names. See
  [igraph-attribute-combination](https://r.igraph.org/reference/igraph-attribute-combination.md)
  for the available combiners.

- x, y:

  Graph objects.

## Value

A new graph object.

## Details

`disjoint_union()` creates a union of two or more disjoint graphs. Thus
first the vertices in the second, third, etc. graphs are relabeled to
have completely disjoint graphs. Then a simple union is created. This
function can also be used via the `%du%` operator.

`disjoint_union()` handles graph, vertex and edge attributes. In
particular, it merges vertex and edge attributes using the
[`vctrs::vec_c()`](https://vctrs.r-lib.org/reference/vec_c.html)
function. For graphs that lack some vertex/edge attribute, the
corresponding values in the new graph are set to a missing value (`NA`
for scalar attributes, `NULL` for list attributes). Graph attributes are
combined according to `graph_attr_combine`; by default any name clash is
resolved by adding suffixes (`_1`, `_2`, ...). See
[igraph-attribute-combination](https://r.igraph.org/reference/igraph-attribute-combination.md)
for the available combiners.

Note that if both graphs have vertex names (i.e. a `name` vertex
attribute), then the concatenated vertex names might be non-unique in
the result. A warning is given if this happens.

An error is generated if some input graphs are directed and others are
undirected.

## Related documentation in the C library

[`disjoint_union_many()`](https://igraph.org/c/html/1.0.1/igraph-Operators.html#igraph_disjoint_union_many),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)

## See also

Other functions for manipulating graph structure:
[`+.igraph()`](https://r.igraph.org/reference/plus-.igraph.md),
[`add_edges()`](https://r.igraph.org/reference/add_edges.md),
[`add_vertices()`](https://r.igraph.org/reference/add_vertices.md),
[`complementer()`](https://r.igraph.org/reference/complementer.md),
[`compose()`](https://r.igraph.org/reference/compose.md),
[`connect()`](https://r.igraph.org/reference/ego.md),
[`contract()`](https://r.igraph.org/reference/contract.md),
[`delete_edges()`](https://r.igraph.org/reference/delete_edges.md),
[`delete_vertices()`](https://r.igraph.org/reference/delete_vertices.md),
[`difference()`](https://r.igraph.org/reference/difference.md),
[`difference.igraph()`](https://r.igraph.org/reference/difference.igraph.md),
[`edge()`](https://r.igraph.org/reference/edge.md),
[`igraph-minus`](https://r.igraph.org/reference/igraph-minus.md),
[`intersection()`](https://r.igraph.org/reference/intersection.md),
[`intersection.igraph()`](https://r.igraph.org/reference/intersection.igraph.md),
[`path()`](https://r.igraph.org/reference/path.md),
[`permute()`](https://r.igraph.org/reference/permute.md),
[`rep.igraph()`](https://r.igraph.org/reference/rep.igraph.md),
[`reverse_edges()`](https://r.igraph.org/reference/reverse_edges.md),
[`simplify()`](https://r.igraph.org/reference/simplify.md),
[`transitive_closure()`](https://r.igraph.org/reference/transitive_closure.md),
[`union()`](https://r.igraph.org/reference/union.md),
[`union.igraph()`](https://r.igraph.org/reference/union.igraph.md),
[`vertex()`](https://r.igraph.org/reference/vertex.md)

## Author

Gabor Csardi <csardi.gabor@gmail.com>

## Examples

``` r

## A star and a ring
g1 <- make_star(10, mode = "undirected")
V(g1)$name <- letters[1:10]
g2 <- make_ring(10)
V(g2)$name <- letters[11:20]
print_all(g1 %du% g2)
#> ── <igraph> ───────────────────────────────────────────────────────── 84f8bd4 ──
#> ℹ undirected · named
#> ℹ 20 vertices · 19 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → graph:  name_1 <chr>, name_2 <chr>, mode <chr>, center <dbl>, mutual <lgl>, circular <lgl>
#> → vertex: name <chr>
#> 
#> ── Edges (vertex names) ────────────────────────────────────────────────────────
#>  [1] a ─ b  a ─ c  a ─ d  a ─ e  a ─ f  a ─ g  a ─ h  a ─ i  a ─ j  k ─ l 
#> [11] l ─ m  m ─ n  n ─ o  o ─ p  p ─ q  q ─ r  r ─ s  s ─ t  k ─ t 
```

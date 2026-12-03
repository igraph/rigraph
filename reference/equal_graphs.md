# Decide if two graphs are equal as labelled graphs

**\[experimental\]**

Two graphs are equal as labelled graphs if they have the same
directedness, the same vertices and the same edges.
[`identical_graphs()`](https://r.igraph.org/reference/identical_graphs.md)
and `equal_graphs()` relate to each other like
[`identical()`](https://rdrr.io/r/base/identical.html) and
[`all.equal()`](https://rdrr.io/pkg/Matrix/man/all.equal-methods.html)
in base R: `equal_graphs()` is the looser check. Unlike
[`identical_graphs()`](https://r.igraph.org/reference/identical_graphs.md),
the order in which edges are stored does not matter, and neither does
the order of the vertices when they are matched by name. Unlike
[`isomorphic()`](https://r.igraph.org/reference/isomorphic.md), vertices
are not relabelled.

## Usage

``` r
equal_graphs(g1, g2, ..., use_names = TRUE, vertex_attrs = NULL)
```

## Arguments

- g1, g2:

  The two graphs.

- ...:

  These dots are for future extensions and must be empty.

- use_names:

  Logical scalar, whether to identify vertices by their names if both
  graphs have a `name` vertex attribute.

- vertex_attrs:

  Character vector of vertex attribute names to compare, or `NULL` to
  compare none. Every attribute must exist in both graphs. Including
  `"name"` is only meaningful with `use_names = FALSE`, otherwise names
  match by construction.

## Value

A logical scalar, `TRUE` if the two graphs are equal.

## Details

Vertices can be identified by their ID or by their name, and `use_names`
controls which one is used. If `use_names` is `TRUE` and both graphs
have a `name` vertex attribute, a vertex of `g1` corresponds to the
vertex with the same name in `g2`, wherever it is stored. Vertex names
must be unique in both graphs in this case. Otherwise, the \\i\\-th
vertex of `g1` corresponds to the \\i\\-th vertex of `g2`.

Two graphs have the same edges if every edge occurs equally often in
both. The order of the edges does not matter, and neither does the order
of the two endpoints of an undirected edge.

Vertex attributes listed in `vertex_attrs` must also be identical, after
matching up the vertices. They are compared exactly, with
[`identical()`](https://rdrr.io/r/base/identical.html), so for example
the integer `1L` and the double `1` are different values. Graph and edge
attributes are never compared, and neither are vertex attributes other
than those in `vertex_attrs`.

The three ways of comparing graphs answer different questions:

- [`identical_graphs()`](https://r.igraph.org/reference/identical_graphs.md):
  do the two objects store exactly the same data, in the same order?
  This is mostly useful in tests, or before transferring edge attributes
  from one graph to the other by position.

- `equal_graphs()`: do the same vertices have the same connections?

- [`isomorphic()`](https://r.igraph.org/reference/isomorphic.md): is
  there any way to relabel the vertices of one graph so that it becomes
  the same as the other?

Each check is stricter than the next one: graphs that are identical,
attributes included, are always equal, and graphs that are equal are
always isomorphic, but not the other way round.

## Related documentation in the C library

[`is_same_graph()`](https://igraph.org/c/html/0.10.17/igraph-Basic.html#igraph_is_same_graph),
[`permute_vertices()`](https://igraph.org/c/html/0.10.17/igraph-Isomorphism.html#igraph_permute_vertices),
[`vcount()`](https://igraph.org/c/html/0.10.17/igraph-Basic.html#igraph_vcount)

## See also

[`identical_graphs()`](https://r.igraph.org/reference/identical_graphs.md)
for comparing the internal representation,
[`isomorphic()`](https://r.igraph.org/reference/isomorphic.md) for
comparing graphs up to relabelling of the vertices.

## Examples

``` r
# 1-2, 3-2 and 2-3, 1-2 only differ in the order of the edges and of
# their endpoints, so they are equal.
g1 <- make_graph(c(1, 2, 3, 2), directed = FALSE)
g2 <- make_graph(c(2, 3, 1, 2), directed = FALSE)
identical_graphs(g1, g2)
#> [1] FALSE
equal_graphs(g1, g2)
#> [1] TRUE

# 1-3, 2-3 is isomorphic to them, but not equal:
# it contains the edge 1-3, which g1 does not.
g3 <- make_graph(c(1, 3, 2, 3), directed = FALSE)
equal_graphs(g1, g3)
#> [1] FALSE
isomorphic(g1, g3)
#> [1] TRUE

# After bringing both graphs into canonical form,
# equal_graphs() tests for isomorphism.
# For named graphs, use `use_names = FALSE`:
# matching vertices by name would undo the reordering.
canon <- function(g) permute(g, canonical_permutation(g)$labeling)
equal_graphs(canon(g1), canon(g3))
#> [1] TRUE

# Named vertices stored in a different order
edges <- data.frame(from = c("a", "b"), to = c("b", "c"))
g4 <- graph_from_data_frame(edges, vertices = c("a", "b", "c"))
g5 <- graph_from_data_frame(edges, vertices = c("c", "b", "a"))
identical_graphs(g4, g5)
#> [1] FALSE
equal_graphs(g4, g5)
#> [1] TRUE
equal_graphs(g4, g5, use_names = FALSE)
#> [1] FALSE

# Vertex-coloured graphs: same edges, different colours
star <- make_star(4, mode = "undirected")
c1 <- set_vertex_attr(star, "color", value = c(1, 2, 2, 2))
c2 <- set_vertex_attr(star, "color", value = c(1, 3, 3, 3))
equal_graphs(c1, c2)
#> [1] TRUE
equal_graphs(c1, c2, vertex_attrs = "color")
#> [1] FALSE
```

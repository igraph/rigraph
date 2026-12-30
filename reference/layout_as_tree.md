# The Reingold-Tilford graph layout algorithm

A tree-like layout, it is perfect for trees, acceptable for graphs with
not too many cycles.

## Usage

``` r
layout_as_tree(
  graph,
  ...,
  root = numeric(),
  circular = FALSE,
  rootlevel = numeric(),
  mode = c("out", "in", "all"),
  flip_y = TRUE
)
```

## Arguments

- graph:

  The input graph.

- ...:

  These dots are for future extensions and must be empty.

- root:

  The index of the root vertex or root vertices. If this is a non-empty
  vector then the supplied vertex IDs are used as the roots of the trees
  (or a single tree if the graph is connected). The roots should be
  chosen so that every vertex is reachable from one of them; in an
  undirected graph, give one root per component. If it is an empty
  vector, then the roots are selected automatically. With `mode = "all"`
  or an undirected graph, one root is chosen from each component.
  Otherwise one root is chosen from each strongly connected component
  that has no incoming edges (no outgoing edges for `mode = "in"`).
  Among the candidates, a vertex with the lowest eccentricity is
  preferred in graphs with fewer than 500 vertices, and a vertex with
  the highest degree in larger graphs, both computed according to
  `mode`. This heuristic may change in future versions; give `root`
  explicitly for a stable layout.

- circular:

  Logical, whether to plot the tree in a circular fashion. Defaults to
  `FALSE`, so the tree branches are going bottom-up (or top-down, see
  the `flip_y` argument.

- rootlevel:

  This argument can be useful when drawing forests which are not trees
  (i.e. they are unconnected and have tree components). It specifies the
  level of the root vertices for every tree in the forest. A root with
  level `k` is placed `k` levels further from the root side of the
  layout than a root with level zero. It is ignored if it is empty or if
  `root` has fewer than two elements (with a warning when `root` is
  empty and `rootlevel` is not); otherwise it must have the same length
  as `root` and must not contain negative values.

- mode:

  Specifies which edges to consider when building the tree. If it is
  ‘out’, then only the outgoing, if it is ‘in’, then only the incoming
  edges of a parent are considered. If it is ‘all’ then all edges are
  used (this was the behavior in igraph 0.5 and before). This parameter
  also influences how the root vertices are calculated, if they are not
  given. See the `root` parameter.

- flip_y:

  Logical, whether to flip the ‘y’ coordinates. The default is flipping
  because that puts the root vertex on the top.

## Value

A numeric matrix with two columns, and one row for each vertex.

## Details

Arranges the nodes in a tree where the given node is used as the root.
The tree is directed downwards and the parents are centered above its
children. For the exact algorithm, the reference below.

If the given graph is not a tree, a breadth-first search is executed
first to obtain a possible spanning tree.

## Related documentation in the C library

[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount)

## References

Reingold, E and Tilford, J (1981). Tidier drawing of trees. *IEEE Trans.
on Softw. Eng.*, SE-7(2):223–228.

## See also

[`as_tree()`](https://r.igraph.org/reference/layout_spec.md) to build a
lazy layout specification for
[`add_layout_()`](https://r.igraph.org/reference/add_layout_.md).

Other graph layouts:
[`add_layout_()`](https://r.igraph.org/reference/add_layout_.md),
[`component_wise()`](https://r.igraph.org/reference/component_wise.md),
[`layout_()`](https://r.igraph.org/reference/layout_.md),
[`layout_as_bipartite()`](https://r.igraph.org/reference/layout_as_bipartite.md),
[`layout_as_star()`](https://r.igraph.org/reference/layout_as_star.md),
[`layout_in_circle()`](https://r.igraph.org/reference/layout_in_circle.md),
[`layout_nicely()`](https://r.igraph.org/reference/layout_nicely.md),
[`layout_on_grid()`](https://r.igraph.org/reference/layout_on_grid.md),
[`layout_on_sphere()`](https://r.igraph.org/reference/layout_on_sphere.md),
[`layout_randomly()`](https://r.igraph.org/reference/layout_randomly.md),
[`layout_with_dh()`](https://r.igraph.org/reference/layout_with_dh.md),
[`layout_with_fr()`](https://r.igraph.org/reference/layout_with_fr.md),
[`layout_with_gem()`](https://r.igraph.org/reference/layout_with_gem.md),
[`layout_with_graphopt()`](https://r.igraph.org/reference/layout_with_graphopt.md),
[`layout_with_kk()`](https://r.igraph.org/reference/layout_with_kk.md),
[`layout_with_lgl()`](https://r.igraph.org/reference/layout_with_lgl.md),
[`layout_with_mds()`](https://r.igraph.org/reference/layout_with_mds.md),
[`layout_with_sugiyama()`](https://r.igraph.org/reference/layout_with_sugiyama.md),
[`merge_coords()`](https://r.igraph.org/reference/merge_coords.md),
[`norm_coords()`](https://r.igraph.org/reference/norm_coords.md),
[`normalize()`](https://r.igraph.org/reference/normalize.md)

## Author

Tamas Nepusz <ntamas@gmail.com> and Gabor Csardi
<csardi.gabor@gmail.com>

## Examples

``` r

tree <- make_tree(20, 3, mode = "out")
plot(tree, layout = layout_as_tree)

plot(tree, layout = layout_as_tree(tree, flip_y = FALSE))

plot(tree, layout = layout_as_tree(tree, circular = TRUE))


tree2 <- make_tree(10, 3, mode = "out") + make_tree(10, 2, mode = "out")
plot(tree2, layout = layout_as_tree)

plot(tree2, layout = layout_as_tree(tree2,
  root = c(1, 11),
  rootlevel = c(2, 1)
))
```

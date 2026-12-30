# Large Graph Layout

A layout generator for larger graphs.

## Usage

``` r
layout_with_lgl(
  graph,
  ...,
  max_iter = 150,
  maxdelta = NULL,
  area = NULL,
  coolexp = 1.5,
  repulserad = NULL,
  cellsize = NULL,
  root = NULL
)
```

## Arguments

- graph:

  The input graph.

- ...:

  These dots are for future extensions and must be empty.

- max_iter:

  The maximum number of iterations in each step (150). The running time
  is roughly proportional to this value.

- maxdelta:

  The maximum distance a vertex may move in the first iteration of each
  step. The limit then decreases towards zero, at a rate set by
  `coolexp`. The default `NULL` uses `2 * sqrt(area / vcount(graph))`,
  twice the equilibrium edge length. Much larger values tend to produce
  tangled layouts.

- area:

  The nominal area of the layout, which sets its scale. Vertices may be
  placed outside of this area. The default `NULL` uses the square of the
  number of vertices.

- coolexp:

  The cooling exponent (1.5). Must be positive.

- repulserad:

  The repulsion between two vertices drops to zero at a distance equal
  to the cube root of this value. The default `NULL` uses the `area`
  times the number of vertices. This parameter usually has little
  effect, as `cellsize` limits the repulsion to much shorter distances.

- cellsize:

  The side length of the cells of the grid that is used to speed up the
  calculation of the repulsion. Vertices repel each other only if they
  are closer than this. The default `NULL` uses
  `1.5 * sqrt(area / vcount(graph))`, 1.5 times the equilibrium edge
  length. Values up to about twice as large can improve the layout of
  trees, but increase the running time.

- root:

  The ID of the vertex from which the layout is built up. The default
  `NULL` selects a random vertex.

## Value

A numeric matrix with two columns and as many rows as vertices.

## Details

`layout_with_lgl()` is a force-directed layout, similar to the layout
generator of the Large Graph Layout software
(<https://lgl.sourceforge.net/>). It works best for large sparse graphs
with a tree-like or spatial structure, such as trees, meshes, road
networks and power grids. For dense graphs, and for graphs with many
high-degree vertices,
[`layout_with_fr()`](https://r.igraph.org/reference/layout_with_fr.md)
or
[`layout_with_drl()`](https://r.igraph.org/reference/layout_with_drl.md)
may give better results.

The graph must be connected. Use
[`layout_components()`](https://r.igraph.org/reference/merge_coords.md)
to lay out the components of a disconnected graph separately.

The layout is built in steps, starting from the `root` vertex. Its
neighbors are added in the first step, its second neighbors in the
second step, and so on. In each step, the positions of all vertices
placed so far are refined.

The order in which vertices are added is determined by a spanning tree
of the graph. The original LGL algorithm uses a minimum spanning tree,
computed from edge weights. This function does not use weights, and uses
a breadth-first search tree starting from the `root` vertex instead.

The scale of the layout is set by the equilibrium edge length \\k =
\sqrt{A / n}\\, where \\A\\ is the `area` and \\n\\ is the number of
vertices. This is the distance of two connected vertices when no other
forces act on them. The defaults of `maxdelta`, `repulserad` and
`cellsize` are calculated from the `area`, so changing only the `area`
rescales the layout.

## Related documentation in the C library

[`layout_lgl()`](https://igraph.org/c/html/1.0.1/igraph-Layout.html#igraph_layout_lgl),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount)

## References

A. T. Adai, S. V. Date, S. Wieland, and E. M. Marcotte: LGL: Creating a
Map of Protein Function with an Algorithm for Visualizing Very Large
Biological Networks. *Journal of Molecular Biology* 340(1), 179–190
(2004).
[doi:10.1016/j.jmb.2004.04.047](https://doi.org/10.1016/j.jmb.2004.04.047)

## See also

[`with_lgl()`](https://r.igraph.org/reference/layout_spec.md) to build a
lazy layout specification for
[`add_layout_()`](https://r.igraph.org/reference/add_layout_.md).

Other graph layouts:
[`add_layout_()`](https://r.igraph.org/reference/add_layout_.md),
[`component_wise()`](https://r.igraph.org/reference/component_wise.md),
[`layout_()`](https://r.igraph.org/reference/layout_.md),
[`layout_as_bipartite()`](https://r.igraph.org/reference/layout_as_bipartite.md),
[`layout_as_star()`](https://r.igraph.org/reference/layout_as_star.md),
[`layout_as_tree()`](https://r.igraph.org/reference/layout_as_tree.md),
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
[`layout_with_mds()`](https://r.igraph.org/reference/layout_with_mds.md),
[`layout_with_sugiyama()`](https://r.igraph.org/reference/layout_with_sugiyama.md),
[`merge_coords()`](https://r.igraph.org/reference/merge_coords.md),
[`norm_coords()`](https://r.igraph.org/reference/norm_coords.md),
[`normalize()`](https://r.igraph.org/reference/normalize.md)

## Author

Gabor Csardi <csardi.gabor@gmail.com>

## Examples

``` r
# A road-like network: a square grid with a quarter of its edges removed
set.seed(42)
g <- make_lattice(c(30, 30))
g <- delete_edges(g, sample(ecount(g), ecount(g) / 4))
g <- largest_component(g)
plot(g, layout = layout_with_lgl(g), vertex.size = 1, vertex.label = NA)


# A large random tree
g <- sample_tree(1000)
plot(g, layout = layout_with_lgl(g), vertex.size = 1, vertex.label = NA)
```

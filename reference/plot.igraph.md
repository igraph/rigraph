# Plotting of graphs

`plot.igraph()` is able to plot graphs to any R device. It is the
non-interactive companion of the
[`tkplot()`](https://r.igraph.org/reference/tkplot.md) function.

## Usage

``` r
# S3 method for class 'igraph'
plot(
  x,
  axes = FALSE,
  add = FALSE,
  xlim = NULL,
  ylim = NULL,
  mark.groups = list(),
  mark.shape = 0.5,
  mark.col = NULL,
  mark.border = NULL,
  mark.expand = 15,
  mark.lwd = 1,
  loop.size = 1,
  legend = TRUE,
  ...
)
```

## Arguments

- x:

  The graph to plot.

- axes:

  Logical, whether to plot axes, defaults to FALSE.

- add:

  Logical, whether to add the plot to the current device, or delete the
  device's current contents first.

- xlim:

  The limits for the horizontal axis, it is unlikely that you want to
  modify this.

- ylim:

  The limits for the vertical axis, it is unlikely that you want to
  modify this.

- mark.groups:

  A list of vertex ID vectors. It is interpreted as a set of vertex
  groups. Each vertex group is highlighted, by plotting a colored
  smoothed polygon around and “under” it. See the arguments below to
  control the look of the polygons.

- mark.shape:

  A numeric scalar or vector. Controls the smoothness of the vertex
  group marking polygons. This is basically the ‘shape’ parameter of the
  [`graphics::xspline()`](https://rdrr.io/r/graphics/xspline.html)
  function, its possible values are between -1 and 1. If it is a vector,
  then a different value is used for the different vertex groups.

- mark.col:

  A scalar or vector giving the colors of marking the polygons, in any
  format accepted by
  [`graphics::xspline()`](https://rdrr.io/r/graphics/xspline.html); e.g.
  numeric color IDs, symbolic color names, or colors in RGB. The default
  `NULL` uses semi-transparent rainbow colors.

- mark.border:

  A scalar or vector giving the colors of the borders of the vertex
  group marking polygons. If it is `NA`, then no border is drawn. The
  default `NULL` uses rainbow colors.

- mark.expand:

  A numeric scalar or vector, the size of the border around the marked
  vertex groups. It is in the same units as the vertex sizes. If a
  vector is given, then different values are used for the different
  vertex groups.

- mark.lwd:

  A numeric scalar or vector, the linewidth of the border around the
  marked vertex groups. If a vector is given, then different values are
  used for the different vertex groups.

- loop.size:

  A numeric scalar that allows the user to scale the loop edges of the
  network. The default loop size is 1. Larger values will produce larger
  loops.

- legend:

  Controls drawing of legends/colorbars for any aesthetics supplied via
  [`vertex_color_scale()`](https://r.igraph.org/reference/vertex_color_scale.md)
  and friends. The guide is drawn in the reserved outer margin on one
  side of the plot: `TRUE` (default) or `"right"` places it to the
  right, `"left"`/`"top"`/`"bottom"` on the corresponding side
  (`"top"`/`"bottom"` arrange entries horizontally); `FALSE` suppresses
  it. Has no effect when no scale is used, and with `add = TRUE`, where
  no region can be reserved for the guide.

- ...:

  Additional plotting parameters. See
  [igraph.plotting](https://r.igraph.org/reference/plot.common.md) for
  the complete list.

## Value

Returns `NULL`, invisibly.

## Details

One convenient way to plot graphs is to plot with
[`tkplot()`](https://r.igraph.org/reference/tkplot.md) first, handtune
the placement of the vertices, query the coordinates by the
[`tk_coords()`](https://r.igraph.org/reference/tkplot.md) function and
use them with [`plot()`](https://rdrr.io/r/graphics/plot.default.html)
to plot the graph to any R device.

## Related documentation in the C library

[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`incident()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_incident),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`is_loop()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_is_loop),
[`convex_hull_2d()`](https://igraph.org/c/html/1.0.1/igraph-Spatial.html#igraph_convex_hull_2d),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple)

## See also

[`layout()`](https://r.igraph.org/reference/layout_.md) for different
layouts,
[igraph.plotting](https://r.igraph.org/reference/plot.common.md) for the
detailed description of the plotting parameters and
[`tkplot()`](https://r.igraph.org/reference/tkplot.md) and
[`rglplot()`](https://r.igraph.org/reference/rglplot.md) for other graph
plotting functions.

Other plot: [`rglplot()`](https://r.igraph.org/reference/rglplot.md)

## Author

Gabor Csardi <csardi.gabor@gmail.com>

## Examples

``` r

g <- make_ring(10)
plot(g, layout = layout_with_kk, vertex.color = "green")

```

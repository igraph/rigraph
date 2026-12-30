# Plotting graphs

``` r

library(igraph)
#> 
#> Attaching package: 'igraph'
#> The following objects are masked from 'package:stats':
#> 
#>     decompose, spectrum
#> The following object is masked from 'package:base':
#> 
#>     union
```

`igraph` ships a native, dependency-light plotting engine built on base
R graphics. A single call to
[`plot()`](https://rdrr.io/r/graphics/plot.default.html) “just works”,
and every visual detail (vertex shapes, edge routing, colours, labels,
legends) is controllable through arguments to
[`plot()`](https://rdrr.io/r/graphics/plot.default.html) or through
vertex/edge/graph attributes.

This article is a complete tour of that engine: it walks through both
the long-standing features and the more recent additions (scales and
legends, label repelling and halos, richer edge styles, colour gradients
and transparency, and SVG export). Everything is shown at least once.

``` r

# A small attributed social network used throughout this article.
g <- make_graph(
  ~ Alice - Boris:Himari:Moshe, Himari - Alice:Nang:Moshe:Samira,
  Ibrahim - Nang:Moshe, Nang - Samira
)
V(g)$gender <- c("f", "m", "f", "m", "m", "f", "m")
E(g)$kind <- rep(c("friend", "colleague"), length.out = ecount(g))
```

## Quick start

The simplest possible call lays the graph out automatically and draws
it:

``` r

plot(g)
```

![](plotting_files/figure-html/unnamed-chunk-3-1.png)

There are two ways to control appearance:

- **As an argument to
  [`plot()`](https://rdrr.io/r/graphics/plot.default.html)**, prefixed
  with `vertex.` / `edge.` / (none for plot-level),
  e.g. `vertex.color = "tomato"`.
- **As a graph attribute**, e.g. `V(g)$color <- "tomato"`.

Arguments to [`plot()`](https://rdrr.io/r/graphics/plot.default.html)
take precedence over attributes, which in turn take precedence over
options and built-in defaults (see [Setting
defaults](#setting-defaults)). Keeping the styling in the
[`plot()`](https://rdrr.io/r/graphics/plot.default.html) call keeps the
visual representation separate from the graph data:

``` r

plot(
  g,
  vertex.color = ifelse(V(g)$gender == "m", "skyblue", "pink"),
  vertex.size = 30,
  edge.width = ifelse(E(g)$kind == "colleague", 3, 1)
)
```

![](plotting_files/figure-html/unnamed-chunk-4-1.png)

## Layouts

A graph is an abstract object; to draw it we first map vertices to
coordinates with a *layout algorithm*. All layout functions start with
`layout_`:

| Method name | Algorithm description |
|----|----|
| `layout_randomly` | Places vertices completely randomly |
| `layout_in_circle` | Deterministic; places vertices on a circle |
| `layout_on_sphere` | Deterministic; places vertices evenly on a sphere surface |
| `layout_with_drl` | DrL (Distributed Recursive Layout), for large graphs |
| `layout_with_fr` | Fruchterman–Reingold force-directed algorithm |
| `layout_with_kk` | Kamada–Kawai force-directed algorithm |
| `layout_with_lgl` | LGL (Large Graph Layout), for large graphs |
| `layout_as_tree` | Reingold–Tilford tree layout |
| `layout_nicely` | Picks a sensible algorithm automatically (the default) |

A layout function returns a matrix with one row per vertex. You can pass
either a precomputed matrix or the function itself:

``` r

lay <- layout_with_kk(g)
plot(g, layout = lay, main = "Kamada-Kawai layout")
```

![](plotting_files/figure-html/unnamed-chunk-5-1.png)

``` r

plot(g, layout = layout_in_circle, main = "Circular layout")
```

![](plotting_files/figure-html/unnamed-chunk-6-1.png)

By default coordinates are rescaled to fit a `[-1, 1]` square with
aspect ratio 1. Disable rescaling and set the limits/aspect/margins
yourself when you need the layout’s own coordinates:

``` r

plot(
  g,
  layout = lay,
  rescale = FALSE,
  xlim = range(lay[, 1]),
  ylim = range(lay[, 2]),
  asp = 1,
  margin = 0.1
)
```

![](plotting_files/figure-html/unnamed-chunk-7-1.png)

## Vertices

Vertex colour, size and frame are the basic knobs. `vertex.size2` sets
the second dimension for non-square shapes (e.g. rectangles).

``` r

plot(
  g,
  vertex.color = "gold",
  vertex.size = 35,
  vertex.frame.color = "grey30",
  vertex.frame.width = 2
)
```

![](plotting_files/figure-html/unnamed-chunk-8-1.png)

### Transparency

`vertex.alpha` (and `edge.alpha`, later) set opacity in `[0, 1]`, folded
into the fill colour:

``` r

plot(g, vertex.color = "purple", vertex.alpha = 0.4, vertex.size = 40)
```

![](plotting_files/figure-html/unnamed-chunk-9-1.png)

### Shape gallery

The built-in shapes are `circle`, `square`, `csquare` (centred square),
`rectangle`, `crectangle` (centred rectangle), `vrectangle` (vertical
rectangle), `none` (labels only), `pie`, `sphere`, and `raster`. Use
[`shapes()`](https://r.igraph.org/reference/shapes.md) to list
everything currently registered:

``` r

shapes()
#>  [1] "circle"     "crectangle" "csquare"    "none"       "pie"       
#>  [6] "raster"     "rectangle"  "sphere"     "square"     "vrectangle"
```

``` r

shp <- c(
  "circle", "square", "csquare", "rectangle",
  "crectangle", "vrectangle", "none", "pie", "sphere", "raster"
)
ring <- make_ring(length(shp))
plot(
  ring,
  vertex.shape = shp,
  vertex.label = shp,
  vertex.label.dist = 1.4,
  vertex.size = 26,
  vertex.size2 = 18,
  # pie data is only used by the "pie" shape
  vertex.pie = lapply(shp, function(s) if (s == "pie") c(2, 3, 1) else 0),
  vertex.pie.color = list(c("tomato", "gold", "skyblue"))
)
```

![](plotting_files/figure-html/unnamed-chunk-11-1.png)

The `pie` shape draws a small pie chart per vertex; its slices, colours,
shading angle, shading density and line type are controlled by
`vertex.pie`, `vertex.pie.color`, `vertex.pie.angle`,
`vertex.pie.density` and `vertex.pie.lty`. The `raster` shape draws an
image (defaulting to the igraph logo); supply your own with
`vertex.raster`.

### Relative sizing

By default `vertex.size` is in absolute units. Set
`vertex.size.scaling = TRUE` to size vertices relative to the plot
region, controlled by `relative.size`:

``` r

plot(
  make_star(8, mode = "in"),
  vertex.size.scaling = TRUE,
  vertex.relative.size = c(0.02, 0.06)
)
```

![](plotting_files/figure-html/unnamed-chunk-12-1.png)

## Vertex labels

Labels default to vertex names (or IDs). They are positioned at a
distance `label.dist` from the vertex, in the direction `label.degree`
(an angle in radians), and styled with the usual font controls.
`label.angle` rotates the text and `label.adj` fine-tunes its anchor.

``` r

plot(
  g,
  vertex.size = 30,
  vertex.label.color = "black",
  vertex.label.family = "sans",
  vertex.label.font = 2, # bold
  vertex.label.cex = 1.1,
  vertex.label.dist = 2.2,
  vertex.label.degree = -pi / 2 # place labels above the vertices
)
```

![](plotting_files/figure-html/unnamed-chunk-13-1.png)

`vertex.label.angle` rotates the label text (in degrees) and
`vertex.label.adj` adjusts its anchor, exactly like `srt` and `adj` in
[`graphics::text()`](https://rdrr.io/r/graphics/text.html):

``` r

plot(
  g,
  vertex.size = 36,
  vertex.label.angle = 30,
  vertex.label.adj = c(0.5, 0.5)
)
```

![](plotting_files/figure-html/unnamed-chunk-14-1.png)

### Avoiding overlaps with `label.repel`

On dense graphs labels collide. Set `vertex.label.repel = TRUE` to
iteratively nudge overlapping labels apart, drawing a thin leader line
from each moved label back to its vertex. Every iteration compares all
pairs of labels, so this is meant for up to a few hundred labels; on
larger graphs, label fewer vertices (see
[`label_top()`](#decluttering-with-label_top)):

``` r

gr <- make_full_graph(25)
V(gr)$name <- paste0("node-", seq_len(vcount(gr)))
plot(gr, vertex.size = 25, vertex.label.cex = 2, vertex.label.repel = TRUE)
```

![](plotting_files/figure-html/unnamed-chunk-15-1.png)

### Legibility with `label.halo`

`vertex.label.halo` draws a halo (outline) behind the label text so it
stays readable over edges and other vertices. `vertex.label.halo.width`
controls the outline thickness as a fraction of the label height. The
default `NA` draws no halo.

``` r

plot(
  g,
  vertex.size = 30,
  vertex.color = "steelblue",
  vertex.label.color = "white",
  vertex.label.halo = "black",
  vertex.label.halo.width = 0.3
)
```

![](plotting_files/figure-html/unnamed-chunk-16-1.png)

## Edges

Edges are styled with colour, width and line type, and (for directed
graphs) arrowheads. `edge.arrow.mode` chooses the arrow direction (`0`
none, `1` backward, `2` forward, `3` both, or the symbolic `"<"`, `">"`,
`"<>"`); it also accepts `"a:attr"` to read the mode from a vertex
attribute.

``` r

dg <- make_graph(~ A -+ B, B -+ C, C -+ A, A -+ D)
plot(
  dg,
  edge.color = "grey40",
  edge.width = 2,
  edge.lty = "dashed",
  edge.arrow.size = 0.8,
  edge.arrow.width = 1.2
)
```

![](plotting_files/figure-html/unnamed-chunk-17-1.png)

### Curved edges and multi-edge fans

`edge.curved` bends edges: `TRUE` means curvature 0.5, numeric values
set the amount (negative bends the other way). For graphs with parallel
edges,
[`curve_multiple()`](https://r.igraph.org/reference/curve_multiple.md)
fans them apart so they don’t overlap:

``` r

multi <- graph_from_edgelist(
  matrix(c(1, 2, 1, 2, 1, 2, 2, 3), ncol = 2, byrow = TRUE)
)
plot(multi, edge.curved = curve_multiple(multi), edge.arrow.size = 0.6)
```

![](plotting_files/figure-html/unnamed-chunk-18-1.png)

### Edge styles

The `edge.style` argument selects an edge-routing style:

- `"auto"` (default): straight, or an arc when `edge.curved` is non-zero
- `"straight"`: always straight
- `"arc"`: a curved arc whose height comes from `edge.curved`
- `"elbow"`: a two-corner orthogonal (right-angle) connector
- `"diagonal"`: a smooth S-curve with axis-aligned ends

The orthogonal and diagonal styles are well suited to tree- and
grid-like layouts:

``` r

tree <- make_tree(7, children = 2, mode = "out")
op <- par(mfrow = c(1, 3), mar = c(1, 1, 2, 1))
plot(tree, layout = layout_as_tree, edge.style = "arc", main = "arc")
plot(tree, layout = layout_as_tree, edge.style = "elbow", main = "elbow")
plot(tree, layout = layout_as_tree, edge.style = "diagonal", main = "diagonal")
```

![](plotting_files/figure-html/unnamed-chunk-19-1.png)

``` r

par(op)
```

### Transparency and colour gradients

`edge.alpha` sets edge opacity. `edge.gradient = TRUE` colours each edge
with a gradient running from the source vertex’s colour to the target’s,
a way to show direction without arrowheads:

``` r

ring_d <- make_ring(8, directed = TRUE)
V(ring_d)$color <- rainbow(vcount(ring_d))
plot(
  ring_d,
  layout = layout_in_circle,
  vertex.size = 18,
  edge.gradient = TRUE,
  edge.width = 4,
  edge.arrow.mode = 0
)
```

![](plotting_files/figure-html/unnamed-chunk-20-1.png)

``` r

plot(dg, edge.color = "navy", edge.alpha = 0.3, edge.width = 6)
```

![](plotting_files/figure-html/unnamed-chunk-21-1.png)

### Self-loops

Loops are drawn as small arcs. `edge.loop.angle` sets the direction of a
loop (in radians) and the plot-level `loop.size` scales them:

``` r

# the formula interface drops self-loops, so build the edge list directly
loops <- make_graph(c("A", "A", "A", "B", "B", "B"), directed = TRUE)
plot(
  loops,
  layout = matrix(c(-0.5, 0.5, 0, 0), ncol = 2),
  vertex.size = 36,
  edge.loop.angle = pi / 2,
  loop.size = 1.5,
  edge.arrow.size = 0.6,
  margin = 0.25
)
```

![](plotting_files/figure-html/unnamed-chunk-22-1.png)

When a single vertex carries *several* loops, igraph spreads them around
the vertex in a “flower-petal” arrangement so they don’t overlap:

``` r

# six self-loops on a single vertex
many <- make_graph(rep(1, 12), n = 1, directed = TRUE)
plot(many, vertex.size = 30, edge.arrow.size = 0.5, margin = 0.2)
```

![](plotting_files/figure-html/unnamed-chunk-23-1.png)

## Edge labels

Edge labels are added with `edge.label` and styled with the matching
`edge.label.*` controls, including a halo (`edge.label.halo`) just like
vertex labels. `edge.label.x` / `edge.label.y` override the automatic
placement.

``` r

plot(
  dg,
  edge.label = c("a", "b", "c", "d"),
  edge.label.color = "black",
  edge.label.cex = 1.2,
  edge.label.family = "sans",
  edge.label.halo = "yellow",
  edge.label.halo.width = 0.4,
  edge.arrow.size = 0.6
)
```

![](plotting_files/figure-html/unnamed-chunk-24-1.png)

## Colours and palettes

igraph provides perceptually sensible palettes:
[`categorical_pal()`](https://r.igraph.org/reference/categorical_pal.md)
for unordered categories,
[`sequential_pal()`](https://r.igraph.org/reference/sequential_pal.md)
for ordered magnitudes,
[`diverging_pal()`](https://r.igraph.org/reference/diverging_pal.md) for
signed data, and [`r_pal()`](https://r.igraph.org/reference/r_pal.md)
for R’s classic palette.

``` r

op <- par(mfrow = c(1, 4), mar = c(0, 1, 2, 1))
pie(rep(1, 8), col = categorical_pal(8), main = "categorical_pal(8)")
pie(rep(1, 9), col = sequential_pal(9), main = "sequential_pal(9)")
pie(rep(1, 9), col = diverging_pal(9), main = "diverging_pal(9)")
pie(rep(1, 8), col = r_pal(8), main = "r_pal(8)")
```

![](plotting_files/figure-html/unnamed-chunk-25-1.png)

``` r

par(op)
```

When a vertex/edge colour is given as a factor or integer, it indexes
into the active `palette`:

``` r

plot(
  g,
  vertex.color = as.factor(V(g)$gender),
  palette = categorical_pal(8),
  vertex.size = 30
)
```

![](plotting_files/figure-html/unnamed-chunk-26-1.png)

## Scales and legends

Passing a raw colour vector means igraph never learns what the colours
*mean*, so it cannot explain them. The scale helpers fix this: they map
a data column to an aesthetic **and record the mapping**, so
[`plot()`](https://rdrr.io/r/graphics/plot.default.html) can draw a
matching guide automatically. There is one helper per kind of aesthetic:

| Helper | Use with | Guide |
|----|----|----|
| [`vertex_color_scale()`](https://r.igraph.org/reference/vertex_color_scale.md) | `vertex.color` (and other `vertex.*` colours) | legend or colourbar |
| [`edge_color_scale()`](https://r.igraph.org/reference/vertex_color_scale.md) | `edge.color` | legend or colourbar |
| [`vertex_size_scale()`](https://r.igraph.org/reference/vertex_size_scale.md) | `vertex.size` | size legend |
| [`edge_width_scale()`](https://r.igraph.org/reference/vertex_size_scale.md) | `edge.width` | width legend |

A vertex scale only works with a `vertex.*` argument and an edge scale
only with an `edge.*` argument;
[`plot()`](https://rdrr.io/r/graphics/plot.default.html) tells you if
they are mixed up.

[`vertex_color_scale()`](https://r.igraph.org/reference/vertex_color_scale.md)
on a discrete variable produces a categorical legend:

``` r

plot(
  g,
  vertex.color = vertex_color_scale(V(g)$gender, name = "Gender"),
  vertex.size = 30
)
```

![](plotting_files/figure-html/unnamed-chunk-27-1.png)

On a numeric variable it produces a continuous **colourbar**:

``` r

plot(
  g,
  vertex.color = vertex_color_scale(degree(g), name = "Degree"),
  vertex.size = 30
)
```

![](plotting_files/figure-html/unnamed-chunk-28-1.png)

[`vertex_size_scale()`](https://r.igraph.org/reference/vertex_size_scale.md)
maps a numeric variable to a size range and draws a size legend. Its
`trans` argument transforms the data first, e.g. `"sqrt"` or `"log10"`
for skewed data such as degrees in a large network; the legend then uses
breaks that are evenly spaced on the transformed scale.

``` r

plot(
  g,
  vertex.size = vertex_size_scale(degree(g), range = c(10, 35), name = "Degree"),
  vertex.color = "lightgrey"
)
```

![](plotting_files/figure-html/unnamed-chunk-29-1.png)

The edge helpers work the same way:

``` r

E(g)$weight <- seq_len(ecount(g))
plot(
  g,
  vertex.size = 25,
  vertex.color = "lightgrey",
  edge.color = edge_color_scale(E(g)$kind, name = "Tie"),
  edge.width = edge_width_scale(E(g)$weight, range = c(1, 6), name = "Weight")
)
```

![](plotting_files/figure-html/unnamed-chunk-30-1.png)

The `legend` argument controls placement: `TRUE` (default, right side),
`"left"`, `"top"`, `"bottom"`, or `FALSE` to suppress the guide.
Multiple scales combine into one guide region:

``` r

plot(
  g,
  vertex.color = vertex_color_scale(V(g)$gender, name = "Gender"),
  vertex.size = vertex_size_scale(degree(g), range = c(12, 34), name = "Degree"),
  legend = "bottom"
)
```

![](plotting_files/figure-html/unnamed-chunk-31-1.png)

The guide takes its space from the current figure, so plots with legends
can be arranged with `par(mfrow = )` or
[`layout()`](https://r.igraph.org/reference/layout_.md) like any other
plot.

## Decluttering with `label_top()`

On large graphs, labelling every vertex is unreadable.
[`label_top()`](https://r.igraph.org/reference/label_top.md) keeps only
the highest-ranking labels by some metric and blanks the rest with `NA`
(which [`plot()`](https://rdrr.io/r/graphics/plot.default.html) omits):

``` r

big <- sample_gnp(40, 0.08)
plot(
  big,
  vertex.size = 6,
  vertex.label = label_top(degree(big), n = 5),
  vertex.label.dist = 1,
  vertex.label.color = "black"
)
```

![](plotting_files/figure-html/unnamed-chunk-32-1.png)

Use `prop` to keep a fraction instead of a count, and
`decreasing = FALSE` to keep the lowest:

``` r

plot(
  big,
  vertex.size = 6,
  vertex.label = label_top(degree(big), prop = 0.1, decreasing = FALSE),
  vertex.label.dist = 1,
  vertex.label.color = "black"
)
```

![](plotting_files/figure-html/unnamed-chunk-33-1.png)

To label everything above a fixed cutoff you don’t need the helper:
`ifelse(metric > cutoff, labels, NA)` works directly.

## Highlighting groups

`mark.groups` draws a smoothed, filled polygon “under” a set of
vertices. The fill, border, smoothness, padding and border width are set
by `mark.col`, `mark.border`, `mark.shape`, `mark.expand` and
`mark.lwd`:

``` r

plot(
  g,
  vertex.size = 25,
  mark.groups = list(c("Alice", "Himari", "Moshe"), c("Nang", "Samira")),
  mark.col = c("#ffd9d9", "#d9ecff"),
  mark.border = c("tomato", "steelblue"),
  mark.shape = 1 / 2,
  mark.expand = 20,
  mark.lwd = 2
)
```

![](plotting_files/figure-html/unnamed-chunk-34-1.png)

## Annotations and frame

Plot-level titles and axes follow base graphics conventions: `main`,
`sub`, `xlab`, `ylab`, `axes` and `frame.plot`.

``` r

plot(
  g,
  vertex.size = 25,
  main = "Friendship network",
  sub = "an igraph example",
  xlab = "x",
  ylab = "y",
  axes = TRUE,
  frame.plot = TRUE
)
```

![](plotting_files/figure-html/unnamed-chunk-35-1.png)

## Custom vertex shapes

You can register your own shape with
[`add_shape()`](https://r.igraph.org/reference/shapes.md). A shape is
defined by a *clip* function (where edges stop) and a *plot* function
(how the vertex is drawn); `shape_noclip` and `shape_noplot` are no-op
building blocks, and `shapes("circle")$clip` reuses an existing clipper.
The plot function receives the coordinates and `params`, a function to
look up plotting parameters; it may also take `v`, the vertex being
drawn when vertices are drawn one at a time.

``` r

mytriangle <- function(coords, v = NULL, params) {
  vertex.color <- params("vertex", "color")
  if (length(vertex.color) != 1 && !is.null(v)) {
    vertex.color <- vertex.color[v]
  }
  vertex.size <- params("vertex", "size")
  if (length(vertex.size) != 1 && !is.null(v)) {
    vertex.size <- vertex.size[v]
  }
  # When all vertices share a shape, the plot function is called once for the
  # whole layout (with v = NULL), so recycle scalars to one value per row.
  vertex.size <- rep(vertex.size, length.out = nrow(coords))
  symbols(
    x = coords[, 1], y = coords[, 2], bg = vertex.color,
    stars = cbind(vertex.size, vertex.size, vertex.size),
    add = TRUE, inches = FALSE
  )
}

add_shape("triangle", clip = shapes("circle")$clip, plot = mytriangle)

plot(
  g,
  vertex.shape = "triangle",
  vertex.color = "seagreen",
  vertex.size = 40
)
```

![](plotting_files/figure-html/unnamed-chunk-36-1.png)

`shape_noclip` (edges run all the way to the centre) and `shape_noplot`
(draw nothing) are the no-op building blocks; registering a shape from
them gives an “invisible” vertex that still carries a label:

``` r

add_shape("blank", clip = shape_noclip, plot = shape_noplot)
plot(g, vertex.shape = "blank", vertex.label.dist = 0)
```

![](plotting_files/figure-html/unnamed-chunk-37-1.png)

## Setting defaults

[`igraph_options()`](https://r.igraph.org/reference/igraph_options.md)
sets defaults for every subsequent plot, and
[`igraph_opt()`](https://r.igraph.org/reference/igraph_opt.md) reads one
back. Plotting options use the same `vertex.` / `edge.` prefixes:

``` r

old <- igraph_options(
  vertex.color = "orange",
  vertex.size = 30,
  edge.color = "grey70"
)
plot(g)
```

![](plotting_files/figure-html/unnamed-chunk-38-1.png)

``` r

igraph_opt("vertex.color") # read one option back
#> [1] "orange"
igraph_options(old) # restore
```

The full precedence order, from highest to lowest, is:

1.  an explicit argument to
    [`plot()`](https://rdrr.io/r/graphics/plot.default.html),
2.  a vertex/edge/graph attribute,
3.  an
    [`igraph_options()`](https://r.igraph.org/reference/igraph_options.md)
    setting,
4.  the built-in default.

Setting `igraph_options(annotate.plot = TRUE)` makes
[`plot()`](https://rdrr.io/r/graphics/plot.default.html) annotate the
figure with the graph’s name and its vertex/edge counts by default.

## SVG export with tooltips

[`as_svg()`](https://r.igraph.org/reference/as_svg.md) renders a graph
to a standalone SVG. Beyond crisp vector output, it tags each vertex and
edge with element IDs and a `<title>`, so the SVG has hover tooltips
with **no JavaScript dependency**. It takes the same plotting parameters
as [`plot()`](https://rdrr.io/r/graphics/plot.default.html), scale
legends, line types and label fonts included. The `tooltips` argument
picks which vertex attribute to use for the titles (defaulting to the
vertex name), and `file` writes the SVG to a file.

``` r

tmp <- tempfile(fileext = ".svg")
svg <- as_svg(g, file = tmp, width = 6, height = 6, tooltips = "gender")
substr(svg, 1, 60)
#> [1] "<svg xmlns='http://www.w3.org/2000/svg' width='432' height='"
```

Each vertex becomes `<g id="vertex-N"><title>...</title>...</g>` and
each edge a matching group, so downstream tools (or a browser) can offer
hover and click interactions. Embedded directly into this page, hovering
a vertex shows its tooltip:

``` r

cat(as_svg(
  g,
  vertex.size = 30,
  vertex.color = vertex_color_scale(V(g)$gender, name = "Gender"),
  width = 6,
  height = 6,
  tooltips = "gender"
))
```

![](data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSI0MzIiIGhlaWdodD0iNDMyIiB2aWV3Ym94PSIwIDAgNDMyIDQzMiI+PHJlY3Qgd2lkdGg9IjEwMCUiIGhlaWdodD0iMTAwJSIgZmlsbD0id2hpdGUiIC8+PGcgaWQ9ImVkZ2UtMSIgY2xhc3M9ImlncmFwaC1lZGdlIj48bGluZSB4MT0iMTY2LjIwIiB5MT0iMTg3LjExIiB4Mj0iMTAwLjc2IiB5Mj0iMTcxLjAxIiBzdHJva2U9IiNBOUE5QTkiIHN0cm9rZS1vcGFjaXR5PSIxIiBzdHJva2Utd2lkdGg9IjEuMDAiIGZpbGw9Im5vbmUiPjwvbGluZT48L2c+PGcgaWQ9ImVkZ2UtMiIgY2xhc3M9ImlncmFwaC1lZGdlIj48bGluZSB4MT0iMTk1Ljk2IiB5MT0iMTgzLjA3IiB4Mj0iMjQzLjI2IiB5Mj0iMTU2LjU2IiBzdHJva2U9IiNBOUE5QTkiIHN0cm9rZS1vcGFjaXR5PSIxIiBzdHJva2Utd2lkdGg9IjEuMDAiIGZpbGw9Im5vbmUiPjwvbGluZT48L2c+PGcgaWQ9ImVkZ2UtMyIgY2xhc3M9ImlncmFwaC1lZGdlIj48bGluZSB4MT0iMTkwLjMwIiB5MT0iMjA0Ljc0IiB4Mj0iMjI0Ljg1IiB5Mj0iMjYxLjI1IiBzdHJva2U9IiNBOUE5QTkiIHN0cm9rZS1vcGFjaXR5PSIxIiBzdHJva2Utd2lkdGg9IjEuMDAiIGZpbGw9Im5vbmUiPjwvbGluZT48L2c+PGcgaWQ9ImVkZ2UtNCIgY2xhc3M9ImlncmFwaC1lZGdlIj48bGluZSB4MT0iMjU0LjMyIiB5MT0iMTY0LjUzIiB4Mj0iMjM2LjI5IiB5Mj0iMjU5LjE3IiBzdHJva2U9IiNBOUE5QTkiIHN0cm9rZS1vcGFjaXR5PSIxIiBzdHJva2Utd2lkdGg9IjEuMDAiIGZpbGw9Im5vbmUiPjwvbGluZT48L2c+PGcgaWQ9ImVkZ2UtNSIgY2xhc3M9ImlncmFwaC1lZGdlIj48bGluZSB4MT0iMjY1LjYzIiB5MT0iMTYyLjUyIiB4Mj0iMjg3LjkxIiB5Mj0iMTk5Ljc1IiBzdHJva2U9IiNBOUE5QTkiIHN0cm9rZS1vcGFjaXR5PSIxIiBzdHJva2Utd2lkdGg9IjEuMDAiIGZpbGw9Im5vbmUiPjwvbGluZT48L2c+PGcgaWQ9ImVkZ2UtNiIgY2xhc3M9ImlncmFwaC1lZGdlIj48bGluZSB4MT0iMjY4LjE3IiB5MT0iMTM2LjcwIiB4Mj0iMjg5LjQ5IiB5Mj0iMTEzLjE1IiBzdHJva2U9IiNBOUE5QTkiIHN0cm9rZS1vcGFjaXR5PSIxIiBzdHJva2Utd2lkdGg9IjEuMDAiIGZpbGw9Im5vbmUiPjwvbGluZT48L2c+PGcgaWQ9ImVkZ2UtNyIgY2xhc3M9ImlncmFwaC1lZGdlIj48bGluZSB4MT0iMjQ0Ljc3IiB5MT0iMjg2LjM2IiB4Mj0iMjYzLjc5IiB5Mj0iMzA1LjA5IiBzdHJva2U9IiNBOUE5QTkiIHN0cm9rZS1vcGFjaXR5PSIxIiBzdHJva2Utd2lkdGg9IjEuMDAiIGZpbGw9Im5vbmUiPjwvbGluZT48L2c+PGcgaWQ9ImVkZ2UtOCIgY2xhc3M9ImlncmFwaC1lZGdlIj48bGluZSB4MT0iMjk2Ljc5IiB5MT0iMTk3LjQ3IiB4Mj0iMjk5LjczIiB5Mj0iMTE3LjMxIiBzdHJva2U9IiNBOUE5QTkiIHN0cm9rZS1vcGFjaXR5PSIxIiBzdHJva2Utd2lkdGg9IjEuMDAiIGZpbGw9Im5vbmUiPjwvbGluZT48L2c+PGcgaWQ9ImVkZ2UtOSIgY2xhc3M9ImlncmFwaC1lZGdlIj48bGluZSB4MT0iMjkyLjk4IiB5MT0iMjI5LjQzIiB4Mj0iMjc4LjUwIiB5Mj0iMzAwLjYwIiBzdHJva2U9IiNBOUE5QTkiIHN0cm9rZS1vcGFjaXR5PSIxIiBzdHJva2Utd2lkdGg9IjEuMDAiIGZpbGw9Im5vbmUiPjwvbGluZT48L2c+PGcgaWQ9InZlcnRleC0xIiBjbGFzcz0iaWdyYXBoLXZlcnRleCI+PHRpdGxlPgpmCjwvdGl0bGU+CjxjaXJjbGUgY3g9IjE4MS44OCIgY3k9IjE5MC45NyIgcj0iMTYuMTQiIGZpbGw9IiNFNjlGMDAiIGZpbGwtb3BhY2l0eT0iMSIgc3Ryb2tlPSIjMDAwMDAwIiBzdHJva2Utb3BhY2l0eT0iMSIgc3Ryb2tlLXdpZHRoPSIxLjAwIj48L2NpcmNsZT48L2c+PGcgaWQ9InZlcnRleC0yIiBjbGFzcz0iaWdyYXBoLXZlcnRleCI+PHRpdGxlPgptCjwvdGl0bGU+CjxjaXJjbGUgY3g9Ijg1LjA4IiBjeT0iMTY3LjE1IiByPSIxNi4xNCIgZmlsbD0iIzU2QjRFOSIgZmlsbC1vcGFjaXR5PSIxIiBzdHJva2U9IiMwMDAwMDAiIHN0cm9rZS1vcGFjaXR5PSIxIiBzdHJva2Utd2lkdGg9IjEuMDAiPjwvY2lyY2xlPjwvZz48ZyBpZD0idmVydGV4LTMiIGNsYXNzPSJpZ3JhcGgtdmVydGV4Ij48dGl0bGU+CmYKPC90aXRsZT4KPGNpcmNsZSBjeD0iMjU3LjM0IiBjeT0iMTQ4LjY3IiByPSIxNi4xNCIgZmlsbD0iI0U2OUYwMCIgZmlsbC1vcGFjaXR5PSIxIiBzdHJva2U9IiMwMDAwMDAiIHN0cm9rZS1vcGFjaXR5PSIxIiBzdHJva2Utd2lkdGg9IjEuMDAiPjwvY2lyY2xlPjwvZz48ZyBpZD0idmVydGV4LTQiIGNsYXNzPSJpZ3JhcGgtdmVydGV4Ij48dGl0bGU+Cm0KPC90aXRsZT4KPGNpcmNsZSBjeD0iMjMzLjI3IiBjeT0iMjc1LjAzIiByPSIxNi4xNCIgZmlsbD0iIzU2QjRFOSIgZmlsbC1vcGFjaXR5PSIxIiBzdHJva2U9IiMwMDAwMDAiIHN0cm9rZS1vcGFjaXR5PSIxIiBzdHJva2Utd2lkdGg9IjEuMDAiPjwvY2lyY2xlPjwvZz48ZyBpZD0idmVydGV4LTUiIGNsYXNzPSJpZ3JhcGgtdmVydGV4Ij48dGl0bGU+Cm0KPC90aXRsZT4KPGNpcmNsZSBjeD0iMjk2LjIwIiBjeT0iMjEzLjYxIiByPSIxNi4xNCIgZmlsbD0iIzU2QjRFOSIgZmlsbC1vcGFjaXR5PSIxIiBzdHJva2U9IiMwMDAwMDAiIHN0cm9rZS1vcGFjaXR5PSIxIiBzdHJva2Utd2lkdGg9IjEuMDAiPjwvY2lyY2xlPjwvZz48ZyBpZD0idmVydGV4LTYiIGNsYXNzPSJpZ3JhcGgtdmVydGV4Ij48dGl0bGU+CmYKPC90aXRsZT4KPGNpcmNsZSBjeD0iMzAwLjMyIiBjeT0iMTAxLjE4IiByPSIxNi4xNCIgZmlsbD0iI0U2OUYwMCIgZmlsbC1vcGFjaXR5PSIxIiBzdHJva2U9IiMwMDAwMDAiIHN0cm9rZS1vcGFjaXR5PSIxIiBzdHJva2Utd2lkdGg9IjEuMDAiPjwvY2lyY2xlPjwvZz48ZyBpZD0idmVydGV4LTciIGNsYXNzPSJpZ3JhcGgtdmVydGV4Ij48dGl0bGU+Cm0KPC90aXRsZT4KPGNpcmNsZSBjeD0iMjc1LjI5IiBjeT0iMzE2LjQyIiByPSIxNi4xNCIgZmlsbD0iIzU2QjRFOSIgZmlsbC1vcGFjaXR5PSIxIiBzdHJva2U9IiMwMDAwMDAiIHN0cm9rZS1vcGFjaXR5PSIxIiBzdHJva2Utd2lkdGg9IjEuMDAiPjwvY2lyY2xlPjwvZz48dGV4dCB4PSIxODEuODgiIHk9IjE5MC45NyIgZm9udC1zaXplPSIxMi4wIiBmb250LWZhbWlseT0ic2VyaWYiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGRvbWluYW50LWJhc2VsaW5lPSJjZW50cmFsIiBmaWxsPSIjMDAwMDhCIiBmaWxsLW9wYWNpdHk9IjEiPkFsaWNlPC90ZXh0Pjx0ZXh0IHg9Ijg1LjA4IiB5PSIxNjcuMTUiIGZvbnQtc2l6ZT0iMTIuMCIgZm9udC1mYW1pbHk9InNlcmlmIiB0ZXh0LWFuY2hvcj0ibWlkZGxlIiBkb21pbmFudC1iYXNlbGluZT0iY2VudHJhbCIgZmlsbD0iIzAwMDA4QiIgZmlsbC1vcGFjaXR5PSIxIj5Cb3JpczwvdGV4dD48dGV4dCB4PSIyNTcuMzQiIHk9IjE0OC42NyIgZm9udC1zaXplPSIxMi4wIiBmb250LWZhbWlseT0ic2VyaWYiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGRvbWluYW50LWJhc2VsaW5lPSJjZW50cmFsIiBmaWxsPSIjMDAwMDhCIiBmaWxsLW9wYWNpdHk9IjEiPkhpbWFyaTwvdGV4dD48dGV4dCB4PSIyMzMuMjciIHk9IjI3NS4wMyIgZm9udC1zaXplPSIxMi4wIiBmb250LWZhbWlseT0ic2VyaWYiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGRvbWluYW50LWJhc2VsaW5lPSJjZW50cmFsIiBmaWxsPSIjMDAwMDhCIiBmaWxsLW9wYWNpdHk9IjEiPk1vc2hlPC90ZXh0Pjx0ZXh0IHg9IjI5Ni4yMCIgeT0iMjEzLjYxIiBmb250LXNpemU9IjEyLjAiIGZvbnQtZmFtaWx5PSJzZXJpZiIgdGV4dC1hbmNob3I9Im1pZGRsZSIgZG9taW5hbnQtYmFzZWxpbmU9ImNlbnRyYWwiIGZpbGw9IiMwMDAwOEIiIGZpbGwtb3BhY2l0eT0iMSI+TmFuZzwvdGV4dD48dGV4dCB4PSIzMDAuMzIiIHk9IjEwMS4xOCIgZm9udC1zaXplPSIxMi4wIiBmb250LWZhbWlseT0ic2VyaWYiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGRvbWluYW50LWJhc2VsaW5lPSJjZW50cmFsIiBmaWxsPSIjMDAwMDhCIiBmaWxsLW9wYWNpdHk9IjEiPlNhbWlyYTwvdGV4dD48dGV4dCB4PSIyNzUuMjkiIHk9IjMxNi40MiIgZm9udC1zaXplPSIxMi4wIiBmb250LWZhbWlseT0ic2VyaWYiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGRvbWluYW50LWJhc2VsaW5lPSJjZW50cmFsIiBmaWxsPSIjMDAwMDhCIiBmaWxsLW9wYWNpdHk9IjEiPklicmFoaW08L3RleHQ+PHRleHQgeD0iMzQ0LjA1IiB5PSIxOTcuMzEiIGZvbnQtc2l6ZT0iMTIuMCIgZm9udC1mYW1pbHk9InNhbnMtc2VyaWYiIHRleHQtYW5jaG9yPSJzdGFydCIgZG9taW5hbnQtYmFzZWxpbmU9ImNlbnRyYWwiIGZpbGw9IiMwMDAwMDAiIGZpbGwtb3BhY2l0eT0iMSI+R2VuZGVyPC90ZXh0PjxjaXJjbGUgY3g9IjM0OC4zNyIgY3k9IjIwOS45NSIgcj0iNC4zMiIgZmlsbD0iI0U2OUYwMCIgZmlsbC1vcGFjaXR5PSIxIiBzdHJva2U9IiMwMDAwMDAiIHN0cm9rZS1vcGFjaXR5PSIxIiBzdHJva2Utd2lkdGg9IjEuMDAiPjwvY2lyY2xlPjxjaXJjbGUgY3g9IjM0OC4zNyIgY3k9IjIyMS40NCIgcj0iNC4zMiIgZmlsbD0iIzU2QjRFOSIgZmlsbC1vcGFjaXR5PSIxIiBzdHJva2U9IiMwMDAwMDAiIHN0cm9rZS1vcGFjaXR5PSIxIiBzdHJva2Utd2lkdGg9IjEuMDAiPjwvY2lyY2xlPjx0ZXh0IHg9IjM1OC40NSIgeT0iMjA5Ljk1IiBmb250LXNpemU9IjkuNiIgZm9udC1mYW1pbHk9InNhbnMtc2VyaWYiIHRleHQtYW5jaG9yPSJzdGFydCIgZG9taW5hbnQtYmFzZWxpbmU9ImNlbnRyYWwiIGZpbGw9IiMwMDAwMDAiIGZpbGwtb3BhY2l0eT0iMSI+ZjwvdGV4dD48dGV4dCB4PSIzNTguNDUiIHk9IjIyMS40NCIgZm9udC1zaXplPSI5LjYiIGZvbnQtZmFtaWx5PSJzYW5zLXNlcmlmIiB0ZXh0LWFuY2hvcj0ic3RhcnQiIGRvbWluYW50LWJhc2VsaW5lPSJjZW50cmFsIiBmaWxsPSIjMDAwMDAwIiBmaWxsLW9wYWNpdHk9IjEiPm08L3RleHQ+PC9zdmc+)

[`as_svg()`](https://r.igraph.org/reference/as_svg.md) records what
igraph draws itself. Axes and titles are left out, and so is anything a
custom shape draws by calling base graphics directly (like the triangle
above).

## Where to go next

- The per-function reference: <https://r.igraph.org/reference/>, in
  particular
  [`?plot.igraph`](https://r.igraph.org/reference/plot.igraph.md) and
  [`?igraph.plotting`](https://r.igraph.org/reference/plot.common.md)
  for the full list of parameters.
- The main [igraph](https://r.igraph.org/articles/igraph.md)
  introduction for graph construction and analysis.

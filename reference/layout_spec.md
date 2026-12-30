# Layout specifications for `layout_()` and `add_layout_()`

Each of these functions builds a lazy layout specification for the given
layout function, to be used with
[`layout_()`](https://r.igraph.org/reference/layout_.md) or
[`add_layout_()`](https://r.igraph.org/reference/add_layout_.md). The
specification is only evaluated when the layout is actually computed, so
it can be combined with layout modifiers such as
[`component_wise()`](https://r.igraph.org/reference/component_wise.md)
or [`normalize()`](https://r.igraph.org/reference/normalize.md).

`as_bipartite()`, `as_star()` and `as_tree()` wrap
[`layout_as_bipartite()`](https://r.igraph.org/reference/layout_as_bipartite.md),
[`layout_as_star()`](https://r.igraph.org/reference/layout_as_star.md)
and
[`layout_as_tree()`](https://r.igraph.org/reference/layout_as_tree.md)
respectively. `in_circle()`, `nicely()`, `on_grid()`, `on_sphere()` and
`randomly()` wrap
[`layout_in_circle()`](https://r.igraph.org/reference/layout_in_circle.md),
[`layout_nicely()`](https://r.igraph.org/reference/layout_nicely.md),
[`layout_on_grid()`](https://r.igraph.org/reference/layout_on_grid.md),
[`layout_on_sphere()`](https://r.igraph.org/reference/layout_on_sphere.md)
and
[`layout_randomly()`](https://r.igraph.org/reference/layout_randomly.md).
`with_dh()`, `with_fr()`, `with_gem()`, `with_graphopt()`, `with_kk()`,
`with_lgl()`, `with_mds()`, `with_sugiyama()` and `with_drl()` wrap
[`layout_with_dh()`](https://r.igraph.org/reference/layout_with_dh.md),
[`layout_with_fr()`](https://r.igraph.org/reference/layout_with_fr.md),
[`layout_with_gem()`](https://r.igraph.org/reference/layout_with_gem.md),
[`layout_with_graphopt()`](https://r.igraph.org/reference/layout_with_graphopt.md),
[`layout_with_kk()`](https://r.igraph.org/reference/layout_with_kk.md),
[`layout_with_lgl()`](https://r.igraph.org/reference/layout_with_lgl.md),
[`layout_with_mds()`](https://r.igraph.org/reference/layout_with_mds.md),
[`layout_with_sugiyama()`](https://r.igraph.org/reference/layout_with_sugiyama.md)
and
[`layout_with_drl()`](https://r.igraph.org/reference/layout_with_drl.md).

## Usage

``` r
as_bipartite(...)

as_star(...)

as_tree(...)

in_circle(...)

nicely(...)

on_grid(...)

on_sphere(...)

randomly(...)

with_dh(...)

with_fr(...)

with_gem(...)

with_graphopt(...)

with_kk(...)

with_lgl(...)

with_mds(...)

with_sugiyama(...)

with_drl(...)
```

## Arguments

- ...:

  Forwarded to the corresponding `layout_*()` function.

## Value

An object of class `igraph_layout_spec`.

## See also

[`layout_()`](https://r.igraph.org/reference/layout_.md) and
[`add_layout_()`](https://r.igraph.org/reference/add_layout_.md) to
apply a layout specification to a graph.

## Examples

``` r
g <- make_ring(10)

# Pass a layout specification to layout_() ...
layout_(g, in_circle())
#>            [,1]          [,2]
#>  [1,]  1.000000  0.000000e+00
#>  [2,]  0.809017  5.877853e-01
#>  [3,]  0.309017  9.510565e-01
#>  [4,] -0.309017  9.510565e-01
#>  [5,] -0.809017  5.877853e-01
#>  [6,] -1.000000  1.224647e-16
#>  [7,] -0.809017 -5.877853e-01
#>  [8,] -0.309017 -9.510565e-01
#>  [9,]  0.309017 -9.510565e-01
#> [10,]  0.809017 -5.877853e-01

# ... or store the layout in the graph with add_layout_()
g <- add_layout_(g, with_fr())
g$layout
#>             [,1]     [,2]
#>  [1,] -3.5509573 5.367380
#>  [2,] -2.7713515 6.825958
#>  [3,] -1.2835331 7.561120
#>  [4,]  0.3555279 7.313410
#>  [5,]  1.5548799 6.164423
#>  [6,]  1.8127404 4.540874
#>  [7,]  1.0336646 3.088662
#>  [8,] -0.4548399 2.355286
#>  [9,] -2.0967084 2.606827
#> [10,] -3.2905307 3.745526

# Specifications take the arguments of the layout function they wrap
layout_(make_star(10, mode = "in"), as_star(center = 5))
#>             [,1]       [,2]
#>  [1,]  1.0000000  0.0000000
#>  [2,]  0.7660444  0.6427876
#>  [3,]  0.1736482  0.9848078
#>  [4,] -0.5000000  0.8660254
#>  [5,]  0.0000000  0.0000000
#>  [6,] -0.9396926  0.3420201
#>  [7,] -0.9396926 -0.3420201
#>  [8,] -0.5000000 -0.8660254
#>  [9,]  0.1736482 -0.9848078
#> [10,]  0.7660444 -0.6427876

# and can be combined with layout modifiers
layout_(make_ring(10) + make_ring(5), with_fr(), component_wise())
#>             [,1]        [,2]
#>  [1,] -3.0379467  -2.7347452
#>  [2,] -0.8332196  -3.8535744
#>  [3,]  1.6312223  -3.5055521
#>  [4,]  3.5175278  -1.8688744
#>  [5,]  4.0954537   0.5303292
#>  [6,]  3.0392610   2.7383262
#>  [7,]  0.8331768   3.8535744
#>  [8,] -1.6303732   3.4954541
#>  [9,] -3.5137102   1.8592354
#> [10,] -4.0954537  -0.5252396
#> [11,]  4.5329846  -5.5768745
#> [12,]  7.1052445  -7.0673753
#> [13,]  6.5162521  -9.9749461
#> [14,]  3.5644071 -10.2686873
#> [15,]  2.3399268  -7.5596633
```

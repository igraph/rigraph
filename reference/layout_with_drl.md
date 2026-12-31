# The DrL graph layout generator

DrL is a force-directed graph layout toolbox focused on real-world
large-scale graphs, developed by Shawn Martin and colleagues at Sandia
National Laboratories.

## Usage

``` r
layout_with_drl(
  graph,
  ...,
  use_seed = FALSE,
  seed = NULL,
  options = NULL,
  weights = NULL,
  dim = c(2, 3)
)
```

## Arguments

- graph:

  The input graph, in can be directed or undirected.

- ...:

  These dots are for future extensions and must be empty.

- use_seed:

  Logical, whether to use the coordinates given in the `seed` argument
  as a starting point.

- seed:

  A matrix with one row per vertex and `dim` columns (two or three), the
  starting coordinates for the vertices if `use_seed` is `TRUE`. It is
  ignored otherwise. Coordinates must be finite and between -2000 and
  2000 for a two dimensional layout, and between -100 and 100 for a
  three dimensional one; other values are an error. The default `NULL`
  draws uniformly random starting coordinates.

- options:

  Options for the layout generator, a named list. See details below. The
  default `NULL` uses `drl_defaults$default`.

- weights:

  The weights of the edges. It must be a positive numeric vector, `NULL`
  or `NA`. If it is `NULL` and the input graph has a ‘weight’ edge
  attribute, then that attribute will be used. If `NULL` and no such
  attribute is present, then the edges will have equal weights. Set this
  to `NA` if the graph was a ‘weight’ edge attribute, but you don't want
  to use it for the layout. Larger edge weights correspond to stronger
  connections.

- dim:

  Either ‘2’ or ‘3’, it specifies whether we want a two dimensional or a
  three dimensional layout. Note that because of the nature of the DrL
  algorithm, the three dimensional layout takes significantly longer to
  compute.

## Value

A numeric matrix with `dim` columns.

## Details

This function implements the force-directed DrL layout generator.

The generator has the following parameters:

- edge.cut:

  Edge cutting is done in the late stages of the algorithm in order to
  achieve less dense layouts. Edges are cut if there is a lot of stress
  on them (a large value in the objective function sum). The edge
  cutting parameter is a value between 0 and 1 with 0 representing no
  edge cutting and 1 representing maximal edge cutting.

- init.iterations:

  Number of iterations in the first phase.

- init.temperature:

  Start temperature, first phase.

- init.attraction:

  Attraction, first phase.

- init.damping.mult:

  Damping, first phase.

- liquid.iterations:

  Number of iterations, liquid phase.

- liquid.temperature:

  Start temperature, liquid phase.

- liquid.attraction:

  Attraction, liquid phase.

- liquid.damping.mult:

  Damping, liquid phase.

- expansion.iterations:

  Number of iterations, expansion phase.

- expansion.temperature:

  Start temperature, expansion phase.

- expansion.attraction:

  Attraction, expansion phase.

- expansion.damping.mult:

  Damping, expansion phase.

- cooldown.iterations:

  Number of iterations, cooldown phase.

- cooldown.temperature:

  Start temperature, cooldown phase.

- cooldown.attraction:

  Attraction, cooldown phase.

- cooldown.damping.mult:

  Damping, cooldown phase.

- crunch.iterations:

  Number of iterations, crunch phase.

- crunch.temperature:

  Start temperature, crunch phase.

- crunch.attraction:

  Attraction, crunch phase.

- crunch.damping.mult:

  Damping, crunch phase.

- simmer.iterations:

  Number of iterations, simmer phase.

- simmer.temperature:

  Start temperature, simmer phase.

- simmer.attraction:

  Attraction, simmer phase.

- simmer.damping.mult:

  Damping, simmer phase.

There are five pre-defined parameter settings as well, these are called
`drl_defaults$default`, `drl_defaults$coarsen`, `drl_defaults$coarsest`,
`drl_defaults$refine` and `drl_defaults$final`.

## Related documentation in the C library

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

See the following technical report: Martin, S., Brown, W.M., Klavans,
R., Boyack, K.W., DrL: Distributed Recursive (Graph) Layout. SAND
Reports, 2008. 2936: p. 1-10.

## See also

[`layout()`](https://r.igraph.org/reference/layout_.md) for other layout
generators. See
[`with_drl()`](https://r.igraph.org/reference/layout_spec.md) to build a
lazy layout specification for
[`add_layout_()`](https://r.igraph.org/reference/add_layout_.md).

## Author

Shawn Martin (<https://www.cs.otago.ac.nz/homepages/smartin/>) and Gabor
Csardi <csardi.gabor@gmail.com> for the R/igraph interface and the three
dimensional version.

## Examples

``` r

g <- as_undirected(sample_pa(100, m = 1, directed = TRUE))
l <- layout_with_drl(g, options = list(simmer.attraction = 0))
plot(g, layout = l, vertex.size = 3, vertex.label = NA)

```

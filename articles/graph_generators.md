# Generators for Graphs

``` r

library(igraph)
```

igraph has many generators for creating graphs, and this vignette
introduces the most commonly used ones. They come in two families:

- Functions that create graphs with a fixed structure have names that
  start with `make_`. Graphs with a fixed structure, such as rings and
  lattices, are useful for testing methods and building examples.
- Functions that sample random graphs have names that start with
  `sample_`. Random graphs from network models are used to study how
  networks form and as baselines to compare real networks against.

## Deterministic graphs (graphs with a fixed structure)

The following functions create graphs that are fully determined by their
parameters. In all of them, `n` is the number of vertices.

- [`make_empty_graph()`](https://r.igraph.org/reference/make_empty_graph.md):
  a graph without edges.
- [`make_full_graph()`](https://r.igraph.org/reference/make_full_graph.md):
  a **complete graph**, in which every pair of vertices is connected.
- [`make_star()`](https://r.igraph.org/reference/make_star.md): a
  **star**, in which one central vertex is connected to all others.
- [`make_ring()`](https://r.igraph.org/reference/make_ring.md): a
  **ring** (or cycle). Despite the name, `make_ring(circular = FALSE)`
  creates a **path**: a ring with one edge removed, so that it has two
  ends.
- [`make_lattice()`](https://r.igraph.org/reference/make_lattice.md): a
  **lattice** (or grid) with the dimensions given in `dimvector`.
- [`make_tree()`](https://r.igraph.org/reference/make_tree.md): a
  **tree** in which every vertex has `children` children.

All of them create undirected graphs by default. Use `directed = TRUE`,
or `mode` for stars and trees, to create directed versions.

``` r

graphs <- list(
  "Empty" = make_empty_graph(n = 10, directed = FALSE),
  "Complete" = make_full_graph(n = 10),
  "Star" = make_star(n = 10, mode = "undirected"),
  "Path" = make_ring(n = 10, circular = FALSE),
  "Ring" = make_ring(n = 10),
  "Lattice" = make_lattice(dimvector = c(3, 3)),
  "Tree" = make_tree(n = 10, children = 2, mode = "undirected")
)
# Draw the path as a straight line, see below
graphs$Path$layout <- cbind(1:10, 0)

par(mfrow = c(2, 4), mar = c(0, 0, 2, 0))
for (name in names(graphs)) {
  plot(graphs[[name]], vertex.label = NA, vertex.size = 15, main = name)
}
```

![](graph_generators_files/figure-html/deterministic-1.png)

Without the line that sets its `layout`, the path would be drawn with
igraph’s default layout. That layout is chosen automatically and is not
designed to draw a path as a straight line, so the path is harder to
recognize:

``` r

plot(make_ring(n = 10, circular = FALSE), vertex.label = NA, vertex.size = 15)
```

![](graph_generators_files/figure-html/path_default_layout-1.png)

[`make_graph()`](https://r.igraph.org/reference/make_graph.md) also
knows many well-known graphs by name, such as `make_graph("Petersen")`
or the karate club network `make_graph("Zachary")`. See
[`?make_graph`](https://r.igraph.org/reference/make_graph.md) for the
full list.

## Random graphs

Each call to a `sample_` function returns a different graph. Use
[`set.seed()`](https://rdrr.io/r/base/Random.html) to make your results
reproducible. Pick the seed once, before you look at the results, and do
not try different seeds until a result looks the way you want. [Andrew
Heiss’s blog post on
seeds](https://www.andrewheiss.com/blog/2026/04/13/seeds-predetermined-universes/)
explains how seeds work and why this matters.

``` r

set.seed(42)
```

### Erdős–Rényi graphs

The simplest random graph model starts with `n` vertices and no edges.
It then goes through every pair of vertices and connects the two with
the same probability `p`, independently of all other pairs. This model
is called **G(n, p)**, after its two parameters, or the Erdős–Rényi
model. [`sample_gnp()`](https://r.igraph.org/reference/sample_gnp.md)
implements it. The closely related **G(n, m)** model fixes the number of
edges instead: it picks exactly `m` of all possible pairs uniformly at
random. [`sample_gnm()`](https://r.igraph.org/reference/sample_gnm.md)
implements this one.

``` r

g_gnp <- sample_gnp(n = 50, p = 0.08)
g_gnm <- sample_gnm(n = 50, m = 100)
c(gnp = ecount(g_gnp), gnm = ecount(g_gnm))
#> gnp gnm 
#>  92 100

par(mfrow = c(1, 2), mar = c(0, 0, 2, 0))
plot(g_gnp, vertex.label = NA, vertex.size = 6, main = "G(n, p)")
plot(g_gnm, vertex.label = NA, vertex.size = 6, main = "G(n, m)")
```

![](graph_generators_files/figure-html/sample_gnp-1.png)

The number of edges of a G(n, p) graph varies from sample to sample,
while a G(n, m) graph always has exactly `m` edges.

The **degree** of a vertex is the number of edges attached to it. In
both models, most vertices have similar degrees, and there is little
clustering: two neighbors of a vertex are no more likely to be connected
than any other pair. Real networks usually look different, which makes
these models a useful baseline: a property that a real network shares
with an Erdős–Rényi graph of the same size and density is probably not
very remarkable.

### Preferential attachment

In the Barabási–Albert model, vertices are added one at a time, and each
new vertex connects to `m` existing vertices. The probability of
connecting to a vertex grows with its degree, so well-connected vertices
attract even more edges, a principle known as **preferential
attachment**.
[`sample_pa()`](https://r.igraph.org/reference/sample_pa.md) implements
this model. The `power` parameter controls how strongly the degree
influences the attachment probability; `power = 1` corresponds to the
classic, linear model.

``` r

g_pa <- sample_pa(n = 100, power = 1, m = 2, directed = FALSE)
summary(degree(g_pa))
#>    Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
#>    2.00    2.00    3.00    3.94    4.00   21.00
plot(g_pa, vertex.label = NA, vertex.size = 2 + degree(g_pa) / 2)
```

![](graph_generators_files/figure-html/sample_pa-1.png)

The result is a graph with a few vertices of very high degree, the hubs,
and many vertices of low degree. In the plot, the size of a vertex shows
its degree.

### Small-world graphs

The Watts–Strogatz model starts from a regular lattice, in which every
vertex is connected to its `nei` nearest neighbors, and then rewires
each edge with probability `p`. For small values of `p`, the graph keeps
the high clustering of the lattice, but the few random shortcuts
drastically reduce the distances between vertices. Graphs that combine
high clustering with short distances are called **small-world**
networks.

[`sample_smallworld()`](https://r.igraph.org/reference/sample_smallworld.md)
implements this model. `dim` is the dimension of the lattice and `size`
the number of vertices along each dimension.

``` r

lattice <- sample_smallworld(dim = 1, size = 100, nei = 2, p = 0)
small_world <- sample_smallworld(dim = 1, size = 100, nei = 2, p = 0.05)

par(mfrow = c(1, 2), mar = c(0, 0, 2, 0))
plot(lattice, layout = layout_in_circle, vertex.label = NA, vertex.size = 3, main = "Lattice")
plot(small_world, layout = layout_in_circle, vertex.label = NA, vertex.size = 3, main = "Small world")
```

![](graph_generators_files/figure-html/sample_smallworld-1.png)

``` r


data.frame(
  graph = c("lattice", "small world"),
  transitivity = c(transitivity(lattice), transitivity(small_world)),
  mean_distance = c(mean_distance(lattice), mean_distance(small_world))
)
#>         graph transitivity mean_distance
#> 1     lattice    0.5000000     12.878788
#> 2 small world    0.3317308      4.975758
```

In the plots, the vertices are arranged on a circle, so the rewired
edges show up as shortcuts across it. Rewiring 5% of the edges keeps
much of the clustering but cuts the mean distance by more than half.

### Graphs with a given degree sequence

The **configuration model** generates random graphs in which every
vertex has a prescribed degree.
[`sample_degseq()`](https://r.igraph.org/reference/sample_degseq.md)
implements it and several variants. `algorithm = "vl"` generates simple,
connected graphs; `algorithm = "configuration"` allows multi-edges and
loops.

``` r

karate <- make_graph("Zachary")
g_degseq <- sample_degseq(degree(karate), algorithm = "vl")
all(degree(g_degseq) == degree(karate))
#> [1] TRUE
```

Such graphs are a stronger baseline than Erdős–Rényi graphs, because
they keep the degree of every vertex. If a real network differs from
random graphs with the same degree sequence, the difference cannot be
explained by the degrees alone.

A related approach is to shuffle the edges of an existing graph while
keeping all degrees.
[`rewire()`](https://r.igraph.org/reference/rewire.md) with
[`keeping_degseq()`](https://r.igraph.org/reference/keeping_degseq.md)
does this:

``` r

g_rewired <- rewire(karate, with = keeping_degseq(n_iter = 1000))
c(original = transitivity(karate), rewired = transitivity(g_rewired))
#>  original   rewired 
#> 0.2556818 0.2897727
```

### Graphs with communities

The **stochastic block model** divides the vertices into groups and
connects two vertices with a probability that depends on their groups.
With higher probabilities within groups than between them, it generates
graphs with community structure, which is useful for testing community
detection methods.

``` r

pref <- matrix(
  c(
    0.3, 0.02, 0.02,
    0.02, 0.3, 0.02,
    0.02, 0.02, 0.3
  ),
  nrow = 3
)
g_sbm <- sample_sbm(n = 60, pref_matrix = pref, block_sizes = c(20, 20, 20))
V(g_sbm)$color <- rep(c("tomato", "gold", "steelblue"), each = 20)
plot(g_sbm, vertex.label = NA, vertex.size = 6)
```

![](graph_generators_files/figure-html/sample_sbm-1.png)

[`sample_islands()`](https://r.igraph.org/reference/sample_islands.md)
is a simpler alternative with equally sized groups.

## Specifying a graph with `make_()` and `sample_()`

Most `make_` and `sample_` functions have a short form without the
prefix, for example
[`ring()`](https://r.igraph.org/reference/make_ring.md) for
[`make_ring()`](https://r.igraph.org/reference/make_ring.md) and
[`gnp()`](https://r.igraph.org/reference/sample_gnp.md) for
[`sample_gnp()`](https://r.igraph.org/reference/sample_gnp.md). A short
form does not create a graph: it only describes one.
[`make_()`](https://r.igraph.org/reference/make_.md) or
[`sample_()`](https://r.igraph.org/reference/sample_.md) creates the
graph from this description, and applies **modifiers** given as further
arguments, in the order they are given:

- [`with_vertex_()`](https://r.igraph.org/reference/with_vertex_.md),
  [`with_edge_()`](https://r.igraph.org/reference/with_edge_.md) and
  [`with_graph_()`](https://r.igraph.org/reference/with_graph_.md) add
  vertex, edge and graph attributes.
- [`without_attr()`](https://r.igraph.org/reference/without_attr.md)
  drops all graph, vertex and edge attributes, including those that the
  generator adds, such as the graph attribute `name`, and those that
  modifiers before it, such as
  [`with_vertex_()`](https://r.igraph.org/reference/with_vertex_.md),
  have added.
- [`without_loops()`](https://r.igraph.org/reference/without_loops.md)
  and
  [`without_multiples()`](https://r.igraph.org/reference/without_multiples.md)
  remove loops and multi-edges, and
  [`simplified()`](https://r.igraph.org/reference/simplified.md) removes
  both.

``` r

g <- make_(
  ring(5),
  with_vertex_(name = LETTERS[1:5]),
  with_edge_(weight = 1:5)
)
g
#> ── <igraph> Ring graph ────────────────────────────────────────────── 5ff3dd9 ──
#> ℹ undirected · named · weighted
#> ℹ 5 vertices · 5 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → graph:  name <chr>, mutual <lgl>, circular <lgl>
#> → vertex: name <chr>
#> → edge:   weight <dbl>
#> 
#> ── Edges (vertex names) ────────────────────────────────────────────────────────
#> [1] A ─ B  B ─ C  C ─ D  D ─ E  A ─ E
E(g)$weight
#> [1] 1 2 3 4 5
```

``` r

g_conf <- sample_(degseq(rep(3, 10), algorithm = "configuration"), simplified())
is_simple(g_conf)
#> [1] TRUE
```

[`make_()`](https://r.igraph.org/reference/make_.md) and
[`sample_()`](https://r.igraph.org/reference/sample_.md) accept the same
descriptions, and for almost all of them the result does not depend on
which of the two you call: `make_(gnp(10, 0.2))` samples a random graph
just like `sample_(gnp(10, 0.2))`. The exception is
[`tree()`](https://r.igraph.org/reference/constructor_spec.md):
`make_(tree(10))` creates a directed out-tree in which every vertex has
at most two children, with
[`make_tree()`](https://r.igraph.org/reference/make_tree.md), and
`sample_(tree(10))` samples a random tree with
[`sample_tree()`](https://r.igraph.org/reference/sample_tree.md). For
[`degseq()`](https://r.igraph.org/reference/constructor_spec.md), its
`deterministic` argument decides instead:
`degseq(..., deterministic = TRUE)` creates a graph with
[`realize_degseq()`](https://r.igraph.org/reference/realize_degseq.md),
otherwise
[`sample_degseq()`](https://r.igraph.org/reference/sample_degseq.md) is
used. Use [`make_()`](https://r.igraph.org/reference/make_.md) for
graphs with a fixed structure and
[`sample_()`](https://r.igraph.org/reference/sample_.md) for random
graphs, so that the code says what it does. See
[`?make_`](https://r.igraph.org/reference/make_.md) and
[`?sample_`](https://r.igraph.org/reference/sample_.md) for details.

## Further reading

Degree distributions, clustering and distances, the properties that
distinguish these models, are described in [Descriptive Statistics for
Graphs](https://r.igraph.org/articles/descriptives.md).

Many more generators are available, for example for geometric graphs
([`sample_grg()`](https://r.igraph.org/reference/sample_grg.md)), graphs
with given vertex fitness
([`sample_fitness()`](https://r.igraph.org/reference/sample_fitness.md)),
forest-fire growth
([`sample_forestfire()`](https://r.igraph.org/reference/sample_forestfire.md)),
and bipartite graphs
([`sample_bipartite_gnp()`](https://r.igraph.org/reference/sample_bipartite_gnm.md)).
See the reference documentation for the full list.

# Vertices, Edges and Attributes

``` r

library(igraph)
```

A graph, or network, consists of *vertices* and *edges*. Vertices are
the entities you study and are also called nodes or actors. Edges
connect pairs of vertices and are also called links or ties. Vertices,
edges and the graph itself can carry *attributes*: additional data such
as a name, an age or a weight.

Most analyses do more than compute a statistic for the whole graph. You
pick out the vertices of a certain kind, look at the edges between two
groups, or attach the result of a computation back to the graph. This
vignette shows the tools igraph offers for these tasks: vertex and edge
sequences, attributes, and the indexing operators that combine the two.

We use a small, hypothetical network of people who work together. The
people and their attributes are stored in one data frame, and who works
with whom, and how often, in another:

``` r

people <- tibble::tribble(
  ~name,  ~team,  ~age,
  "Ann",  "red",    34,
  "Ben",  "red",    29,
  "Cleo", "red",    41,
  "Dora", "red",    25,
  "Ezra", "blue",   38,
  "Fay",  "blue",   52,
  "Gus",  "blue",   31,
  "Hal",  "blue",   27
)

ties <- tibble::tribble(
  ~from,  ~to,    ~weight,
  "Ann",  "Ben",        3,
  "Ann",  "Cleo",       1,
  "Ann",  "Dora",       2,
  "Ben",  "Cleo",       5,
  "Cleo", "Dora",       1,
  "Cleo", "Ezra",       4,
  "Dora", "Ezra",       2,
  "Ezra", "Fay",        2,
  "Ezra", "Gus",        3,
  "Fay",  "Gus",        1,
  "Fay",  "Hal",        5,
  "Gus",  "Hal",        2
)
```

[`graph_from_data_frame()`](https://r.igraph.org/reference/graph_from_data_frame.md)
turns the two into a graph. The first column of `people` becomes the
vertex names and the other columns become vertex attributes. The first
two columns of `ties` give the endpoints of the edges and the remaining
ones become edge attributes:

``` r

g <- graph_from_data_frame(ties, directed = FALSE, vertices = people)
g
#> ── <igraph> ───────────────────────────────────────────────────────── 3c20250 ──
#> ℹ undirected · named · weighted
#> ℹ 8 vertices · 12 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → vertex: name <chr>, team <chr>, age <dbl>
#> → edge:   weight <dbl>
#> 
#> ── Edges (vertex names) ────────────────────────────────────────────────────────
#>  [1] Ann ─ Ben    Ann ─ Cleo   Ann ─ Dora   Ben ─ Cleo   Cleo ─ Dora 
#>  [6] Cleo ─ Ezra  Dora ─ Ezra  Ezra ─ Fay   Ezra ─ Gus   Fay ─ Gus   
#> [11] Fay ─ Hal    Gus ─ Hal
```

The printout tells you that the graph is undirected, has vertex names
and edge weights, and lists the attributes stored on the vertices and on
the edges together with their types.

Here is what the network looks like, with vertices colored by team and
thicker lines for more frequent collaboration:

``` r

set.seed(42)
team_colors <- c(red = "salmon", blue = "lightblue")
plot(
  g,
  vertex.color = team_colors[V(g)$team],
  vertex.size = 30,
  vertex.label.color = "black",
  edge.width = E(g)$weight
)
```

![](vertices_edges_files/figure-html/plot_graph-1.png)

## Vertex and edge sequences

[`V()`](https://r.igraph.org/reference/V.md) and
[`E()`](https://r.igraph.org/reference/E.md) return all vertices and all
edges of a graph.

``` r

V(g)
#> ── <vertex sequence> 8/8 · named · from 3c20250 ────────────────────────────────
#> [1] Ann  Ben  Cleo Dora Ezra Fay  Gus  Hal
E(g)
#> ── <edge sequence> 12/12 · vertex names · from 3c20250 ─────────────────────────
#>  [1] Ann ─ Ben    Ann ─ Cleo   Ann ─ Dora   Ben ─ Cleo   Cleo ─ Dora 
#>  [6] Cleo ─ Ezra  Dora ─ Ezra  Ezra ─ Fay   Ezra ─ Gus   Fay ─ Gus   
#> [11] Fay ─ Hal    Gus ─ Hal
```

You can index them like vectors, by position, by name or with a logical
vector:

``` r

V(g)[1:3]
#> ── <vertex sequence> 3/8 · named · from 3c20250 ────────────────────────────────
#> [1] Ann  Ben  Cleo
V(g)[c("Ann", "Hal")]
#> ── <vertex sequence> 2/8 · named · from 3c20250 ────────────────────────────────
#> [1] Ann Hal
E(g)[E(g)$weight >= 4]
#> ── <edge sequence> 3/12 · vertex names · from 3c20250 ──────────────────────────
#> [1] Ben ─ Cleo   Cleo ─ Ezra  Fay ─ Hal
```

Edges can also be selected by the vertices they connect, using `|`
between the two endpoints:

``` r

E(g)["Ann|Ben"]
#> ── <edge sequence> 1/12 · vertex names · from 3c20250 ──────────────────────────
#> [1] Ann ─ Ben
E(g)[c("Ann|Ben", "Gus|Hal")]
#> ── <edge sequence> 2/12 · vertex names · from 3c20250 ──────────────────────────
#> [1] Ann ─ Ben  Gus ─ Hal
```

Unlike plain integer vectors, vertex and edge sequences remember which
graph they belong to. This is why they print the names of the vertices
instead of bare numbers, as you saw above. It also lets them look up
attributes of their elements:

``` r

V(g)[c("Ann", "Hal")]$age
#> [1] 34 27
```

And it allows igraph to refuse a sequence that is used with a graph it
does not belong to:

``` r

ann_ben <- V(g)[c("Ann", "Ben")]
g_without_hal <- delete_vertices(g, "Hal")
neighbors(g_without_hal, ann_ben[1])
#> Error in `as_igraph_vs()` at rigraph/R/iterators.R:2147:3:
#> ! Cannot use a vertex sequence from another graph.
```

Use [`as.integer()`](https://rdrr.io/r/base/integer.html) or
[`as_ids()`](https://r.igraph.org/reference/as_ids.md) if you need the
plain IDs or names:

``` r

as.integer(V(g)[c("Ann", "Hal")])
#> [1] 1 8
as_ids(E(g)[1:3])
#> [1] "Ann|Ben"  "Ann|Cleo" "Ann|Dora"
```

> ⚠️ **IDs change when the graph changes.** Vertex and edge IDs are
> always consecutive integers starting at 1. Deleting a vertex or an
> edge renumbers the ones after it, so a sequence created before a
> modification may point to the wrong elements afterwards. Create
> sequences from the graph you are working on, and prefer names over IDs
> when you need to refer to the same vertex across modifications.

## Attributes inside indexing expressions

Inside the brackets of `V(g)[...]` and `E(g)[...]`, attribute names can
be used directly, without the `V(g)$` prefix:

``` r

V(g)[team == "blue"]
#> ── <vertex sequence> 4/8 · named · from 3c20250 ────────────────────────────────
#> [1] Ezra Fay  Gus  Hal
V(g)[age > 30 & team == "red"]
#> ── <vertex sequence> 2/8 · named · from 3c20250 ────────────────────────────────
#> [1] Ann  Cleo
E(g)[weight > 2]
#> ── <edge sequence> 5/12 · vertex names · from 3c20250 ──────────────────────────
#> [1] Ann ─ Ben    Ben ─ Cleo   Cleo ─ Ezra  Ezra ─ Gus   Fay ─ Hal
```

This is convenient, but it raises the question of what happens when an
attribute and a variable in your workspace have the same name.
Attributes take precedence. Use the `.env` pronoun to refer to a
variable explicitly, and the `.data` pronoun to refer to an attribute
explicitly:

``` r

weight <- 4
E(g)[.data$weight >= .env$weight]
#> ── <edge sequence> 3/12 · vertex names · from 3c20250 ──────────────────────────
#> [1] Ben ─ Cleo   Cleo ─ Ezra  Fay ─ Hal
```

> 💡 **Use `.data` and `.env` in reusable code.** This is the same
> convention as in dplyr, see [Programming with
> dplyr](https://dplyr.tidyverse.org/articles/programming.html). In code
> that others will reuse, such as functions or packages, use the
> pronouns to avoid surprises.

## Selecting by structure

igraph provides helper functions that select vertices and edges based on
how they relate to other vertices. They only work inside the brackets of
`V(g)[...]` and `E(g)[...]`.

| Helper | Use with | Selects |
|----|----|----|
| `.nei(v)` | [`V()`](https://r.igraph.org/reference/V.md) | neighbors of `v` |
| `.innei(v)`, `.outnei(v)` | [`V()`](https://r.igraph.org/reference/V.md) | in- or out-neighbors of `v` (directed graphs) |
| `.inc(v)` | [`E()`](https://r.igraph.org/reference/E.md) | edges incident to `v` |
| `.from(v)`, `.to(v)` | [`E()`](https://r.igraph.org/reference/E.md) | edges starting or ending at `v` (directed graphs) |
| `a %--% b` | [`E()`](https://r.igraph.org/reference/E.md) | edges between the vertex sets `a` and `b` |
| `a %->% b`, `a %<-% b` | [`E()`](https://r.igraph.org/reference/E.md) | directed edges from `a` to `b` or the reverse |

``` r

V(g)[.nei("Ezra")]
#> ── <vertex sequence> 4/8 · named · from 3c20250 ────────────────────────────────
#> [1] Cleo Dora Fay  Gus
E(g)[.inc("Ann")]
#> ── <edge sequence> 3/12 · vertex names · from 3c20250 ──────────────────────────
#> [1] Ann ─ Ben   Ann ─ Cleo  Ann ─ Dora
```

The `%--%` operator is useful to find the edges that run between two
groups. Here we select the edges that connect the red and the blue team:

``` r

red <- V(g)[team == "red"]
blue <- V(g)[team == "blue"]
E(g)[red %--% blue]
#> ── <edge sequence> 2/12 · vertex names · from 3c20250 ──────────────────────────
#> [1] Cleo ─ Ezra  Dora ─ Ezra
```

The helpers can be combined with attribute conditions. The following
selects the neighbors of Ezra who are older than 30:

``` r

V(g)[.nei("Ezra") & age > 30]
#> ── <vertex sequence> 3/8 · named · from 3c20250 ────────────────────────────────
#> [1] Cleo Fay  Gus
```

Outside of brackets, use
[`neighbors()`](https://r.igraph.org/reference/neighbors.md),
[`incident()`](https://r.igraph.org/reference/incident.md) and
[`ends()`](https://r.igraph.org/reference/ends.md).
[`adjacent_vertices()`](https://r.igraph.org/reference/adjacent_vertices.md)
and
[`incident_edges()`](https://r.igraph.org/reference/incident_edges.md)
do the same for several vertices at once and return a list:

``` r

neighbors(g, "Ezra")
#> ── <vertex sequence> 4/8 · named · from 3c20250 ────────────────────────────────
#> [1] Cleo Dora Fay  Gus
incident(g, "Ezra")
#> ── <edge sequence> 4/12 · vertex names · from 3c20250 ──────────────────────────
#> [1] Cleo ─ Ezra  Dora ─ Ezra  Ezra ─ Fay   Ezra ─ Gus
ends(g, E(g)[1:3])
#>      [,1]  [,2]  
#> [1,] "Ann" "Ben" 
#> [2,] "Ann" "Cleo"
#> [3,] "Ann" "Dora"
adjacent_vertices(g, c("Ann", "Hal"))
#> $Ann
#> ── <vertex sequence> 3/8 · named · from 3c20250 ────────────────────────────────
#> [1] Ben  Cleo Dora
#> 
#> $Hal
#> ── <vertex sequence> 2/8 · named · from 3c20250 ────────────────────────────────
#> [1] Fay Gus
```

## Getting and setting attributes

The `$` operator on a vertex or edge sequence reads and writes
attributes:

``` r

V(g)$age
#> [1] 34 29 41 25 38 52 31 27
V(g)$senior <- V(g)$age >= 40
V(g)[team == "blue"]$age
#> [1] 38 52 31 27
```

Assigning to a subset changes only the selected elements. Vertices
without a value for an attribute get `NA`:

``` r

V(g)[team == "blue"]$office <- "Berlin"
V(g)$office
#> [1] NA       NA       NA       NA       "Berlin" "Berlin" "Berlin" "Berlin"
```

The same can be done with functions, which is handy in a pipeline:
[`vertex_attr()`](https://r.igraph.org/reference/vertex_attr.md),
[`edge_attr()`](https://r.igraph.org/reference/edge_attr.md) and
[`graph_attr()`](https://r.igraph.org/reference/graph_attr.md) read
attributes, and
[`set_vertex_attr()`](https://r.igraph.org/reference/set_vertex_attr.md),
[`set_edge_attr()`](https://r.igraph.org/reference/set_edge_attr.md) and
[`set_graph_attr()`](https://r.igraph.org/reference/set_graph_attr.md)
return a modified copy of the graph. Called with only a graph, the
readers return all attributes as a named list.

``` r

g2 <- g |>
  set_vertex_attr("score", value = degree(g)) |>
  set_graph_attr("description", value = "Toy collaboration network")
vertex_attr(g2, "score")
#> [1] 3 2 4 3 4 3 3 2
graph_attr(g2)
#> $description
#> [1] "Toy collaboration network"
```

Writing results of an analysis back into the graph keeps everything
together and makes plotting easier:

``` r

V(g)$betweenness <- betweenness(g)
V(g)$community <- membership(cluster_louvain(g))
plot(
  g,
  vertex.color = V(g)$community,
  vertex.size = 10 + V(g)$betweenness
)
```

![](vertices_edges_files/figure-html/store_results-1.png)

Remove an attribute by assigning `NULL` to it, or with
[`delete_vertex_attr()`](https://r.igraph.org/reference/delete_vertex_attr.md)
and its siblings:

``` r

V(g)$office <- NULL
g <- delete_vertex_attr(g, "senior")
vertex_attr_names(g)
#> [1] "name"        "team"        "age"         "betweenness" "community"
```

Some attribute names have a special meaning. `name` is used to identify
vertices, `weight` is picked up by most functions that support edge
weights, and `type` marks the two vertex groups of a bipartite graph.
Plotting functions also look for attributes such as `color`, `size`,
`label` and `shape`, see
[`?igraph.plotting`](https://r.igraph.org/reference/plot.common.md).

## The graph as a matrix

The graph object itself can be indexed like an adjacency matrix.
`g[i, j]` returns the entries of the adjacency matrix, or the edge
weights if the graph is weighted:

``` r

g["Ann", "Ben"]
#> [1] 3
g["Ann", ]
#>  Ann  Ben Cleo Dora Ezra  Fay  Gus  Hal 
#>    0    3    1    2    0    0    0    0
g[c("Ann", "Ezra"), c("Dora", "Fay")]
#> 2 x 2 sparse Matrix of class "dgCMatrix"
#>      Dora Fay
#> Ann     2   .
#> Ezra    2   2
```

Assigning to the matrix adds edges, or sets the weight of an existing
edge:

``` r

g2 <- g
g2["Ann", "Hal"] <- 2
E(g2)[.inc("Ann")]
#> ── <edge sequence> 4/13 · vertex names · from e7ae1fc ──────────────────────────
#> [1] Ann ─ Ben   Ann ─ Cleo  Ann ─ Dora  Ann ─ Hal
```

Double brackets return adjacency lists instead of a matrix:

``` r

g[["Ezra", ]]
#> $Ezra
#> ── <vertex sequence> 4/8 · named · from 3c20250 ────────────────────────────────
#> [1] Cleo Dora Fay  Gus
g[["Ezra", , edges = TRUE]]
#> $Ezra
#> ── <edge sequence> 4/12 · vertex names · from 3c20250 ──────────────────────────
#> [1] Cleo ─ Ezra  Dora ─ Ezra  Ezra ─ Fay   Ezra ─ Gus
```

## Modifying the structure

The functions
[`add_vertices()`](https://r.igraph.org/reference/add_vertices.md),
[`add_edges()`](https://r.igraph.org/reference/add_edges.md),
[`delete_vertices()`](https://r.igraph.org/reference/delete_vertices.md)
and [`delete_edges()`](https://r.igraph.org/reference/delete_edges.md)
change the structure of a graph. Suppose that Ivy joins the blue team
and starts to work with Fay and Hal. We add her as a new vertex and
connect her to her new colleagues. The attributes of the new vertex and
the new edges can be given directly:

``` r

g2 <- g |>
  add_vertices(1, name = "Ivy", team = "blue", age = 23) |>
  add_edges(c("Ivy", "Fay", "Ivy", "Hal"), weight = c(2, 1))
tail(V(g2), 2)
#> ── <vertex sequence> 2/9 · named · from 59b649e ────────────────────────────────
#> [1] Hal Ivy
E(g2)[.inc("Ivy")]
#> ── <edge sequence> 2/14 · vertex names · from 59b649e ──────────────────────────
#> [1] Fay ─ Ivy  Hal ─ Ivy
```

Because selectors return sequences, deletions can use the same
conditions as indexing. Suppose we are only interested in people who
collaborate often. We drop the weak ties, those with a weight below 3,
and then remove the people who are left without any collaborator:

``` r

g2 <- delete_edges(g, E(g)[weight < 3])
g2 <- delete_vertices(g2, V(g2)[degree(g2) == 0])
g2
#> ── <igraph> ───────────────────────────────────────────────────────── 50a30a7 ──
#> ℹ undirected · named · weighted
#> ℹ 7 vertices · 5 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → vertex: name <chr>, team <chr>, age <dbl>, betweenness <dbl>, community <dbl>
#> → edge:   weight <dbl>
#> 
#> ── Edges (vertex names) ────────────────────────────────────────────────────────
#> [1] Ann ─ Ben    Ben ─ Cleo   Cleo ─ Ezra  Ezra ─ Gus   Fay ─ Hal
```

To keep a part of the graph instead of deleting the rest, use
[`induced_subgraph()`](https://r.igraph.org/reference/subgraph.md) for a
set of vertices and
[`subgraph_from_edges()`](https://r.igraph.org/reference/subgraph.md)
for a set of edges:

``` r

induced_subgraph(g, V(g)[team == "red"])
#> ── <igraph> ───────────────────────────────────────────────────────── fb088f2 ──
#> ℹ undirected · named · weighted
#> ℹ 4 vertices · 5 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → vertex: name <chr>, team <chr>, age <dbl>, betweenness <dbl>, community <dbl>
#> → edge:   weight <dbl>
#> 
#> ── Edges (vertex names) ────────────────────────────────────────────────────────
#> [1] Ann ─ Ben    Ann ─ Cleo   Ben ─ Cleo   Ann ─ Dora   Cleo ─ Dora
subgraph_from_edges(g, E(g)[weight >= 3])
#> ── <igraph> ───────────────────────────────────────────────────────── 17ebfec ──
#> ℹ undirected · named · weighted
#> ℹ 7 vertices · 5 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → vertex: name <chr>, team <chr>, age <dbl>, betweenness <dbl>, community <dbl>
#> → edge:   weight <dbl>
#> 
#> ── Edges (vertex names) ────────────────────────────────────────────────────────
#> [1] Ann ─ Ben    Ben ─ Cleo   Cleo ─ Ezra  Ezra ─ Gus   Fay ─ Hal
```

## Combining attributes

Some operations merge several edges or vertices into one, so their
attributes have to be combined as well.
[`simplify()`](https://r.igraph.org/reference/simplify.md) removes
multi-edges and loops,
[`contract()`](https://r.igraph.org/reference/contract.md) merges
vertices, and
[`as_undirected()`](https://r.igraph.org/reference/as_directed.md)
collapses pairs of directed edges. They all take an argument that says
how to combine attributes, for example by summing weights:

``` r

multi <- make_graph(c("A", "B", "A", "B", "B", "C"), directed = FALSE)
E(multi)$weight <- c(1, 2, 5)
simple <- simplify(multi, edge_attr_combine = list(weight = "sum"))
E(simple)$weight
#> [1] 3 5
```

Grouping vertices with
[`contract()`](https://r.igraph.org/reference/contract.md) works the
same way. Here we merge each team into a single vertex, keep the team
name, and add up the weights of the edges between the teams:

``` r

team_id <- as.integer(factor(V(g)$team))
teams <- contract(
  g,
  team_id,
  vertex_attr_combine = list(team = "first", "ignore")
)
teams <- simplify(
  teams,
  remove_loops = TRUE,
  edge_attr_combine = list(weight = "sum")
)
V(teams)$team
#> [1] "blue" "red"
E(teams)$weight
#> [1] 6
```

See
[`?attribute.combination`](https://r.igraph.org/reference/igraph-attribute-combination.md)
for all the ways attributes can be combined.

## Attributes as data frames

When you want to analyze attributes with other R tools, convert them to
data frames with
[`as_data_frame()`](https://r.igraph.org/reference/graph_from_data_frame.md):

``` r

as_data_frame(g, what = "vertices")
#>      name team age betweenness community
#> Ann   Ann  red  34           6         1
#> Ben   Ben  red  29           0         1
#> Cleo Cleo  red  41           5         1
#> Dora Dora  red  25          12         1
#> Ezra Ezra blue  38          12         2
#> Fay   Fay blue  52           5         2
#> Gus   Gus blue  31           6         2
#> Hal   Hal blue  27           0         2
head(as_data_frame(g, what = "edges"))
#>   from   to weight
#> 1  Ann  Ben      3
#> 2  Ann Cleo      1
#> 3  Ann Dora      2
#> 4  Ben Cleo      5
#> 5 Cleo Dora      1
#> 6 Cleo Ezra      4
```

This is the reverse of
[`graph_from_data_frame()`](https://r.igraph.org/reference/graph_from_data_frame.md),
which we used to build the graph at the start. [Importing, Exporting and
Converting Graphs](https://r.igraph.org/articles/import_export.md)
covers more ways to get graphs into and out of R.

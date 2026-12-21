# Paths, Distances and Flows

``` r

library(igraph)
```

Many questions about networks are questions about paths. How many steps
does it take for information to travel from one person to another? What
is the cheapest route between two cities? How much traffic can a network
carry, and which links would cut it in two? This vignette covers the
igraph functions that answer these questions.

As a running example, we use a small road network between eight
fictional towns. The `weight` of an edge is the travel time in minutes.

``` r

roads <- graph_from_literal(
  Alder - Brightwater:Cove,
  Brightwater - Cove:Dunmore,
  Cove - Elm,
  Dunmore - Elm:Foxley,
  Elm - Glenhaven,
  Foxley - Glenhaven:Hollow,
  Glenhaven - Hollow
)
E(roads)$weight <- c(10, 25, 10, 40, 10, 15, 25, 35, 5, 10, 20)
```

To draw the network, we place the towns by hand and color each road by
its travel time, from yellow for fast roads to dark purple for slow
ones, using the colorblind-friendly viridis palette. We wrap this in a
small function, because we will draw the network several times,
highlighting different parts of it:

``` r

xy <- cbind(
  c(0, 1, 1, 2, 2, 3, 3, 4),
  c(1, 2, 0, 2, 0, 2, 0, 1)
)
# Labels to the left, above, below or to the right of each town
label_side <- c(pi, -pi / 2, pi / 2, -pi / 2, pi / 2, -pi / 2, pi / 2, 0)
time_palette <- hcl.colors(40, "viridis", rev = TRUE)

plot_roads <- function(
  graph,
  edge_width = 4,
  edge_color = time_palette[E(graph)$weight],
  vertex_color = "white",
  time_legend = TRUE,
  ...
) {
  plot(
    graph,
    layout = xy,
    asp = 0,
    xlim = c(-1.25, 1.25),
    ylim = c(-1.6, 1.2),
    edge.color = edge_color,
    edge.width = edge_width,
    vertex.color = vertex_color,
    vertex.size = 8,
    vertex.label.color = "black",
    vertex.label.dist = 2,
    vertex.label.degree = label_side,
    ...
  )
  if (time_legend) {
    legend(
      x = 0,
      y = -1.25,
      xjust = 0.5,
      legend = c(5, 10, 20, 40),
      col = time_palette[c(5, 10, 20, 40)],
      lwd = 4,
      horiz = TRUE,
      bty = "n",
      xpd = TRUE,
      title = "Travel time (minutes)"
    )
  }
}

plot_roads(roads)
```

![](paths_files/figure-html/plot_roads-1.png)

## Shortest paths

A **path** is a sequence of edges that connects a sequence of distinct
vertices. A **shortest path** between two vertices is a path with the
fewest edges or, in a weighted graph, with the smallest total weight.
[`shortest_paths()`](https://r.igraph.org/reference/distances.md)
returns one shortest path from a vertex to one or more other vertices.

``` r

sp <- shortest_paths(roads, from = "Alder", to = "Hollow")
sp$vpath
#> [[1]]
#> ── <vertex sequence> 7/8 · named · from 0ae8c12 ────────────────────────────────
#> [1] Alder       Brightwater Cove        Elm         Dunmore     Foxley     
#> [7] Hollow
```

igraph uses the `weight` edge attribute automatically, so this is the
fastest route, not the one with the fewest edges. Set `weights = NA` to
ignore the weights:

``` r

shortest_paths(roads, from = "Alder", to = "Hollow", weights = NA)$vpath
#> [[1]]
#> ── <vertex sequence> 5/8 · named · from 0ae8c12 ────────────────────────────────
#> [1] Alder       Brightwater Dunmore     Foxley      Hollow
```

With `output = "epath"` you get the edges of the path instead of the
vertices, which is useful for highlighting a path in a plot. Here the
fastest route is drawn with thick lines:

``` r

route <- shortest_paths(roads, from = "Alder", to = "Hollow", output = "epath")$epath[[1]]
plot_roads(roads, edge_width = ifelse(E(roads) %in% route, 8, 1))
```

![](paths_files/figure-html/highlight_path-1.png)

There can be more than one shortest path between two vertices.
[`all_shortest_paths()`](https://r.igraph.org/reference/distances.md)
returns all of them, and
[`k_shortest_paths()`](https://r.igraph.org/reference/k_shortest_paths.md)
returns the `k` shortest paths, including longer ones, ordered by
length:

``` r

all_shortest_paths(roads, from = "Alder", to = "Hollow", weights = NA)$vpaths
#> [[1]]
#> ── <vertex sequence> 5/8 · named · from 0ae8c12 ────────────────────────────────
#> [1] Alder     Cove      Elm       Glenhaven Hollow   
#> 
#> [[2]]
#> ── <vertex sequence> 5/8 · named · from 0ae8c12 ────────────────────────────────
#> [1] Alder       Brightwater Dunmore     Foxley      Hollow
k_paths <- k_shortest_paths(roads, from = "Alder", to = "Hollow", k = 3)
k_paths$vpaths
#> [[1]]
#> ── <vertex sequence> 7/8 · named · from 0ae8c12 ────────────────────────────────
#> [1] Alder       Brightwater Cove        Elm         Dunmore     Foxley     
#> [7] Hollow     
#> 
#> [[2]]
#> ── <vertex sequence> 7/8 · named · from 0ae8c12 ────────────────────────────────
#> [1] Alder       Brightwater Cove        Elm         Glenhaven   Foxley     
#> [7] Hollow     
#> 
#> [[3]]
#> ── <vertex sequence> 6/8 · named · from 0ae8c12 ────────────────────────────────
#> [1] Alder   Cove    Elm     Dunmore Foxley  Hollow
```

Drawing the three fastest routes next to each other shows how they
differ. The first two take 80 minutes each, so both are fastest routes;
[`shortest_paths()`](https://r.igraph.org/reference/distances.md)
returns only one of them. The weighted routes pass through more towns
than the unweighted shortest paths above, because they use the fast
roads.

``` r

par(mfrow = c(1, 3), mar = c(0, 0, 2, 0))
for (i in 1:3) {
  route <- k_paths$epaths[[i]]
  plot_roads(
    roads,
    edge_width = ifelse(E(roads) %in% route, 8, 1),
    main = paste0("Route ", i, ": ", sum(route$weight), " minutes")
  )
}
```

![](paths_files/figure-html/plot_k_shortest-1.png)

### Weights are costs

In all path functions, edge weights are interpreted as **costs**: a path
with a larger total weight is longer. This fits travel times or
distances, but not weights that measure the strength of a relationship,
such as the number of messages two people exchanged. If larger weights
mean “closer”, transform them before computing paths, for example by
taking their inverse:

``` r

distances(g, weights = 1 / E(g)$weight)
```

Which transformation to use depends on what the weights mean. The
inverse keeps ratios: a tie that is twice as strong becomes half as
long. Subtracting the weights from a constant, for example
`max(w) + 1 - w`, keeps differences instead: every additional message
shortens the distance by the same amount. There is no single correct
choice, so pick the one that matches your interpretation of the weights,
and check whether your conclusions change with a different one.

igraph picks an algorithm based on the weights: breadth-first search for
unweighted graphs, Dijkstra’s algorithm for non-negative weights, and
the Bellman-Ford or Johnson algorithm if some weights are negative. You
can choose one explicitly with the `algorithm` argument of
[`distances()`](https://r.igraph.org/reference/distances.md).

## Distances

The length of a shortest path is the **distance** between its endpoints.
[`distances()`](https://r.igraph.org/reference/distances.md) computes
the distances between all pairs of vertices, or between the subsets
given in `vertices` and `to`:

``` r

distances(roads)
#>             Alder Brightwater Cove Dunmore Elm Foxley Glenhaven Hollow
#> Alder           0          10   20      45  30     70        65     80
#> Brightwater    10           0   10      35  20     60        55     70
#> Cove           20          10    0      25  10     50        45     60
#> Dunmore        45          35   25       0  15     25        30     35
#> Elm            30          20   10      15   0     40        35     50
#> Foxley         70          60   50      25  40      0         5     10
#> Glenhaven      65          55   45      30  35      5         0     15
#> Hollow         80          70   60      35  50     10        15      0
distances(roads, vertices = "Alder", to = c("Glenhaven", "Hollow"))
#>       Glenhaven Hollow
#> Alder        65     80
```

In a directed graph, the distance from `u` to `v` is usually different
from the distance from `v` to `u`. The `mode` argument chooses whether
paths follow the edge directions (`"out"`), go against them (`"in"`), or
ignore them (`"all"`). If there is no path between two vertices, their
distance is `Inf`:

``` r

d <- graph_from_literal(A -+ B -+ C, A -+ D)
distances(d, mode = "out")
#>     A   B   C   D
#> A   0   1   2   1
#> B Inf   0   1 Inf
#> C Inf Inf   0 Inf
#> D Inf Inf Inf   0
distances(d, mode = "all")
#>   A B C D
#> A 0 1 2 1
#> B 1 0 1 2
#> C 2 1 0 3
#> D 1 2 3 0
```

### Summaries of distances

Several functions summarize the distances of a graph in a single number
or one number per vertex.

- The **eccentricity** of a vertex is its distance to the vertex
  farthest away from it.
- The **radius** of a graph is the smallest eccentricity, and the
  **diameter** of a graph is the largest.
- The **mean distance** of a graph is the average over all pairs of
  vertices.

``` r

eccentricity(roads)
#>       Alder Brightwater        Cove     Dunmore         Elm      Foxley 
#>          80          70          60          45          50          70 
#>   Glenhaven      Hollow 
#>          65          80
radius(roads)
#> [1] 45
diameter(roads)
#> [1] 80
get_diameter(roads)
#> ── <vertex sequence> 7/8 · named · from 0ae8c12 ────────────────────────────────
#> [1] Alder       Brightwater Cove        Elm         Dunmore     Foxley     
#> [7] Hollow
mean_distance(roads)
#> [1] 36.42857
```

[`distance_table()`](https://r.igraph.org/reference/distances.md) counts
how many pairs of vertices are at each distance. It ignores the weights
and counts steps:

``` r

distance_table(roads)
#> $res
#> [1] 11 10  6  1
#> 
#> $unconnected
#> [1] 0
```

Of the 28 pairs of towns, 11 are connected by a direct road, and no two
towns are more than four steps apart.

These functions are also the basis of distance-based centrality measures
such as [`closeness()`](https://r.igraph.org/reference/closeness.md) and
[`harmonic_centrality()`](https://r.igraph.org/reference/harmonic_centrality.md),
which are described in
[Centrality](https://r.igraph.org/articles/centrality.md).

## All simple paths

Sometimes you need every route between two vertices, not just the
shortest one.
[`all_simple_paths()`](https://r.igraph.org/reference/all_simple_paths.md)
lists all paths that do not visit a vertex twice. The number of such
paths grows very quickly with the size of the graph, so use the `cutoff`
argument to limit the path length on anything but small graphs.

``` r

paths <- all_simple_paths(roads, from = "Alder", to = "Hollow", cutoff = 5)
length(paths)
#> [1] 8
paths[1:3]
#> [[1]]
#> ── <vertex sequence> 6/8 · named · from 0ae8c12 ────────────────────────────────
#> [1] Alder       Brightwater Cove        Elm         Glenhaven   Hollow     
#> 
#> [[2]]
#> ── <vertex sequence> 6/8 · named · from 0ae8c12 ────────────────────────────────
#> [1] Alder       Brightwater Dunmore     Elm         Glenhaven   Hollow     
#> 
#> [[3]]
#> ── <vertex sequence> 6/8 · named · from 0ae8c12 ────────────────────────────────
#> [1] Alder       Brightwater Dunmore     Foxley      Glenhaven   Hollow
```

## Traversal and reachability

Breadth-first search ([`bfs()`](https://r.igraph.org/reference/bfs.md))
and depth-first search
([`dfs()`](https://r.igraph.org/reference/dfs.md)) visit all vertices
that can be reached from a root vertex. They differ in the order in
which they do so. Breadth-first search explores the graph in layers:
first all neighbors of the root, then all their neighbors that have not
been visited yet, and so on. It therefore visits the vertices in the
order of their distance (in steps) from the root. Depth-first search
follows one route as far as it can, and only goes back to try another
branch when it reaches a dead end.

Both functions return the order in which the vertices were visited and,
on request, more information such as the distance from the root or the
parent of each vertex in the search tree.

``` r

res <- bfs(roads, root = "Alder", dist = TRUE, parent = TRUE)
res$order
#> ── <vertex sequence> 8/8 · named · from 0ae8c12 ────────────────────────────────
#> [1] Alder       Brightwater Cove        Dunmore     Elm         Foxley     
#> [7] Glenhaven   Hollow
res$dist
#>       Alder Brightwater        Cove     Dunmore         Elm      Foxley 
#>           0           1           1           2           2           3 
#>   Glenhaven      Hollow 
#>           3           4
res$parent
#> ── <vertex sequence> 8/8 · named · from 0ae8c12 ────────────────────────────────
#>       Alder Brightwater        Cove     Dunmore         Elm      Foxley 
#>        <NA>       Alder       Alder Brightwater        Cove     Dunmore 
#>   Glenhaven      Hollow 
#>         Elm      Foxley
```

``` r

dfs(roads, root = "Alder")$order
#> ── <vertex sequence> 8/8 · named · from 0ae8c12 ────────────────────────────────
#> [1] Alder       Brightwater Cove        Elm         Dunmore     Foxley     
#> [7] Glenhaven   Hollow
```

To get only the set of reachable vertices, use
[`subcomponent()`](https://r.igraph.org/reference/subcomponent.md). In
directed graphs, `mode` again chooses the direction:

``` r

subcomponent(d, "B", mode = "out")
#> ── <vertex sequence> 2/4 · named · from 4babe54 ────────────────────────────────
#> [1] B C
subcomponent(d, "B", mode = "in")
#> ── <vertex sequence> 2/4 · named · from 4babe54 ────────────────────────────────
#> [1] B A
```

[`ego()`](https://r.igraph.org/reference/ego.md) and
[`make_ego_graph()`](https://r.igraph.org/reference/ego.md) return the
vertices, or the subgraph, within a given number of steps (`order`) of a
vertex. Like
[`distance_table()`](https://r.igraph.org/reference/distances.md), they
count steps and ignore the weights.

``` r

ego(roads, order = 1, vertices = "Elm")
#> [[1]]
#> ── <vertex sequence> 4/8 · named · from 0ae8c12 ────────────────────────────────
#> [1] Elm       Cove      Dunmore   Glenhaven
make_ego_graph(roads, order = 2, vertices = "Alder")[[1]]
#> ── <igraph> ───────────────────────────────────────────────────────── ee3b1e1 ──
#> ℹ undirected · named · weighted
#> ℹ 5 vertices · 6 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → vertex: name <chr>
#> → edge:   weight <dbl>
#> 
#> ── Edges (vertex names) ────────────────────────────────────────────────────────
#> [1] Alder ─ Brightwater    Alder ─ Cove           Brightwater ─ Cove    
#> [4] Brightwater ─ Dunmore  Cove ─ Elm             Dunmore ─ Elm
```

The neighborhood of order 1 of Elm consists of Elm itself and the three
towns it has a direct road to. In the plot, these are filled in blue:

``` r

elm_ego <- ego(roads, order = 1, vertices = "Elm")[[1]]
plot_roads(roads, vertex_color = ifelse(V(roads) %in% elm_ego, "lightblue", "white"))
```

![](paths_files/figure-html/plot_ego-1.png)

A graph is **connected** if every vertex can be reached from every other
vertex. [`components()`](https://r.igraph.org/reference/components.md)
splits a graph into its connected parts. For directed graphs,
`mode = "weak"` ignores edge directions and `mode = "strong"` requires
paths in both directions:

``` r

is_connected(roads)
#> [1] TRUE
two_parts <- delete_edges(roads, c("Dunmore|Foxley", "Elm|Glenhaven"))
components(two_parts)
#> $membership
#>       Alder Brightwater        Cove     Dunmore         Elm      Foxley 
#>           1           1           1           1           1           2 
#>   Glenhaven      Hollow 
#>           2           2 
#> 
#> $csize
#> [1] 5 3
#> 
#> $no
#> [1] 2
components(d, mode = "strong")$no
#> [1] 4
```

## Flows and cuts

Think of each edge as a pipe whose **capacity** is the amount that can
pass through it per unit of time. The **maximum flow** between a source
and a target is the largest amount that can be sent from the source to
the target without exceeding any capacity. By default, igraph uses the
`capacity` edge attribute. Here we treat the roads as lanes with
different capacities:

``` r

E(roads)$capacity <- c(4, 2, 3, 1, 3, 2, 1, 1, 3, 2, 2)
flow <- max_flow(roads, source = "Alder", target = "Hollow")
flow$value
#> [1] 2
flow$flow
#>  [1]  2  0  2  0  2 -1  1  1  0  1  1
```

The `flow` component gives the amount on each edge. In undirected graphs
a negative value means that the flow runs against the order of the
edge’s endpoints.

A **cut** is a set of edges whose removal disconnects the source from
the target. By the [max-flow min-cut
theorem](https://en.wikipedia.org/wiki/Max-flow_min-cut_theorem), the
total capacity of the smallest cut equals the maximum flow.
[`min_cut()`](https://r.igraph.org/reference/min_cut.md) returns the cut
itself and the two sides of the partition:

``` r

cut <- min_cut(roads, source = "Alder", target = "Hollow", value_only = FALSE)
cut$value
#> [1] 2
cut$cut
#> ── <edge sequence> 2/11 · vertex names · from 0ae8c12 ──────────────────────────
#> [1] Dunmore ─ Foxley  Elm ─ Glenhaven
cut$partition1
#> ── <vertex sequence> 5/8 · named · from 0ae8c12 ────────────────────────────────
#> [1] Alder       Brightwater Cove        Dunmore     Elm
```

In the plot below, the line width shows the capacity of each road. The
roads of the cut are dashed, and the two sides of the partition are
filled in different colors:

``` r

in_cut <- E(roads) %in% cut$cut
plot_roads(
  roads,
  edge_width = 3 * E(roads)$capacity,
  edge_color = ifelse(in_cut, "firebrick", "grey60"),
  edge.lty = ifelse(in_cut, "dashed", "solid"),
  vertex_color = ifelse(V(roads) %in% cut$partition1, "lightblue", "wheat"),
  time_legend = FALSE
)
```

![](paths_files/figure-html/plot_min_cut-1.png)

### How robust is a network?

Without capacities, every edge counts once, and flows answer questions
about robustness. The **edge connectivity** of a graph is the smallest
number of edges whose removal disconnects it. The **vertex
connectivity** is the same for vertices. With a source and a target,
both functions count the edges or vertices needed to separate those two
vertices.

``` r

edge_connectivity(roads)
#> [1] 2
vertex_connectivity(roads)
#> [1] 2
edge_connectivity(roads, source = "Alder", target = "Hollow")
#> [1] 2
```

The weakest spots are vertices and edges whose removal alone splits the
graph: **articulation points** (also called cut vertices) and
**bridges**.

``` r

g <- make_graph("Zachary")
articulation_points(g)
#> ── <vertex sequence> 1/34 · from 7b77549 ───────────────────────────────────────
#> [1] 1
bridges(g)
#> ── <edge sequence> 1/78 · from 7b77549 ─────────────────────────────────────────
#> [1] 1 ─ 12
```

[`biconnected_components()`](https://r.igraph.org/reference/biconnected_components.md)
splits a graph into the parts that cannot be disconnected by removing a
single vertex. For more on finding densely connected groups, see
[Cliques, Cores and Cohesive
Subgroups](https://r.igraph.org/articles/cohesive_subgroups.md).

## Summary

| Question | Functions |
|----|----|
| Which route connects two vertices? | [`shortest_paths()`](https://r.igraph.org/reference/distances.md), [`all_shortest_paths()`](https://r.igraph.org/reference/distances.md), [`k_shortest_paths()`](https://r.igraph.org/reference/k_shortest_paths.md), [`all_simple_paths()`](https://r.igraph.org/reference/all_simple_paths.md) |
| How far apart are vertices? | [`distances()`](https://r.igraph.org/reference/distances.md), [`eccentricity()`](https://r.igraph.org/reference/eccentricity.md), [`radius()`](https://r.igraph.org/reference/radius.md), [`diameter()`](https://r.igraph.org/reference/diameter.md), [`mean_distance()`](https://r.igraph.org/reference/distances.md), [`distance_table()`](https://r.igraph.org/reference/distances.md) |
| What can be reached from a vertex? | [`bfs()`](https://r.igraph.org/reference/bfs.md), [`dfs()`](https://r.igraph.org/reference/dfs.md), [`subcomponent()`](https://r.igraph.org/reference/subcomponent.md), [`ego()`](https://r.igraph.org/reference/ego.md), [`components()`](https://r.igraph.org/reference/components.md) |
| How much can flow through the network? | [`max_flow()`](https://r.igraph.org/reference/max_flow.md), [`min_cut()`](https://r.igraph.org/reference/min_cut.md) |
| How easily does the network fall apart? | [`edge_connectivity()`](https://r.igraph.org/reference/edge_connectivity.md), [`vertex_connectivity()`](https://r.igraph.org/reference/vertex_connectivity.md), [`articulation_points()`](https://r.igraph.org/reference/articulation_points.md), [`bridges()`](https://r.igraph.org/reference/articulation_points.md) |

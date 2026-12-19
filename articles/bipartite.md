# Bipartite Networks

``` r

library(igraph)
```

A **bipartite** (or two-mode) network has two kinds of vertices, and
edges only connect vertices of different kinds. Examples are people and
the events they attend, authors and the papers they write, or plants and
their pollinators. In igraph, a bipartite graph is an ordinary graph
with a logical vertex attribute called `type` that tells the two kinds
apart.

## Creating bipartite graphs

The most common source of bipartite data is a **biadjacency matrix**
(also called an incidence matrix). Its rows are the vertices of one
kind, its columns the vertices of the other kind, and a non-zero entry
means that the two are connected.

As an example, we use a small, made-up dataset of five people and the
four clubs they belong to.

``` r

membership_matrix <- matrix(
  c(
    1, 1, 0, 0,
    1, 0, 1, 0,
    0, 1, 1, 0,
    0, 0, 1, 1,
    0, 0, 0, 1
  ),
  nrow = 5,
  byrow = TRUE,
  dimnames = list(
    c("Ada", "Bo", "Cy", "Di", "Ed"),
    c("chess", "choir", "hiking", "rowing")
  )
)
membership_matrix
#>     chess choir hiking rowing
#> Ada     1     1      0      0
#> Bo      1     0      1      0
#> Cy      0     1      1      0
#> Di      0     0      1      1
#> Ed      0     0      0      1

g <- graph_from_biadjacency_matrix(membership_matrix)
g
#> ── <igraph> ───────────────────────────────────────────────────────── 1c16fe0 ──
#> ℹ undirected · named · bipartite
#> ℹ 9 vertices · 9 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → vertex: type <lgl>, name <chr>
#> 
#> ── Edges (vertex names) ────────────────────────────────────────────────────────
#> [1] Ada ─ chess  Bo ─ chess   Ada ─ choir  Cy ─ choir   Bo ─ hiking 
#> [6] Cy ─ hiking  Di ─ hiking  Di ─ rowing  Ed ─ rowing
V(g)$type
#> [1] FALSE FALSE FALSE FALSE FALSE  TRUE  TRUE  TRUE  TRUE
```

The rows become the vertices with `type` `FALSE` and the columns the
vertices with `type` `TRUE`. If the matrix contains counts or weights,
use `weighted = TRUE` to store them in the `weight` edge attribute.

Bipartite data also often comes as an edge list, for example a data
frame with one row per membership. Create the graph with
[`graph_from_data_frame()`](https://r.igraph.org/reference/graph_from_data_frame.md),
then set the `type` attribute yourself:

``` r

memberships <- data.frame(
  person = c("Ada", "Ada", "Bo", "Bo", "Cy", "Cy", "Di", "Di", "Ed"),
  club = c("chess", "choir", "chess", "hiking", "choir", "hiking", "hiking", "rowing", "rowing")
)
g2 <- graph_from_data_frame(memberships, directed = FALSE)
V(g2)$type <- V(g2)$name %in% memberships$club
is_bipartite(g2)
#> [1] TRUE
```

> ⚠️ **Make sure that the names of the two kinds of vertices do not
> overlap.** If a person and a club had the same name,
> [`graph_from_data_frame()`](https://r.igraph.org/reference/graph_from_data_frame.md)
> would silently merge them into one vertex, without a warning. The
> `type` assignment above would then mark that vertex as a club, and
> [`is_bipartite()`](https://r.igraph.org/reference/is_bipartite.md)
> would still return `TRUE`, because it only checks that the `type`
> attribute exists. Check for shared names with
> [`intersect()`](https://rdrr.io/r/base/sets.html) before you build the
> graph, and add a prefix such as `"club:"` to one kind of names if
> needed:

``` r

intersect(memberships$person, memberships$club)
#> character(0)
```

[`make_bipartite_graph()`](https://r.igraph.org/reference/make_bipartite_graph.md)
creates a bipartite graph from a `type` vector and a vector of edges
given as vertex IDs. For simulations,
[`sample_bipartite_gnp()`](https://r.igraph.org/reference/sample_bipartite_gnm.md)
and
[`sample_bipartite_gnm()`](https://r.igraph.org/reference/sample_bipartite_gnm.md)
generate random bipartite graphs.

## Checking and finding the two groups

[`is_bipartite()`](https://r.igraph.org/reference/is_bipartite.md)
checks whether a graph has a `type` attribute. It does not check whether
the edges respect that attribute. To find out whether the vertices of an
arbitrary graph *can* be split into two groups, use
[`bipartite_mapping()`](https://r.igraph.org/reference/bipartite_mapping.md):

``` r

bipartite_mapping(make_ring(6))
#> $res
#> [1] TRUE
#> 
#> $type
#> [1] FALSE  TRUE FALSE  TRUE FALSE  TRUE
bipartite_mapping(make_ring(5))
#> $res
#> [1] FALSE
#> 
#> $type
#> logical(0)
```

A graph can be split this way if and only if it contains no cycle of odd
length.

## Plotting

[`layout_as_bipartite()`](https://r.igraph.org/reference/layout_as_bipartite.md)
puts the two groups in two rows and tries to minimize the number of edge
crossings. Giving the two kinds of vertices different shapes or colors
makes the plot easier to read. For rectangles, `vertex.size` sets the
width and `vertex.size2` the height, so the width can grow with the
length of the label to make the club names fit:

``` r

plot(
  g,
  layout = layout_as_bipartite(g),
  vertex.shape = ifelse(V(g)$type, "rectangle", "circle"),
  vertex.color = ifelse(V(g)$type, "gold", "skyblue"),
  vertex.size = ifelse(V(g)$type, 6 * nchar(V(g)$name), 25),
  vertex.size2 = 20,
  vertex.label.cex = 0.8,
  vertex.label.color = "black"
)
```

![](bipartite_files/figure-html/plot-1.png)

`vertex.size` sets the width of the boxes, `vertex.size2` their height,
and `vertex.label.cex` the size of the labels; adjust them together
until the labels fit.

## Projections

Many methods are designed for one-mode networks. A common way to apply
them to bipartite data is to **project** the network onto one of its two
groups. In the projection onto the people, two people are connected if
they share at least one club. In the projection onto the clubs, two
clubs are connected if they share at least one member.

``` r

proj <- bipartite_projection(g)
proj$proj1
#> ── <igraph> ───────────────────────────────────────────────────────── f451339 ──
#> ℹ undirected · named · weighted
#> ℹ 5 vertices · 6 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → vertex: name <chr>
#> → edge:   weight <dbl>
#> 
#> ── Edges (vertex names) ────────────────────────────────────────────────────────
#> [1] Ada ─ Bo  Ada ─ Cy  Bo ─ Cy   Bo ─ Di   Cy ─ Di   Di ─ Ed
proj$proj2
#> ── <igraph> ───────────────────────────────────────────────────────── 015e89e ──
#> ℹ undirected · named · weighted
#> ℹ 4 vertices · 4 edges
#> 
#> ── Attributes ──────────────────────────────────────────────────────────────────
#> → vertex: name <chr>
#> → edge:   weight <dbl>
#> 
#> ── Edges (vertex names) ────────────────────────────────────────────────────────
#> [1] chess ─ choir    chess ─ hiking   choir ─ hiking   hiking ─ rowing
```

`proj1` contains the vertices with `type` `FALSE` (here: people) and
`proj2` the vertices with `type` `TRUE` (here: clubs). The `weight`
attribute of a projection counts how many neighbors the two vertices
share. Use `which = "false"` or `which = "true"` to compute only one
projection.

The projection can also be computed with matrix multiplication. If `B`
is the biadjacency matrix, `B %*% t(B)` counts the shared clubs of every
pair of people and `t(B) %*% B` counts the shared members of every pair
of clubs. This is handy if you need the counts directly:

``` r

B <- as_biadjacency_matrix(g)
B %*% t(B)
#>     Ada Bo Cy Di Ed
#> Ada   2  1  1  0  0
#> Bo    1  2  1  1  0
#> Cy    1  1  2  1  0
#> Di    0  1  1  2  1
#> Ed    0  0  0  1  1
```

The diagonal holds the number of clubs each person belongs to, that is,
their degree in the bipartite graph.

Projections lose information. In the projection onto the people, a club
with ten members creates as many edges as ten clubs with two members
each, and it is no longer visible who met in which club. Large groups
produce dense cliques in the projection, which inflates measures such as
density and transitivity. Keep this in mind when you interpret
statistics computed on a projection, and consider analyzing the
bipartite graph directly where you can. Breiger (1974) is the classic
discussion of how the two projections of a bipartite network, of people
linked by groups and of groups linked by people, complement each other.

## Analyzing bipartite graphs directly

Many igraph functions work on bipartite graphs as they are. Degrees tell
you how many clubs a person belongs to and how many members a club has:

``` r

degree(g)
#>    Ada     Bo     Cy     Di     Ed  chess  choir hiking rowing 
#>      2      2      2      2      1      2      2      3      2
```

Since the `type` attribute is an ordinary vertex attribute, you can use
it to look at one group at a time:

``` r

degree(g, V(g)[type])
#>  chess  choir hiking rowing 
#>      2      2      3      2
degree(g, V(g)[!type])
#> Ada  Bo  Cy  Di  Ed 
#>   2   2   2   2   1
```

Some measures need to be adapted to the bipartite case. For example, a
bipartite graph contains no triangles at all, so
[`transitivity()`](https://r.igraph.org/reference/transitivity.md) is
always zero. Similarly,
[`edge_density()`](https://r.igraph.org/reference/edge_density.md)
divides by the number of all possible vertex pairs, while in a bipartite
graph only pairs of vertices of different kinds can be connected. The
density of a bipartite graph is therefore better computed by hand:

``` r

n_people <- sum(!V(g)$type)
n_clubs <- sum(V(g)$type)
ecount(g) / (n_people * n_clubs)
#> [1] 0.45
```

### Matchings

A **matching** is a set of edges that do not share a vertex. In a
bipartite graph, a maximum matching pairs up as many vertices of the two
groups as possible, for example to assign each person to a different
club as its representative.

``` r

m <- max_bipartite_match(g)
m$matching_size
#> [1] 4
m$matching
#>      Ada       Bo       Cy       Di       Ed    chess    choir   hiking 
#>  "chess" "hiking"  "choir" "rowing"       NA    "Ada"     "Cy"     "Bo" 
#>   rowing 
#>     "Di"
```

`matching_size` is the number of pairs, and `matching` gives the partner
of every vertex, or `NA` if it has none. Here, Ada represents chess, Bo
hiking, Cy the choir and Di rowing. Ed is left out: his only club is
rowing, and Di represents it already. With five people and four clubs,
at least one person has to be left out.

A maximum matching is often not unique. Ada could represent the choir,
Bo chess, Cy hiking and Ed rowing instead, with Di left out.
[`max_bipartite_match()`](https://r.igraph.org/reference/matching.md)
returns one of the possible solutions. If the graph has a `weight` edge
attribute, it finds the matching with the largest total weight among all
maximum matchings, for example to take into account how much each person
likes each club.

## Summary

| Task | Function |
|----|----|
| Create from a biadjacency matrix | [`graph_from_biadjacency_matrix()`](https://r.igraph.org/reference/graph_from_biadjacency_matrix.md) |
| Create from types and edges | [`make_bipartite_graph()`](https://r.igraph.org/reference/make_bipartite_graph.md) |
| Random bipartite graphs | [`sample_bipartite_gnp()`](https://r.igraph.org/reference/sample_bipartite_gnm.md), [`sample_bipartite_gnm()`](https://r.igraph.org/reference/sample_bipartite_gnm.md) |
| Check or find the two groups | [`is_bipartite()`](https://r.igraph.org/reference/is_bipartite.md), [`bipartite_mapping()`](https://r.igraph.org/reference/bipartite_mapping.md) |
| Plot | [`layout_as_bipartite()`](https://r.igraph.org/reference/layout_as_bipartite.md) |
| Project onto one group | [`bipartite_projection()`](https://r.igraph.org/reference/bipartite_projection.md) |
| Convert back to a matrix | [`as_biadjacency_matrix()`](https://r.igraph.org/reference/as_biadjacency_matrix.md) |
| Maximum matching | [`max_bipartite_match()`](https://r.igraph.org/reference/matching.md) |

## References

Breiger, R. L. (1974). The duality of persons and groups. *Social
Forces*, 53(2), 181–190. <https://doi.org/10.2307/2576011>

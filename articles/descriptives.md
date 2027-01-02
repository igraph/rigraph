# Descriptive Statistics for Graphs

``` r

library(igraph)
```

Before analyzing a network in depth, it helps to describe it with a few
summary statistics: how many vertices and edges it has, how dense it is,
how far apart its vertices are, and how clustered it is. This vignette
introduces the most common of these statistics.

We use the karate club network. It records the friendships between 34
members of a university karate club, studied by Wayne Zachary in the
1970s (see [Zachary’s karate
club](https://en.wikipedia.org/wiki/Zachary%27s_karate_club) on
Wikipedia).

``` r

karate <- make_graph("Zachary")
set.seed(42)
xy <- layout_with_fr(karate)
plot(karate, layout = xy, vertex.size = 10, vertex.label.cex = 0.8)
```

![](descriptives_files/figure-html/graph-1.png)

## Size and density

The number of vertices is called the **order** of a graph and the number
of edges its **size**.
[`gorder()`](https://r.igraph.org/reference/gorder.md) and
[`gsize()`](https://r.igraph.org/reference/gsize.md) return them.
[`vcount()`](https://r.igraph.org/reference/gorder.md) and
[`ecount()`](https://r.igraph.org/reference/gsize.md) are synonyms that
return exactly the same numbers; they are the names you will see most
often in igraph code.

``` r

gorder(karate)
#> [1] 34
gsize(karate)
#> [1] 78
vcount(karate)
#> [1] 34
ecount(karate)
#> [1] 78
```

The **density** of a graph is the fraction of all possible edges that
are present. It is 0 for a graph without edges and 1 for a complete
graph.

``` r

edge_density(make_empty_graph(10, directed = TRUE))
#> [1] 0
edge_density(karate)
#> [1] 0.1390374
edge_density(make_full_graph(10))
#> [1] 1
```

![](descriptives_files/figure-html/density_plot-1.png)

Density is hard to compare between graphs with different numbers of
vertices. In most real networks, the number of contacts per vertex does
not grow with the number of vertices, so larger networks tend to have
lower densities.

The **degree** of a vertex is the number of edges attached to it. The
**average degree**, `mean(degree(g))`, is often a more useful number to
compare than the density. Degrees are usually skewed: a few vertices
have many more contacts than the rest, which pulls the mean up. The
**median degree** is less affected by these vertices, so it is worth
looking at both:

``` r

mean(degree(karate))
#> [1] 4.588235
median(degree(karate))
#> [1] 3
```

## Distances

A **shortest path** between two vertices is a path that connects them
with as few edges as possible. Its length is the **distance** between
the two vertices.

``` r

shortest_paths(karate, from = 1, to = 34)$vpath
#> [[1]]
#> ── <vertex sequence> 3/34 · from e0600a9 ───────────────────────────────────────
#> [1]  1  9 34
distances(karate, vertices = 1, to = 34)
#>      [,1]
#> [1,]    2
```

![](descriptives_files/figure-html/karate_shortest_path-1.png)

Two summaries of all distances in a graph are the **mean distance**, the
average over all pairs of vertices, and the **diameter**, the largest
distance.

``` r

mean_distance(karate)
#> [1] 2.4082
diameter(karate)
#> [1] 5
```

On average, two members of the karate club are fewer than three steps
apart. This is typical for social networks and is often called the
**small-world** property.

These statistics are only well defined if every vertex can be reached
from every other vertex, that is, if the graph is **connected**.
[`is_connected()`](https://r.igraph.org/reference/components.md) checks
this, and
[`count_components()`](https://r.igraph.org/reference/components.md)
counts the connected parts;
[`components()`](https://r.igraph.org/reference/components.md) returns
them:

``` r

is_connected(karate)
#> [1] TRUE
count_components(karate)
#> [1] 1
```

For more on paths, distances and connectivity, see [Paths, Distances and
Flows](https://r.igraph.org/articles/paths.md).

## Transitivity

**Transitivity**, also known as the **clustering coefficient**, measures
how likely it is that two neighbors of a vertex are also neighbors of
each other. In a social network: how likely is it that two of my friends
are friends as well?

Transitivity is defined using two small patterns:

- A **connected triple** is a vertex together with two of its neighbors,
  that is, a path of length two. It is *open* if the two neighbors are
  not connected, and *closed* if they are.
- A **triangle** is a set of three vertices that are all connected to
  each other. It contains three closed triples, one centered at each of
  its vertices.

![](descriptives_files/figure-html/triples-1.png)

The **global transitivity** is the fraction of connected triples that
are closed, which equals three times the number of triangles divided by
the number of connected triples. The **local transitivity** of a vertex
is the fraction of pairs of its neighbors that are connected.

``` r

transitivity(karate, type = "global")
#> [1] 0.2556818
transitivity(karate, type = "local", isolates = "zero")
#>  [1] 0.1500000 0.3333333 0.2444444 0.6666667 0.6666667 0.5000000 0.5000000
#>  [8] 1.0000000 0.5000000 0.0000000 0.6666667 0.0000000 1.0000000 0.6000000
#> [15] 1.0000000 1.0000000 1.0000000 1.0000000 1.0000000 0.3333333 1.0000000
#> [22] 1.0000000 1.0000000 0.4000000 0.3333333 0.3333333 1.0000000 0.1666667
#> [29] 0.3333333 0.6666667 0.5000000 0.2000000 0.1969697 0.1102941
```

Vertices with fewer than two neighbors have no pairs of neighbors, so
their local transitivity is undefined. `isolates = "zero"` reports zero
for them instead of `NaN`.

To judge whether a transitivity of 0.26 is high, compare it with a
random graph of the same size and density. In such a graph, the
probability that two neighbors of a vertex are connected is the same as
for any other pair of vertices, so the expected transitivity equals the
density, here 0.14. For a small graph, the value of a single random
graph can vary considerably around this expectation, so we average over
100 of them:

``` r

set.seed(1)
random_transitivity <- replicate(100, {
  random <- sample_gnm(n = gorder(karate), m = gsize(karate))
  transitivity(random)
})
mean(random_transitivity)
#> [1] 0.1303122
```

The karate network is much more clustered than a random network, a
property that is shared by most social networks.

## Assortativity

**Assortativity** measures whether vertices tend to be connected to
vertices that are similar to them. “Similar” refers to a property that
you choose, for example the degree, the age of a person, or the team
they belong to. Assortativity ranges from -1 to 1. Positive values mean
that similar vertices are connected more often than expected by chance,
negative values that dissimilar vertices are.
[`assortativity_degree()`](https://r.igraph.org/reference/assortativity.md)
uses the degree as the property to compare:

``` r

assortativity_degree(karate)
#> [1] -0.4756131
```

The negative value shows that the members with many friends tend to be
friends with members who have few.
[`assortativity()`](https://r.igraph.org/reference/assortativity.md) and
[`assortativity_nominal()`](https://r.igraph.org/reference/assortativity.md)
do the same for numeric and categorical vertex attributes.

## Reciprocity, dyads and triads

The following statistics are designed for directed graphs. For
illustration, we use a random directed graph.

``` r

set.seed(2)
g <- sample_gnp(100, 0.05, directed = TRUE)
```

**Reciprocity** is the fraction of edges that are reciprocated, that is,
edges from `u` to `v` for which the edge from `v` to `u` also exists.

``` r

reciprocity(g)
#> [1] 0.05668016
```

In this random graph, about 6% of the edges are reciprocated, which is
close to the edge probability of 5%. In social networks, reciprocity is
usually much higher: if I name you as a friend, you are likely to name
me too.

### Dyad census

The **dyad census** classifies every pair of vertices into one of three
groups: **mutual** (edges in both directions), **asymmetric** (an edge
in one direction only), and **null** (no edge).

![](descriptives_files/figure-html/dyads-1.png)

``` r

dyad_census(g)
#> $mut
#> [1] 14
#> 
#> $asym
#> [1] 466
#> 
#> $null
#> [1] 4470
```

### Triad census

The **triad census** extends this idea to triples of vertices. In a
directed graph, there are 16 different ways in which three vertices can
be connected:

![The 16 types of triads in a directed graph.](triad_census.jpg)

The 16 types of triads in a directed graph.

The triads are labeled using the MAN convention: the first digit is the
number of **M**utual pairs, the second the number of **A**symmetric
pairs, and the third the number of **N**ull pairs. A letter
distinguishes triads with the same numbers: **D**own, **U**p, **C**yclic
or **T**ransitive.

As an example, take the triad below, in which A points to B and C, and B
points to C:

``` r

triad <- make_graph(~ A -+ B, A -+ C, B -+ C)
```

![](descriptives_files/figure-html/triad_030T_plot-1.png)

None of its three pairs is mutual, all three are asymmetric, and none is
null, so its digits are 0, 3 and 0. There are two triads with these
digits, a cycle and the one shown here, which is transitive: A reaches C
both directly and through B. Its label is therefore **030T**, and
[`triad_census()`](https://r.igraph.org/reference/triad_census.md)
counts it in the corresponding position:

``` r

triad_census(triad)
#>  [1] 0 0 0 0 0 0 0 0 1 0 0 0 0 0 0 0
```

``` r

triad_census(g)
#>  [1] 119012  37382   1110    949    932   1924    113    119    106     27
#> [11]      3      1      6     15      1      0
```

[`triad_census()`](https://r.igraph.org/reference/triad_census.md)
returns the counts in the same order as the figure. Comparing them with
the counts in random graphs shows which configurations are more or less
common than expected. This is the idea behind motif analysis, described
in [Cliques, Cores and Cohesive
Subgroups](https://r.igraph.org/articles/cohesive_subgroups.md).

## Degree distributions

The **degree distribution** of a graph is the fraction of vertices with
degree 0, 1, 2, and so on.
[`degree_distribution()`](https://r.igraph.org/reference/degree.md)
computes it. The first element of the result is the fraction of vertices
with degree 0.

In a random graph in which every edge is present with the same
probability
([`sample_gnp()`](https://r.igraph.org/reference/sample_gnp.md)), most
vertices have a degree close to the average, and the distribution is
approximately Poisson.

``` r

set.seed(3)
gnp <- sample_gnp(1000, 0.01)
dd <- degree_distribution(gnp)
plot(
  seq_along(dd) - 1,
  dd,
  type = "h",
  xlab = "Degree",
  ylab = "Fraction of vertices",
  main = "Random graph (G(n, p))"
)
```

![](descriptives_files/figure-html/degree_distribution_gnp-1.png)

In a graph grown by preferential attachment
([`sample_pa()`](https://r.igraph.org/reference/sample_pa.md)), new
vertices are more likely to connect to vertices that already have many
edges. This produces a few vertices with a very high degree and many
vertices with a low degree. The distribution is approximately a power
law, which appears as a straight line on a log-log plot. Networks with
this property are often called **scale-free**.

``` r

set.seed(4)
pa <- sample_pa(1000, power = 1, m = 2, directed = FALSE)
dd <- degree_distribution(pa)
degrees <- seq_along(dd) - 1
keep <- dd > 0
plot(
  degrees[keep],
  dd[keep],
  log = "xy",
  xlab = "Degree",
  ylab = "Fraction of vertices",
  main = "Preferential attachment graph"
)
```

![](descriptives_files/figure-html/degree_distribution_pa-1.png)

[`fit_power_law()`](https://r.igraph.org/reference/fit_power_law.md)
fits a power-law distribution to a degree sequence. Whether a real
network is truly scale-free is often debated, so treat such fits with
care. The graph generators used here are described in [Generators for
Graphs](https://r.igraph.org/articles/graph_generators.md).

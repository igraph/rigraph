# Finding community structure of a graph using the Leiden algorithm of Traag, van Eck & Waltman.

The Leiden algorithm is similar to the Louvain algorithm,
[`cluster_louvain()`](https://r.igraph.org/reference/cluster_louvain.md),
but it is faster, yields higher quality solutions, and guarantees that
all communities are connected.

The algorithm maximizes one of three objective functions, selected with
`objective_function`. Note that the default is `"CPM"`, which requires
choosing a `resolution` that suits the graph: unlike with the other two
objective functions, the default `resolution` of 1 is not a good
starting point. Use `objective_function = "modularity"` to maximize
modularity.

- `"modularity"`: the modularity of the partition, as computed by
  [`modularity()`](https://r.igraph.org/reference/modularity.igraph.md).
  Self-loops are taken into account, and so are edge directions in
  directed graphs. The default `resolution` of 1 gives ordinary
  modularity. Edge weights must not be negative.

- `"CPM"`: the Constant Potts Model. Roughly, it looks for communities
  whose internal edge density is above `resolution`, while the density
  of edges between communities is below it. `resolution` must therefore
  be set to suit the graph. A good starting point is the weighted
  density of the graph, `edge_density(graph, weights = NULL)`, see
  [`edge_density()`](https://r.igraph.org/reference/edge_density.md).
  Unlike modularity, CPM does not suffer from the resolution limit. Edge
  weights may be negative. Edge directions have no impact on the result.

- `"ER"`: the same as CPM, except that `resolution` is measured relative
  to \\p\\, which is approximately the overall weighted density of the
  graph; its exact value is given in the Details section. The default
  `resolution` of 1 thus looks for communities that are denser than the
  graph as a whole. This corresponds to using a multigraph Erdős-Rényi
  \\G(n,p)\\ null model in place of the one used by modularity. Edge
  weights must not be negative. Edge directions have no impact on the
  result.

## Usage

``` r
cluster_leiden(
  graph,
  objective_function = c("CPM", "modularity", "ER"),
  ...,
  weights = NULL,
  resolution = 1,
  resolution_parameter = deprecated(),
  beta = 0.01,
  initial_membership = NULL,
  n_iter = 2,
  vertex_weights = NULL,
  vertex_in_weights = NULL
)
```

## Arguments

- graph:

  The input graph. It may be directed or undirected.

- objective_function:

  The objective function to maximize: `"CPM"`, `"modularity"` or `"ER"`,
  see the description above.

- ...:

  These dots are for future extensions and must be empty.

- weights:

  The weights of the edges. It must be a numeric vector, `NULL` or `NA`.
  If it is `NULL` and the input graph has a ‘weight’ edge attribute,
  then that attribute will be used. If `NULL` and no such attribute is
  present, then the edges will have equal weights. Set this to `NA` if
  the graph has a ‘weight’ edge attribute, but you don't want to use it
  for community detection. A larger edge weight means a stronger
  connection for this function. NaN and infinite weights are not
  allowed, and negative weights are allowed only with `"CPM"`, or with
  `"modularity"` when `vertex_weights` is given.

- resolution:

  The resolution parameter \\\gamma\\ of the objective function. Higher
  resolutions lead to more, smaller communities, while lower resolutions
  lead to fewer, larger communities. The default of 1 is a good starting
  point for `"modularity"` and `"ER"`. With `"CPM"`, always specify it:
  the default of 1 is not a good starting point there, the weighted
  density of the graph is. A warning is given when it is not specified
  with `"CPM"`.

- resolution_parameter:

  **\[deprecated\]** Use `resolution` instead.

- beta:

  Parameter affecting the randomness in the Leiden algorithm. This
  affects only the refinement step of the algorithm.

- initial_membership:

  If provided, the Leiden algorithm will try to improve this provided
  membership. If no argument is provided, the algorithm simply starts
  from the singleton partition.

- n_iter:

  The number of iterations to iterate the Leiden algorithm. Each
  iteration may improve the partition further. With zero or a negative
  number, the algorithm runs until an iteration does not change the
  partition. Note that a later iteration might still find an improvement
  even if a single iteration did not change anything.

- vertex_weights:

  Vertex weights (out-weights for directed graphs) to use in place of
  the ones implied by `objective_function`. Most users do not need this.
  When vertex weights are given, the `"ER"` objective function is not
  available, and the objective function is \$\$Q = \frac{1}{2m}
  \sum\_{ij} \left(A\_{ij} - \gamma' n_i n_j\right) \delta(c_i, c_j)\$\$
  for undirected graphs, where \\n_i\\ are the vertex weights. Directed
  graphs use \\n^\mathrm{out}\_i n^\mathrm{in}\_j\\ and \\1/m\\ instead.
  For `"CPM"`, \\\gamma' = \gamma\\. For `"modularity"`, \\\gamma'\\ is
  \\\gamma\\ divided by the sum of the vertex (out-)weights. When this
  argument is omitted, the weighted (out-)degrees are used for
  `"modularity"` and all ones for `"CPM"`. Unlike `weights`, it does not
  default to a vertex attribute. NaN and infinite vertex weights are not
  allowed.

- vertex_in_weights:

  Vertex in-weights for directed graphs, to be used together with
  `vertex_weights`; must not be given for undirected graphs. When it is
  omitted but `vertex_weights` is given, the in-weights are taken to be
  equal to the out-weights, which effectively ignores edge directions.

## Value

`cluster_leiden()` returns a
[`communities()`](https://r.igraph.org/reference/communities.md) object,
please see the
[`communities()`](https://r.igraph.org/reference/communities.md) manual
page for details. Its `quality` element is the value of the objective
function that the algorithm maximized. For the `"modularity"` objective
function, it equals the modularity of the partition at the same
`resolution`, unless custom vertex weights are used.

## Details

The objective functions are defined as follows for undirected graphs:
and for directed graphs: Here \\A\\ is the weighted adjacency matrix,
\\m\\ is the total edge weight, \\n\\ is the number of vertices, \\k_i\\
is the weighted degree of vertex \\i\\ (\\k^\mathrm{out}\_i\\ and
\\k^\mathrm{in}\_i\\ are its weighted out- and in-degrees), \\\gamma\\
is the value of `resolution`, and \\\delta(c_i, c_j)\\ is 1 if vertices
\\i\\ and \\j\\ are in the same community and 0 otherwise. The objective
functions are equivalent for an undirected graph and for the directed
graph obtained by replacing each edge, including self-loops, with two
mutual directed edges.

The Leiden algorithm consists of three phases: (1) local moving of
vertices, (2) refinement of the partition and (3) aggregation of the
network based on the refined partition, using the non-refined partition
to create an initial partition for the aggregate network. In the local
move procedure in the Leiden algorithm, only vertices whose neighborhood
has changed are visited. The refinement is done by restarting from a
singleton partition within each cluster and gradually merging the
subclusters. When aggregating, a single cluster may then be represented
by several vertices (which are the subclusters identified in the
refinement).

The Leiden algorithm provides several guarantees. The Leiden algorithm
is typically iterated: the output of one iteration is used as the input
for the next iteration. At each iteration all clusters are guaranteed to
be connected and well-separated. After an iteration in which nothing has
changed, all vertices and some parts are guaranteed to be locally
optimally assigned. Finally, asymptotically, all subsets of all clusters
are guaranteed to be locally optimally assigned. For more details,
please see Traag, Waltman & van Eck (2019).

## Related documentation in the C library

[`community_leiden()`](https://igraph.org/c/html/1.0.1/igraph-Community.html#igraph_community_leiden),
[`community_leiden_simple()`](https://igraph.org/c/html/1.0.1/igraph-Community.html#igraph_community_leiden_simple),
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

Traag, V. A., Waltman, L., & van Eck, N. J. (2019). From Louvain to
Leiden: guaranteeing well-connected communities. Scientific Reports,
9(1), 5233.
[doi:10.1038/s41598-019-41695-z](https://doi.org/10.1038/s41598-019-41695-z)

Traag, V. A., Van Dooren, P., & Nesterov, Y. (2011). Narrow scope for
resolution-limit-free community detection. Physical Review E, 84,
016114.
[doi:10.1103/PhysRevE.84.016114](https://doi.org/10.1103/PhysRevE.84.016114)

## See also

See [`communities()`](https://r.igraph.org/reference/communities.md) for
extracting the membership, modularity scores, etc. from the results.

Community detection:
[`as_membership()`](https://r.igraph.org/reference/as_membership.md),
[`cluster_edge_betweenness()`](https://r.igraph.org/reference/cluster_edge_betweenness.md),
[`cluster_fast_greedy()`](https://r.igraph.org/reference/cluster_fast_greedy.md),
[`cluster_fluid_communities()`](https://r.igraph.org/reference/cluster_fluid_communities.md),
[`cluster_infomap()`](https://r.igraph.org/reference/cluster_infomap.md),
[`cluster_label_prop()`](https://r.igraph.org/reference/cluster_label_prop.md),
[`cluster_leading_eigen()`](https://r.igraph.org/reference/cluster_leading_eigen.md),
[`cluster_louvain()`](https://r.igraph.org/reference/cluster_louvain.md),
[`cluster_optimal()`](https://r.igraph.org/reference/cluster_optimal.md),
[`cluster_spinglass()`](https://r.igraph.org/reference/cluster_spinglass.md),
[`cluster_walktrap()`](https://r.igraph.org/reference/cluster_walktrap.md),
[`compare()`](https://r.igraph.org/reference/compare.md),
[`groups()`](https://r.igraph.org/reference/groups.md),
[`make_clusters()`](https://r.igraph.org/reference/make_clusters.md),
[`membership()`](https://r.igraph.org/reference/communities.md),
[`modularity.igraph()`](https://r.igraph.org/reference/modularity.igraph.md),
[`plot_dendrogram()`](https://r.igraph.org/reference/plot_dendrogram.communities.md),
[`split_join_distance()`](https://r.igraph.org/reference/split_join_distance.md),
[`voronoi_cells()`](https://r.igraph.org/reference/voronoi_cells.md)

## Author

Vincent Traag

## Examples

``` r
# Zachary's karate club network, with edge weights
data(karate, package = "igraphdata")

# Modularity, with the default resolution of 1.
# The "weight" edge attribute is used automatically.
set.seed(1)
ldc <- cluster_leiden(karate, objective_function = "modularity")
#> This graph was created by an old(er) igraph version.
#> ℹ Call `upgrade_graph()` on it to use with the current igraph version.
#> For now we convert it on the fly...
sizes(ldc)
#> Community sizes
#>  1  2  3  4 
#> 11  5 12  6 
ldc$quality # the modularity of the partition
#> [1] 0.4449036
plot(ldc, karate)


# CPM needs a resolution that suits the graph.
# The weighted density is a starting point,
# lower values give larger communities.
density <- edge_density(karate, weights = NULL)
set.seed(1)
sizes(cluster_leiden(karate, "CPM", resolution = density))
#> Community sizes
#>  1  2  3  4  5  6  7  8  9 
#>  9  5 11  1  1  1  1  1  4 
set.seed(1)
cpm <- cluster_leiden(karate, "CPM", resolution = density / 4)
# These two communities are the two factions that the club split into
table(membership(cpm), V(karate)$Faction)
#>    
#>      1  2
#>   1 16  0
#>   2  0 18

# ER measures the resolution relative to the weighted density of the graph
set.seed(1)
er <- cluster_leiden(karate, "ER")
sizes(er)
#> Community sizes
#>  1  2  3  4  5  6  7  8  9 10 
#>  9  5 13  1  1  1  1  1  1  1 
er$quality # the value of the objective function
#> [1] 0.5093021

# A directed graph: a food web, with carbon flows as edge weights.
# Directed modularity takes edge directions into account,
# and finds different communities than when they are ignored.
data(foodwebs, package = "igraphdata")
cypress <- foodwebs$cypwet
set.seed(1)
directed <- cluster_leiden(cypress, "modularity")
#> This graph was created by an old(er) igraph version.
#> ℹ Call `upgrade_graph()` on it to use with the current igraph version.
#> For now we convert it on the fly...
set.seed(1)
undirected <- cluster_leiden(
  as_undirected(cypress, mode = "each"),
  "modularity"
)
table(directed = membership(directed), undirected = membership(undirected))
#>         undirected
#> directed  1  2  3
#>        1 46 12  0
#>        2  1  8  0
#>        3  0  0  4
```

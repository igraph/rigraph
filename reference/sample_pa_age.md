# Generate an evolving random graph with preferential attachment and aging

This function creates a random graph by simulating its evolution. Each
time a new vertex is added it creates a number of links to old vertices
and the probability that an old vertex is cited depends on its in-degree
(preferential attachment) and age.

## Usage

``` r
sample_pa_age(
  n,
  pa_exp,
  aging_exp,
  m = NULL,
  ...,
  aging_bin = 300,
  out_dist = NULL,
  out_seq = NULL,
  out_pref = FALSE,
  directed = TRUE,
  zero_deg_appeal = 1,
  zero_age_appeal = 0,
  deg_coef = 1,
  age_coef = 1,
  time_window = NULL,
  pa.exp = deprecated(),
  aging.exp = deprecated()
)

pa_age(
  n,
  pa_exp,
  aging_exp,
  m = NULL,
  ...,
  aging_bin = 300,
  out_dist = NULL,
  out_seq = NULL,
  out_pref = FALSE,
  directed = TRUE,
  zero_deg_appeal = 1,
  zero_age_appeal = 0,
  deg_coef = 1,
  age_coef = 1,
  time_window = NULL,
  pa.exp = deprecated(),
  aging.exp = deprecated()
)
```

## Arguments

- n:

  The number of vertices in the graph.

- pa_exp:

  The preferential attachment exponent, see the details below.

- aging_exp:

  The exponent of the aging, usually a non-positive number, see details
  below.

- m:

  The number of edges each new vertex creates (except the very first
  vertex). This argument is used only if both the `out_dist` and
  `out_seq` arguments are NULL.

- ...:

  These dots are for future extensions and must be empty.

- aging_bin:

  The number of bins to use for measuring the age of vertices. The
  actual number of bins may be smaller, see details below.

- out_dist:

  The discrete distribution to generate the number of edges to add in
  each time step if `out_seq` is NULL. See details below.

- out_seq:

  The number of edges to add in each time step, a vector containing as
  many elements as the number of vertices. See details below.

- out_pref:

  Logical, whether to also include edges initiated by the vertex as a
  basis of preferential attachment. See details below.

- directed:

  Logical, whether to generate a directed graph. See details below.

- zero_deg_appeal:

  The degree-dependent part of the ‘attractiveness’ of the vertices with
  no adjacent edges. See also details below.

- zero_age_appeal:

  A constant added to the age-dependent part of the ‘attractiveness’ of
  every vertex, regardless of its age. It is usually zero. It is not
  supported when `time_window` is given. See details below.

- deg_coef:

  The coefficient of the degree-dependent ‘attractiveness’. It is not
  supported when `time_window` is given. See details below.

- age_coef:

  The coefficient of the age-dependent part of the ‘attractiveness’. It
  is not supported when `time_window` is given. See details below.

- time_window:

  Integer constant. If not NULL, only edges added in the last
  `time_window` time steps are counted as a basis of the preferential
  attachment. See also details below.

- pa.exp:

  **\[deprecated\]** Use `pa_exp` instead.

- aging.exp:

  **\[deprecated\]** Use `aging_exp` instead.

## Value

A new graph.

## Details

This is a discrete time step model of a growing graph. We start with a
network containing a single vertex (and no edges) in the first time
step. Then in each time step (starting with the second) a new vertex is
added and it initiates a number of edges to the old vertices in the
network. The probability that an old vertex is connected to is
proportional to \$\$P\[i\] \sim (c\cdot k_i^\alpha+a)(d\cdot
l_i^\beta+b)\$\$.

Here \\k_i\\ is the in-degree of vertex \\i\\ in the current time step
and \\l_i\\ is the age of vertex \\i\\. The age is measured in bins, not
in single time steps: it is 1 when the vertex is added, and it increases
by one after every `floor(n / aging_bin) + 1` time steps. Because of
this rounding, vertices may reach fewer than `aging_bin` different ages.
For example, `n = 10000` and `aging_bin = 1000` give bins of 11 time
steps, and thus only 910 bins.

\\c\\, \\\alpha\\, \\a\\, \\d\\, \\\beta\\ and \\b\\ are parameters and
they can be set via the following arguments: `pa_exp` (\\\alpha\\,
mandatory argument), `aging_exp` (\\\beta\\, mandatory argument),
`zero_deg_appeal` (\\a\\, optional, the default value is 1),
`zero_age_appeal` (\\b\\, optional, the default is 0), `deg_coef`
(\\c\\, optional, the default is 1), and `age_coef` (\\d\\, optional,
the default is 1).

The number of edges initiated in each time step is governed by the `m`,
`out_seq` and `out_pref` parameters. If `out_seq` is given then it is
interpreted as a vector giving the number of edges to be added in each
time step. It should be of length `n` (the number of vertices), and its
first element will be ignored. If `out_seq` is not given (or NULL) and
`out_dist` is given then it will be used as a discrete probability
distribution to generate the number of edges. Its first element gives
the probability that zero edges are added at a time step, the second
element is the probability that one edge is added, etc. (`out_dist`
should contain non-negative numbers, but if they don't sum up to 1, they
will be normalized to sum up to 1. This behavior is similar to the
`prob` argument of the `sample` command.)

By default a directed graph is generated, but it `directed` is set to
`FALSE` then an undirected is created. Even if an undirected graph is
generated \\k_i\\ denotes only the adjacent edges not initiated by the
vertex itself except if `out_pref` is set to `TRUE`.

If the `time_window` argument is given (and not NULL) then \\k_i\\ means
only the adjacent edges added in the previous `time_window` time steps.
In this case the probability is proportional to \\(k_i^\alpha+a)
l_i^\beta\\: the `zero_age_appeal`, `deg_coef` and `age_coef` arguments
are not supported, and they are ignored with a warning if they differ
from their default values.

This function might generate graphs with multiple edges.

## Related documentation in the C library

[`barabasi_aging_game()`](https://igraph.org/c/html/1.0.1/igraph-Games.html#igraph_barabasi_aging_game),
[`recent_degree_aging_game()`](https://igraph.org/c/html/1.0.1/igraph-Games.html#igraph_recent_degree_aging_game)

## See also

Random graph models (games):
[`bipartite_gnm()`](https://r.igraph.org/reference/sample_bipartite_gnm.md),
[`erdos.renyi.game()`](https://r.igraph.org/reference/erdos.renyi.game.md),
[`sample_()`](https://r.igraph.org/reference/sample_.md),
[`sample_bipartite()`](https://r.igraph.org/reference/sample_bipartite.md),
[`sample_chung_lu()`](https://r.igraph.org/reference/sample_chung_lu.md),
[`sample_correlated_gnp()`](https://r.igraph.org/reference/sample_correlated_gnp.md),
[`sample_correlated_gnp_pair()`](https://r.igraph.org/reference/sample_correlated_gnp_pair.md),
[`sample_degseq()`](https://r.igraph.org/reference/sample_degseq.md),
[`sample_dot_product()`](https://r.igraph.org/reference/sample_dot_product.md),
[`sample_fitness()`](https://r.igraph.org/reference/sample_fitness.md),
[`sample_fitness_pl()`](https://r.igraph.org/reference/sample_fitness_pl.md),
[`sample_forestfire()`](https://r.igraph.org/reference/sample_forestfire.md),
[`sample_gnm()`](https://r.igraph.org/reference/sample_gnm.md),
[`sample_gnp()`](https://r.igraph.org/reference/sample_gnp.md),
[`sample_grg()`](https://r.igraph.org/reference/sample_grg.md),
[`sample_growing()`](https://r.igraph.org/reference/sample_growing.md),
[`sample_hierarchical_sbm()`](https://r.igraph.org/reference/sample_hierarchical_sbm.md),
[`sample_islands()`](https://r.igraph.org/reference/sample_islands.md),
[`sample_k_regular()`](https://r.igraph.org/reference/sample_k_regular.md),
[`sample_last_cit()`](https://r.igraph.org/reference/sample_last_cit.md),
[`sample_pa()`](https://r.igraph.org/reference/sample_pa.md),
[`sample_pref()`](https://r.igraph.org/reference/sample_pref.md),
[`sample_sbm()`](https://r.igraph.org/reference/sample_sbm.md),
[`sample_smallworld()`](https://r.igraph.org/reference/sample_smallworld.md),
[`sample_traits_callaway()`](https://r.igraph.org/reference/sample_traits_callaway.md),
[`sample_tree()`](https://r.igraph.org/reference/sample_tree.md)

## Author

Gabor Csardi <csardi.gabor@gmail.com>

## Examples

``` r

# The maximum degree for graph with different aging exponents
g1 <- sample_pa_age(10000, pa_exp = 1, aging_exp = 0, aging_bin = 1000, directed = TRUE)
g2 <- sample_pa_age(10000, pa_exp = 1, aging_exp = -1, aging_bin = 1000, directed = TRUE)
g3 <- sample_pa_age(10000, pa_exp = 1, aging_exp = -3, aging_bin = 1000, directed = TRUE)
max(degree(g1, mode = "all"))
#> [1] 214
max(degree(g2, mode = "all"))
#> [1] 22
max(degree(g3, mode = "all"))
#> [1] 11
```

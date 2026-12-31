# Scan statistics on a time series of graphs

Calculate scan statistics on a time series of graphs. This is done by
calculating the local scan statistics for each graph and each vertex,
and then normalizing across the vertices and across the time steps.

## Usage

``` r
scan_stat(graphs, tau = 1, ell = 0, locality = c("us", "them"), ...)
```

## Arguments

- graphs:

  A list of igraph graph objects. They must be all directed or all
  undirected and they must have the same number of vertices.

- tau:

  The number of previous time steps to consider for the time-dependent
  normalization for individual vertices. In other words, the current
  locality statistics of each vertex will be compared to this many
  previous time steps of the same vertex to decide whether it is
  significantly larger.

- ell:

  The number of previous time steps to consider for the aggregated scan
  statistics. This is essentially a smoothing parameter.

- locality:

  Whether to calculate the ‘us’ or ‘them’ statistics.

- ...:

  Extra arguments are passed to
  [`local_scan()`](https://r.igraph.org/reference/local_scan.md).

## Value

A list with entries:

- stat:

  The scan statistics in each time step. It is `NA` for the initial
  `tau + ell` time steps.

- arg_max_v:

  The (numeric) vertex IDs for the vertex with the largest locality
  statistics, at each time step. It is `NA` for the initial `tau + ell`
  time steps.

## Related documentation in the C library

[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`local_scan_neighborhood_ecount()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_local_scan_neighborhood_ecount),
[`local_scan_0_them()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_local_scan_0_them),
[`local_scan_1_ecount_them()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_local_scan_1_ecount_them),
[`local_scan_k_ecount_them()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_local_scan_k_ecount_them),
[`local_scan_0()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_local_scan_0),
[`local_scan_1_ecount()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_local_scan_1_ecount),
[`local_scan_k_ecount()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_local_scan_k_ecount),
[`induced_subgraph()`](https://igraph.org/c/html/1.0.1/igraph-Operators.html#igraph_induced_subgraph),
[`neighborhood_graphs()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_neighborhood_graphs),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`ecount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_ecount)

## See also

Other scan statistics:
[`local_scan()`](https://r.igraph.org/reference/local_scan.md)

## Examples

``` r
## Generate a bunch of SBMs, with the last one being different
num_t <- 20
block_sizes <- c(10, 5, 5)
p_ij <- list(p = 0.1, h = 0.9, q = 0.9)

P0 <- matrix(p_ij$p, 3, 3)
P0[2, 2] <- p_ij$h
PA <- P0
PA[3, 3] <- p_ij$q
num_v <- sum(block_sizes)

tsg <- replicate(num_t - 1, P0, simplify = FALSE) %>%
  append(list(PA)) %>%
  lapply(sample_sbm, n = num_v, block_sizes = block_sizes, directed = TRUE)

scan_stat(graphs = tsg, k = 1, tau = 4, ell = 2)
#> $stat
#>  [1]          NA          NA          NA          NA          NA          NA
#>  [7]  0.14727438 -0.20088101  6.92411899 -0.02438299 -1.17851130 -1.37500000
#> [13]  6.37500000 -0.81186334 -1.19476663  0.16266603  0.65435018  6.74112328
#> [19] -0.95448639  3.06294354
#> 
#> $arg_max_v
#>  [1] NA NA NA NA NA NA 11  6  3  1 10  7 20 19  8  9  3  8  9 20
#> 
scan_stat(graphs = tsg, locality = "them", k = 1, tau = 4, ell = 2)
#> $stat
#>  [1]         NA         NA         NA         NA         NA         NA
#>  [7]  0.8349365 -1.7829286  0.8485281  1.6070609 -2.7274119 -1.0398629
#> [13]  4.2500000 -0.6442596 -0.6170890  0.8186904  1.1628827  2.6628827
#> [19] -1.9025407  5.0499666
#> 
#> $arg_max_v
#>  [1] NA NA NA NA NA NA 11  6  3 15  3  1 20 18 17  5  3  2  9 18
#> 
```

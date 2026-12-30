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
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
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
#>  [1]         NA         NA         NA         NA         NA         NA
#>  [7]  2.6943825 -1.2720363  1.3568660 -0.8261012 -0.1822654 -0.4287635
#> [13] -0.2676706 -1.6854503  3.0869005  0.5170211 -0.9681458 -1.1227218
#> [19] -2.2635820  5.8039824
#> 
#> $arg_max_v
#>  [1] NA NA NA NA NA NA 10 17 17 12  9  2 10 14 17  3 10  4  9 19
#> 
scan_stat(graphs = tsg, locality = "them", k = 1, tau = 4, ell = 2)
#> $stat
#>  [1]         NA         NA         NA         NA         NA         NA
#>  [7]  2.4461524 -0.2735033  0.5726401 -0.7202964  4.7831865 -0.7625261
#> [13] -0.5374012 -0.6250000  0.5000000  0.7602817  2.1198592 -0.8921048
#> [19] -1.6499158 12.7279221
#> 
#> $arg_max_v
#>  [1] NA NA NA NA NA NA 10 20 16 17 16  2  2  4 13 12  8 10 17 20
#> 
```

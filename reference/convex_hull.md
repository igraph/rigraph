# Convex hull of a set of vertices

Calculate the convex hull of a set of points, i.e. the covering polygon
that has the smallest area.

## Usage

``` r
convex_hull(data)
```

## Arguments

- data:

  The data points, a numeric matrix with two columns.

## Value

A named list with components:

- resverts:

  The indices of the input vertices that constritute the convex hull.

- rescoords:

  The coordinates of the corners of the convex hull.

## Related documentation in the C library

[`convex_hull_2d()`](https://igraph.org/c/html/1.0.1/igraph-Spatial.html#igraph_convex_hull_2d)

## References

Thomas H. Cormen, Charles E. Leiserson, Ronald L. Rivest, and Clifford
Stein. Introduction to Algorithms, Second Edition. MIT Press and
McGraw-Hill, 2001. ISBN 0262032937. Pages 949-955 of section 33.3:
Finding the convex hull.

## See also

Other other:
[`running_mean()`](https://r.igraph.org/reference/running_mean.md),
[`sample_seq()`](https://r.igraph.org/reference/sample_seq.md)

## Author

Tamas Nepusz <ntamas@gmail.com>

## Examples

``` r

M <- cbind(runif(100), runif(100))
convex_hull(M)
#> $resverts
#>  [1] 23 36 94 86 29  2 30 38 67 22
#> 
#> $rescoords
#>             [,1]        [,2]
#>  [1,] 0.24804472 0.002887303
#>  [2,] 0.03137677 0.193735105
#>  [3,] 0.01887413 0.454662493
#>  [4,] 0.07786012 0.992471894
#>  [5,] 0.71638201 0.978324961
#>  [6,] 0.83859157 0.953195624
#>  [7,] 0.95455453 0.649909083
#>  [8,] 0.99599837 0.409320338
#>  [9,] 0.98000754 0.047058657
#> [10,] 0.96139995 0.038065922
#> 
```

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
#>  [1] 91 53 16 44 54 80 45 47 68 57 35 76 56
#> 
#> $rescoords
#>             [,1]       [,2]
#>  [1,] 0.64188651 0.03702482
#>  [2,] 0.31963913 0.05853550
#>  [3,] 0.19952487 0.06892444
#>  [4,] 0.04991788 0.26268241
#>  [5,] 0.03333192 0.39909202
#>  [6,] 0.01752778 0.71045927
#>  [7,] 0.02258409 0.80697289
#>  [8,] 0.13252594 0.99573667
#>  [9,] 0.91440261 0.99951272
#> [10,] 0.99414294 0.74140514
#> [11,] 0.96395770 0.18356467
#> [12,] 0.95574287 0.06046187
#> [13,] 0.85367386 0.04134211
#> 
```

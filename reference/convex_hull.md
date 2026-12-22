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
#>  [1] 19 78 47 89 81 91 98  3 46 40 93 42
#> 
#> $rescoords
#>             [,1]        [,2]
#>  [1,] 0.97339352 0.007211951
#>  [2,] 0.04083655 0.019096373
#>  [3,] 0.02653820 0.109399071
#>  [4,] 0.02501450 0.177955000
#>  [5,] 0.02050171 0.539801005
#>  [6,] 0.06561608 0.813225653
#>  [7,] 0.11429546 0.966874384
#>  [8,] 0.72356850 0.962788452
#>  [9,] 0.81964659 0.955047690
#> [10,] 0.97852269 0.933084202
#> [11,] 0.99002115 0.723361394
#> [12,] 0.99583149 0.404940290
#> 
```

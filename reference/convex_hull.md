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
#>  [1] 33 94 50 65 45 93 86 36 11  8  1 75 48 90 97
#> 
#> $rescoords
#>              [,1]        [,2]
#>  [1,] 0.669182004 0.008212317
#>  [2,] 0.292172878 0.011402109
#>  [3,] 0.091113336 0.025603038
#>  [4,] 0.059508421 0.035186069
#>  [5,] 0.006323287 0.390561062
#>  [6,] 0.003336036 0.979213801
#>  [7,] 0.667916046 0.975000583
#>  [8,] 0.731043153 0.970740044
#>  [9,] 0.838724215 0.947894046
#> [10,] 0.927226284 0.787698650
#> [11,] 0.964428705 0.528026721
#> [12,] 0.990490334 0.276700281
#> [13,] 0.966321176 0.179262924
#> [14,] 0.901669529 0.082493295
#> [15,] 0.826604282 0.053614903
#> 
```

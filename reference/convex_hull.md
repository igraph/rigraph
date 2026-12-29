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
#>  [1] 83 66 70 52 44 87 60 43 40 48 36 20 22
#> 
#> $rescoords
#>              [,1]       [,2]
#>  [1,] 0.773351829 0.03357183
#>  [2,] 0.624435631 0.03939270
#>  [3,] 0.258386055 0.05496145
#>  [4,] 0.075125691 0.07278224
#>  [5,] 0.027592452 0.12400381
#>  [6,] 0.004201746 0.42633181
#>  [7,] 0.010648830 0.96331914
#>  [8,] 0.131728881 0.99881003
#>  [9,] 0.918298137 0.99518733
#> [10,] 0.969673252 0.79446438
#> [11,] 0.998294242 0.48555584
#> [12,] 0.974863208 0.25467112
#> [13,] 0.855984280 0.11406938
#> 
```

# Sample vectors uniformly from the volume of a sphere

Sample finite-dimensional vectors to use as latent position vectors in
random dot product graphs

## Usage

``` r
sample_sphere_volume(dim, n = 1, ..., radius = 1, positive = TRUE)
```

## Arguments

- dim:

  Integer scalar, the dimension of the random vectors. It must be at
  least two.

- n:

  Integer scalar, the sample size.

- ...:

  These dots are for future extensions and must be empty.

- radius:

  Numeric scalar, the radius of the sphere to sample. It must be
  positive.

- positive:

  Logical, whether to restrict sampling to the positive orthant, i.e. to
  vectors without negative coordinates. This is the default; use `FALSE`
  to sample from the entire sphere.

## Value

A `dim` times `n` matrix, whose columns are the sample vectors.

## Details

`sample_sphere_volume()` generates uniform samples from the volume of a
sphere with radius `radius` in `dim`-dimensional space, i.e. the
Euclidean norm of the samples is smaller than or equal to `radius`.

## Related documentation in the C library

[`rng_sample_sphere_volume()`](https://igraph.org/c/html/1.0.1/igraph-Nongraph.html#igraph_rng_sample_sphere_volume)

## See also

Other latent position vector samplers:
[`sample_dirichlet()`](https://r.igraph.org/reference/sample_dirichlet.md),
[`sample_sphere_surface()`](https://r.igraph.org/reference/sample_sphere_surface.md)

## Examples

``` r
lpvs.sph.vol <- sample_sphere_volume(dim = 10, n = 20, radius = 1)
RDP.graph.4 <- sample_dot_product(lpvs.sph.vol)
vec.norm <- apply(lpvs.sph.vol, 2, function(x) {
  sqrt(sum(x^2))
})
vec.norm
#>  [1] 0.9324522 0.7578117 0.7361763 0.8851075 0.8979053 0.9546032 0.9410591
#>  [8] 0.9969221 0.9619947 0.9929590 0.8902043 0.7424514 0.8773889 0.9606065
#> [15] 0.8772828 0.9731217 0.9063243 0.9810938 0.8356098 0.8242359
```

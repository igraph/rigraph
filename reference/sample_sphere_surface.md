# Sample vectors uniformly from the surface of a sphere

Sample finite-dimensional vectors to use as latent position vectors in
random dot product graphs

## Usage

``` r
sample_sphere_surface(dim, n = 1, ..., radius = 1, positive = TRUE)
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

`sample_sphere_surface()` generates uniform samples from the surface of
a sphere with radius `radius` in `dim`-dimensional space, i.e. the
Euclidean norm of the samples is equal to `radius`.

## Related documentation in the C library

[`rng_sample_sphere_surface()`](https://igraph.org/c/html/1.0.1/igraph-Nongraph.html#igraph_rng_sample_sphere_surface)

## See also

Other latent position vector samplers:
[`sample_dirichlet()`](https://r.igraph.org/reference/sample_dirichlet.md),
[`sample_sphere_volume()`](https://r.igraph.org/reference/sample_sphere_volume.md)

## Examples

``` r
lpvs.sph <- sample_sphere_surface(dim = 10, n = 20, radius = 1)
RDP.graph.3 <- sample_dot_product(lpvs.sph)
vec.norm <- apply(lpvs.sph, 2, function(x) {
  sqrt(sum(x^2))
})
vec.norm
#>  [1] 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1
```

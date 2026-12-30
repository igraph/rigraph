# Sample vectors uniformly from the volume of a sphere

Sample finite-dimensional vectors to use as latent position vectors in
random dot product graphs

## Usage

``` r
sample_sphere_volume(dim, n = 1, ..., radius = 1, positive = TRUE)
```

## Arguments

- dim:

  Integer scalar, the dimension of the random vectors.

- n:

  Integer scalar, the sample size.

- ...:

  These dots are for future extensions and must be empty.

- radius:

  Numeric scalar, the radius of the sphere to sample.

- positive:

  Logical, whether to sample from the positive orthant of the sphere.

## Value

A `dim` (length of the `alpha` vector for
[`sample_dirichlet()`](https://r.igraph.org/reference/sample_dirichlet.md))
times `n` matrix, whose columns are the sample vectors.

## Details

`sample_sphere_volume()` generates uniform samples from \\S^{dim-1}\\
(the `(dim-1)`-sphere) i.e. the Euclidean norm of the samples is smaller
or equal to `radius`.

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
  sum(x^2)
})
vec.norm
#>  [1] 0.8694672 0.5742786 0.5419556 0.7834153 0.8062339 0.9112673 0.8855922
#>  [8] 0.9938536 0.9254338 0.9859676 0.7924637 0.5512341 0.7698113 0.9227649
#> [15] 0.7696251 0.9469658 0.8214237 0.9625450 0.6982437 0.6793648
```

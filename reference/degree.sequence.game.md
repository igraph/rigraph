# Generate random graphs with a given degree sequence

**\[deprecated\]**

`degree.sequence.game()` was renamed to
[`sample_degseq()`](https://r.igraph.org/reference/sample_degseq.md) to
create a more consistent API.

## Usage

``` r
degree.sequence.game(
  out.deg,
  in.deg = NULL,
  method = c("simple", "vl", "simple.no.multiple", "simple.no.multiple.uniform")
)
```

## Arguments

- out.deg:

  **\[deprecated\]** Use `out_deg` instead.

- in.deg:

  **\[deprecated\]** Use `in_deg` instead.

## Related documentation in the C library

[`degree_sequence_game()`](https://igraph.org/c/html/1.0.1/igraph-Games.html#igraph_degree_sequence_game)

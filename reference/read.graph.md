# Reading foreign file formats

**\[deprecated\]**

`read.graph()` was renamed to
[`read_graph()`](https://r.igraph.org/reference/read_graph.md) to create
a more consistent API.

## Usage

``` r
read.graph(
  file,
  format = c("edgelist", "pajek", "ncol", "lgl", "graphml", "dimacs", "graphdb", "gml",
    "dl"),
  ...
)
```

## Arguments

- file:

  The connection to read from. This can be a local file, or a `http` or
  `ftp` connection. It can also be a character string with the file name
  or URI. Text connections, such as
  [`textConnection()`](https://rdrr.io/r/base/textconnections.html), are
  read as well.

- format:

  Character constant giving the file format. Right now `edgelist`,
  `pajek`, `ncol`, `lgl`, `graphml`, `dimacs`, `graphdb`, `gml` and `dl`
  are supported. This argument is case insensitive. If `format` is not
  given, it is guessed from the extension of `file`: `.graphml` is read
  as `graphml`, `.gml` as `gml`, `.net` as `pajek` and `.dl` as `dl`,
  regardless of case. Any other file and a connection are read as
  `edgelist`. Compressed files, such as `.graphml.gz`, are not
  recognised: decompress them first. URLs with a query string, such as
  `https://example.com/x.graphml?raw=1`, are not recognised either and
  are read as `edgelist`: pass `format` explicitly.

- ...:

  Additional arguments, see below.

## Related documentation in the C library

[`read_graph_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Foreign.html#igraph_read_graph_edgelist),
[`read_graph_ncol()`](https://igraph.org/c/html/1.0.1/igraph-Foreign.html#igraph_read_graph_ncol),
[`read_graph_lgl()`](https://igraph.org/c/html/1.0.1/igraph-Foreign.html#igraph_read_graph_lgl),
[`read_graph_pajek()`](https://igraph.org/c/html/1.0.1/igraph-Foreign.html#igraph_read_graph_pajek),
[`read_graph_graphml()`](https://igraph.org/c/html/1.0.1/igraph-Foreign.html#igraph_read_graph_graphml),
[`read_graph_gml()`](https://igraph.org/c/html/1.0.1/igraph-Foreign.html#igraph_read_graph_gml),
[`read_graph_dl()`](https://igraph.org/c/html/1.0.1/igraph-Foreign.html#igraph_read_graph_dl),
[`read_graph_graphdb()`](https://igraph.org/c/html/1.0.1/igraph-Foreign.html#igraph_read_graph_graphdb),
[`vcount()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_vcount),
[`edges()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_edges),
[`get_all_eids_between()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_all_eids_between),
[`count_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_count_multiple),
[`get_eids()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_get_eids),
[`has_multiple()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_has_multiple),
[`get_edgelist()`](https://igraph.org/c/html/1.0.1/igraph-Structural.html#igraph_get_edgelist),
[`is_directed()`](https://igraph.org/c/html/1.0.1/igraph-Basic.html#igraph_is_directed)

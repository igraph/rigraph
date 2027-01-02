# reading graph in NCOL format

    Code
      read_graph(ncol_path, "ncol")
    Output
      IGRAPH UN-- 3 2 -- 
      + attr: name (v/c)
      + edges (vertex names):
      [1] 0--1 1--2

# reading graph in LGL format

    Code
      read_graph(lgl_path, "lgl")
    Output
      IGRAPH UN-- 3 2 -- 
      + attr: name (v/c)
      + edges (vertex names):
      [1] 0--1 1--2

# reading graph, unused argument

    Code
      read_graph(lgl_path, "lgl", useless = 1)
    Condition
      Error in `read.graph.lgl()`:
      ! unused argument (useless = 1)

# reading graph in unsupported format

    Code
      read_graph("bla", format = "blop")
    Condition
      Error in `read_graph()`:
      ! `format` must be one of "edgelist", "pajek", "ncol", "lgl", "graphml", "dimacs", "graphdb", "gml", or "dl", not "blop".

# writing graph in unsupported format

    Code
      write_graph(g, file, format = "blop")
    Condition
      Error in `write_graph()`:
      ! `format` must be one of "edgelist", "pajek", "ncol", "lgl", "graphml", "dimacs", "gml", "dot", or "leda", not "blop".

# graph_from_graphdb works

    Code
      graph_from_graphdb()
    Condition
      Error in `graph_from_graphdb()`:
      ! Either `n`' or ``url`' must be non-null.

---

    Code
      graph_from_graphdb(n = 10, prefix = "not_existing")
    Condition
      Error in `graph_from_graphdb()`:
      ! not_existing is not a valid prefix.
      i Must be one of iso, si6, mcs10, mcs30, mcs50, mcs70, and mcs90.

---

    Code
      graph_from_graphdb(n = 10, type = "not_existing")
    Condition
      Error in `graph_from_graphdb()`:
      ! not_existing is not a valid graph type.
      i Must be one of r001, r005, r01, r02, m2D, m2Dr2, m2Dr4, m2Dr6, m3D, m3Dr2, m3Dr4, m3Dr6, m4D, m4Dr2, m4Dr4, m4Dr6, b03, b03m, ..., b09, and b09m.

# write_graph() writes LEDA files with boolean attributes

    Code
      write_graph(g, file, format = "leda", vertex.attr = "vb", edge.attr = "eb")
      writeLines(readLines(file))
    Output
      LEDA.GRAPH
      bool
      bool
      -1
      3
      |{true}|
      |{false}|
      |{false}|
      3
      1 2 0 |{false}|
      2 1 0 |{true}|
      3 1 0 |{true}|

# write_graph() writes logical attributes with NA as numeric

    Code
      write_graph(g, file, "graphml")
    Condition
      Warning:
      Logical attribute "b" contains `NA` and is written as numeric.
      Warning:
      Logical attribute "e" contains `NA` and is written as numeric.

# write_graph() writes LEDA files without a warning by default

    Code
      write_graph(make_ring(3), file, "leda", vertex.attr = character(0))
    Condition
      Error in `write.graph.leda()`:
      ! `vertex.attr` must be a single string or `NULL`, not an empty character vector.
    Code
      write_graph(make_ring(3), file, "leda", edge.attr = NA_character_)
    Condition
      Error in `write.graph.leda()`:
      ! `edge.attr` must be a single string or `NULL`, not a character `NA`.
    Code
      write_graph(make_ring(3), file, "leda", vertex.attr = c("a", "b"))
    Condition
      Error in `write.graph.leda()`:
      ! `vertex.attr` must be a single string or `NULL`, not a character vector.

# read_graph() checks `text`

    Code
      read_graph("foo", text = "0 1")
    Condition
      Error in `read_graph()`:
      ! Supply either `file` or `text`, not both.
    Code
      read_graph(text = 1)
    Condition
      Error in `read_graph()`:
      ! `text` must be a character vector or `NULL`, not the number 1.
    Code
      read_graph(text = "0 1", format = "graphdb")
    Condition
      Error in `read_graph()`:
      ! GraphDB is a binary format and cannot be read from `text`.

# write_graph() skips attributes it cannot write, with a warning

    Code
      write_graph(g, graphml, "graphml")
    Condition
      Warning:
      Some attributes cannot be written in graphml format and are skipped:
      * Graph attributes "abc", "m", "empty", and "lst".
      * Vertex attribute "lst".
      * Edge attribute "cpx".
      i Only numeric, logical and character vectors can be written, and graph attributes must have length one.


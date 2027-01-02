#' Writing the graph to a file in some format
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `write.graph()` was renamed to [write_graph()] to create a more
#' consistent API.
#' @inheritParams write_graph
#' @keywords internal
#' @export
write.graph <- function(
  graph,
  file,
  format = c(
    "edgelist",
    "pajek",
    "ncol",
    "lgl",
    "graphml",
    "dimacs",
    "gml",
    "dot",
    "leda"
  ),
  ...
) {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "write.graph()", "write_graph()")
  write_graph(graph = graph, file = file, format = format, ...)
} # nocov end

#' Reading foreign file formats
#'
#' @description
#' `r lifecycle::badge("deprecated")`
#'
#' `read.graph()` was renamed to [read_graph()] to create a more
#' consistent API.
#' @inheritParams read_graph
#' @keywords internal
#' @export
read.graph <- function(
  file,
  format = c(
    "edgelist",
    "pajek",
    "ncol",
    "lgl",
    "graphml",
    "dimacs",
    "graphdb",
    "gml",
    "dl"
  ),
  ...
) {
  # nocov start
  lifecycle::deprecate_warn("2.0.0", "read.graph()", "read_graph()")
  read_graph(file = file, format = format, ...)
} # nocov end

#   IGraph R package
#   Copyright (C) 2005-2012  Gabor Csardi <csardi.gabor@gmail.com>
#   334 Harvard street, Cambridge, MA 02139 USA
#
#   This program is free software; you can redistribute it and/or modify
#   it under the terms of the GNU General Public License as published by
#   the Free Software Foundation; either version 2 of the License, or
#   (at your option) any later version.
#
#   This program is distributed in the hope that it will be useful,
#   but WITHOUT ANY WARRANTY; without even the implied warranty of
#   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#   GNU General Public License for more details.
#
#   You should have received a copy of the GNU General Public License
#   along with this program; if not, write to the Free Software
#   Foundation, Inc.,  51 Franklin Street, Fifth Floor, Boston, MA
#   02110-1301 USA
#
###################################################################

###################################################################
# Reading foreign file formats
###################################################################

# The format a file name's extension implies, among `formats`, or NULL.
# Only extensions that unambiguously name one format are recognised
# (https://github.com/igraph/rigraph/issues/511).
format_from_file_extension <- function(file, formats) {
  if (!is.character(file) || length(file) != 1 || is.na(file)) {
    return(NULL)
  }
  format <- switch(
    tolower(tools::file_ext(file)),
    "graphml" = "graphml",
    "gml" = "gml",
    "net" = "pajek",
    "dl" = "dl",
    NULL
  )
  if (!is.null(format) && format %in% formats) format else NULL
}

read.graph.toraw <- function(filename) {
  # The connection is read to the end and then closed, even if the caller
  # opened it.
  if (is.character(filename)) {
    filename <- file(filename, open = "rb")
  } else if (!isOpen(filename)) {
    open(filename, open = "rb")
  }
  on.exit(close(filename))

  # readBin() refuses connections opened in text mode.
  if (identical(summary(filename)$text, "text")) {
    lines <- readLines(filename, warn = FALSE)
    if (length(lines) == 0) {
      return(raw(0))
    }
    return(charToRaw(paste0(paste(lines, collapse = "\n"), "\n")))
  }

  tmpbufsize <- 20000
  # Concatenate once at the end: growing a vector with `c()` is quadratic.
  chunks <- list()
  repeat {
    tmpbuffer <- readBin(filename, what = raw(0), n = tmpbufsize)
    chunks[[length(chunks) + 1L]] <- tmpbuffer
    if (length(tmpbuffer) < tmpbufsize) {
      break
    }
  }

  unlist(chunks, use.names = FALSE)
}

# igraph's boolean attribute type has no missing value, so the C attribute
# handler exports a logical attribute containing NA as numeric
# (TRUE = 1, FALSE = 0, NA = NaN). Say so once per attribute.
warn_logical_na_attrs <- function(attrs) {
  for (name in names(attrs)) {
    value <- attrs[[name]]
    if (is.logical(value) && anyNA(value)) {
      cli::cli_warn(
        "Logical attribute {.val {name}} contains {.code NA} and is written as numeric."
      )
    }
  }
}

# GraphML, GML and DOT store one numeric, logical or string value per graph,
# vertex or edge. Factors become character; the C attribute handler would
# report them as numeric and then fail to read them. Remove every other
# attribute (graph attributes whose length is not one, lists, complex
# vectors, ...) with one warning that names them all, before the C writers
# see them: those would warn about the first such attribute only (GML, DOT)
# or not at all (GraphML).
prepare_attrs_for_export <- function(graph, format) {
  for (name in names(Filter(is.factor, graph_attr(graph)))) {
    graph <- set_graph_attr(graph, name, as.character(graph_attr(graph, name)))
  }
  for (name in names(Filter(is.factor, vertex_attr(graph)))) {
    graph <- set_vertex_attr(
      graph,
      name,
      value = as.character(vertex_attr(graph, name))
    )
  }
  for (name in names(Filter(is.factor, edge_attr(graph)))) {
    graph <- set_edge_attr(
      graph,
      name,
      value = as.character(edge_attr(graph, name))
    )
  }

  writable_type <- function(x) {
    typeof(x) %in% c("double", "integer", "logical", "character")
  }
  unwritable <- function(attrs) names(Filter(Negate(writable_type), attrs))

  gattrs <- graph_attr(graph)
  g_writable <- vapply(gattrs, writable_type, logical(1))
  g_names <- names(gattrs)[!g_writable | lengths(gattrs) != 1]
  v_names <- unwritable(vertex_attr(graph))
  e_names <- unwritable(edge_attr(graph))
  if (length(c(g_names, v_names, e_names)) == 0) {
    return(graph)
  }

  cli::cli_warn(c(
    "Some attributes cannot be written in {format} format and are skipped:",
    "*" = if (length(g_names)) "Graph attribute{?s} {.val {g_names}}.",
    "*" = if (length(v_names)) "Vertex attribute{?s} {.val {v_names}}.",
    "*" = if (length(e_names)) "Edge attribute{?s} {.val {e_names}}.",
    "i" = paste(
      "Only numeric, logical and character vectors can be written,",
      "and graph attributes must have length one."
    )
  ))

  for (name in g_names) {
    graph <- delete_graph_attr(graph, name)
  }
  for (name in v_names) {
    graph <- delete_vertex_attr(graph, name)
  }
  for (name in e_names) {
    graph <- delete_edge_attr(graph, name)
  }
  graph
}

write.graph.fromraw <- function(buffer, file) {
  # A connection is closed again only if it was opened here.
  if (is.character(file)) {
    file <- file(file, open = "wb")
    on.exit(close(file))
  } else if (!isOpen(file)) {
    open(file, open = "wb")
    on.exit(close(file))
  }

  # writeBin() refuses connections opened in text mode.
  if (identical(summary(file)$text, "text")) {
    writeLines(rawToChar(buffer), file, sep = "")
  } else {
    writeBin(buffer, file)
  }

  invisible(NULL)
}


#' Reading foreign file formats
#'
#' The `read_graph()` function is able to read graphs in various
#' representations from a file, a connection, or a character string.
#' Various formats are supported.
#'
#' The `read_graph()` function may have additional arguments depending on
#' the file format (the `format` argument). See the details separately for
#' each file format, below.
#'
#' @aliases LGL Pajek GraphML GML DL UCINET
#' @param file The connection to read from. This can be a local file, or a
#'   `http` or `ftp` connection. It can also be a character string with
#'   the file name or URI.
#'   Text connections, such as [textConnection()], are read as well.
#' @param format Character constant giving the file format. Right now
#'   `edgelist`, `pajek`, `ncol`, `lgl`, `graphml`,
#'   `dimacs`, `graphdb`, `gml` and `dl` are supported.
#'   This argument is case insensitive.
#'   If `format` is not given, it is guessed from the extension of `file`:
#'   `.graphml` is read as `graphml`, `.gml` as `gml`, `.net` as `pajek`
#'   and `.dl` as `dl`, regardless of case.
#'   Any other file and a connection are read as `edgelist`.
#'   Compressed files, such as `.graphml.gz`, are not recognised:
#'   decompress them first.
#'   URLs with a query string, such as `https://example.com/x.graphml?raw=1`,
#'   are not recognised either and are read as `edgelist`:
#'   pass `format` explicitly.
#' @param \dots Additional arguments, see below.
#' @param text Character vector with the contents of the file, one line per
#'   element, as an alternative to `file`.
#'   If `format` is not given, `text` is read as `edgelist`.
#'   The binary `graphdb` format cannot be read from `text`.
#' @return A graph object.
#' @section Edge list format:
#' This format is a simple text file with numeric
#' vertex IDs defining the edges. There is no need to have newline characters
#' between the edges, a simple space will also do. Vertex IDs contained in
#' the file are assumed to start at zero.
#'
#' Additional arguments:
#'   \describe{
#'     \item{n}{
#'       The number of vertices in the
#'       graph. If it is smaller than or equal to the largest integer in the file,
#'       then it is ignored; so it is safe to set it to zero (the default).
#'     }
#'     \item{directed}{
#'       Logical scalar, whether to create a directed graph. The
#'       default value is `TRUE`.
#'     }
#'   }
#' @section Pajek format:
#' Currently igraph only supports Pajek network
#' files, with a `.net` extension, but not Pajek project files with
#' a `.paj` extension. Only network data is supported; permutations,
#' hierarchies, clusters and vectors are not.
#' @section NCOL format:
#' Additional arguments:
#'   \describe{
#'     \item{predef}{
#'       Names of the vertices in the file.
#'       If `character(0)` (the default) is given here
#'       then vertex IDs will be assigned to vertex names in the order of
#'       their appearance in the .ncol file.
#'       If it is not `character(0)` and some unknown vertex names are found
#'       in the .ncol file then new vertex IDs will be assigned to them.
#'       Names in `predef` that do not appear in the file become isolated
#'       vertices.
#'     }
#'     \item{names}{
#'       Logical value, if `TRUE` (the default)
#'       the symbolic names of the vertices will be added to the graph
#'       as a vertex attribute called “name”.
#'     }
#'     \item{weights}{
#'       Whether to add the weights of the edges to the graph
#'       as an edge attribute called “weight”.
#'       `"yes"` adds the weights (even if they are not present in the file,
#'       in this case they are assumed to be zero).
#'       `"no"` does not add any edge attribute.
#'       `"auto"` (the default) adds the attribute if and only
#'       if there is at least one explicit edge weight in the input file.
#'     }
#'     \item{directed}{
#'       Whether to create a directed graph (default: `FALSE`).
#'       As this format was originally used only for undirected graphs
#'       there is no information in the file about the directedness of the graph.
#'     }
#'   }
#' @section GraphML format:
#' GraphML is an XML-based file format for representing various types of graphs.
#' Currently only the most basic import functionality is implemented in igraph:
#' it can read GraphML files without nested graphs and hyperedges.
#' \describe{
#'   \item{index}{Integer, specifies which graph to read from a GraphML file
#'     containing multiple graphs. Defaults to 0 for the first graph.}
#' }
#' @section LGL format:
#' The .lgl format is used by the Large Graph Layout visualization software (<https://lgl.sourceforge.net>), it can describe undirected optionally weighted graphs
#' \describe{
#'   \item{names}{Logical, whether to add vertex names as a vertex attribute
#'     called "name". Default is TRUE.}
#'      \item{weights}{
#'         Whether to add the weights of the edges to the graph
#'         as an edge attribute called “weight”.
#'         `"yes"` adds the weights (even if they are not present in the file,
#'         in this case they are assumed to be zero).
#'         `"no"` does not add any edge attribute.
#'         `"auto"` (the default) adds the attribute if and only
#'         if there is at least one explicit edge weight in the input file.
#'       }
#'   \item{directed}{Logical, whether to create a directed graph. Default is FALSE.}
#' }
#'
#' @section DIMACS format:
#' This is a line-oriented text file (ASCII) format.
#' The first character of each line defines the type of the line.
#' If the first character is c the line is a comment line and it is ignored.
#' There is one problem line (p in the file),
#' it must appear before any node and arc descriptor lines.
#' The problem line has three fields separated by spaces: the problem type (max or edge),
#' the number of vertices, and number of edges in the graph. In MAX problems,
#' exactly two node identification lines are expected (n), one for the source, and one for the target vertex.
#' These have two fields: the ID of the vertex and the type of the vertex, either s ( = source) or t ( = target).
#' Arc lines start with a and have three fields: the source vertex, the target vertex and the edge capacity.
#' In EDGE problems, there may be a node line (n) for each node. It specifies the node index and an
#'  integer node label. Nodes for which no explicit label was specified will use their index as label.
#' In EDGE problems, each edge is specified as an edge line (e).
#' For MAX problems, the source and target vertices are stored in the `source` and `target` graph attributes, as one-based vertex IDs.
#' \describe{
#'   \item{directed}{Logical, whether to create a directed graph. Default is TRUE.}
#' }
#'
#' @section DL format:
#' This is a simple textual file format used by UCINET.
#' See <http://www.analytictech.com/networks/dataentry.htm> for examples.
#' All the forms described here are supported by igraph.
#' Vertex names and edge weights are also supported and they are added as attributes.
#' (If an attribute handler is attached.)
#' Note the specification does not mention whether the format is case sensitive or not.
#' For igraph DL files are case sensitive, i.e. Larry and larry are not the same.
#' \describe{
#'   \item{directed}{Logical, whether to create a directed graph. Default is TRUE.}
#' }
#' @section GML format:
#' GML is a quite general textual format. For the specifics of the implementation, see the linked documentation of the cClibrary.
#' @section GraphDB format:
#'  This is a binary format, used in the ARG Graph Database for isomorphism testing. For more information, see <https://mivia.unisa.it/datasets/graph-database/arg-database/>
#' \describe{
#'   \item{directed}{Logical, whether to create a directed graph. Default is TRUE.}
#' }
#'
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @seealso [write_graph()]
#' @keywords graphs
#' @family foreign
#' @export
#' @examples
#' # Read a graph from a string
#' g <- read_graph(text = "0 1 1 2 2 0", directed = FALSE)
#' g
#'
#' # Write a graph to a character vector and read it back
#' con <- textConnection("out", "w")
#' write_graph(g, con, format = "gml")
#' close(con)
#' read_graph(text = out, format = "gml")
read_graph <- function(
  file,
  format = c(
    "edgelist",
    "pajek",
    "ncol",
    "lgl",
    "graphml",
    "dimacs",
    "graphdb",
    "gml",
    "dl"
  ),
  ...,
  text = NULL
) {
  check_character(text, allow_null = TRUE)
  if (!is.null(text) && !missing(file)) {
    cli::cli_abort("Supply either {.arg file} or {.arg text}, not both.")
  }
  if (missing(format)) {
    format <- if (is.null(text)) {
      format_from_file_extension(file, c("graphml", "gml", "pajek", "dl"))
    }
    format <- format %||% "edgelist"
  }
  format <- igraph_match_arg(format)
  if (!is.null(text)) {
    if (format == "graphdb") {
      cli::cli_abort(
        "GraphDB is a binary format and cannot be read from {.arg text}."
      )
    }
    # Written as UTF-8 bytes: a text connection would re-encode to the
    # native locale, but the GraphML and GML readers expect UTF-8.
    file <- tempfile()
    on.exit(unlink(file), add = TRUE)
    writeBin(charToRaw(paste0(enc2utf8(text), "\n", collapse = "")), file)
  }
  if (is.character(file)) {
    # The C readers do not expand `~`.
    file <- path.expand(file)
  }
  if (!is.character(file) || length(grep("://", file, fixed = TRUE)) > 0) {
    buffer <- read.graph.toraw(file)
    file <- tempfile()
    write.graph.fromraw(buffer, file)
  }

  res <- switch(
    format,
    "pajek" = read.graph.pajek(file, ...),
    "ncol" = read.graph.ncol(file, ...),
    "edgelist" = read.graph.edgelist(file, ...),
    "lgl" = read.graph.lgl(file, ...),
    "graphml" = read.graph.graphml(file, ...),
    "dimacs" = read.graph.dimacs(file, ...),
    "graphdb" = read.graph.graphdb(file, ...),
    "gml" = read.graph.gml(file, ...),
    "dl" = read.graph.dl(file, ...)
  )
  res
}


#' Writing the graph to a file in some format
#'
#' `write_graph()` is a general function for exporting graphs to foreign
#' file formats. The recommended formats for data exchange are GraphML and GML.
#'
#' The GraphML, GML and DOT formats write all graph, vertex and edge
#' attributes that are numeric, logical or character vectors.
#' Factors are written as character.
#' Missing values in character and factor attributes are written as the
#' string `"NA"`.
#' Missing values (`NA` and `NaN`) in numeric and logical attributes are
#' omitted from the file.
#' A logical attribute that contains `NA` is written as numeric, with 1 for
#' `TRUE` and 0 for `FALSE`.
#' Numeric attributes with a class, such as `Date`, are written as their
#' underlying numbers.
#' Other attributes, such as lists, and graph attributes whose length is not
#' one, such as a layout matrix stored by [add_layout_()], are skipped with a
#' warning.
#'
#' @param graph The graph to export.
#' @param file A connection or a string giving the file name to write the graph
#'   to.
#'   Text connections, such as [stdout()] or [textConnection()], work as well.
#' @param format Character string giving the file format. Right now
#'   `pajek`, `graphml`, `dot`, `gml`, `edgelist`,
#'   `lgl`, `ncol`, `leda` and `dimacs` are implemented.
#'   This argument is case insensitive.
#'   If `format` is not given, it is guessed from the extension of `file`:
#'   `.graphml` is written as `graphml`, `.gml` as `gml` and `.net` as
#'   `pajek`, regardless of case.
#'   Any other file and a connection are written as `edgelist`.
#' @param \dots Other, format specific arguments, see below.
#' @return `NULL`, invisibly.
#' @section Edge list format: The `edgelist` format is a simple text file,
#' with one edge per line, the two zero-based numerical vertex IDs separated
#' by a space character. Note that vertices are indexed starting with zero.
#' The file is sorted by the first and the second column. This format has no
#' additional arguments.
#' @section NCOL format: This format is a plain text edge list in which vertices
#' are referred to by name rather than numerical ID. Edge weights may be
#' optionally written. Additional parameters:
#'   \describe{
#'     \item{names}{
#'       The name of a vertex attribute to take vertex names from or
#'       `NULL` to use zero-based numerical IDs.
#'     }
#'     \item{weights}{
#'       The name of an edge attribute to take edge weights from or
#'       `NULL` to omit edge weights.
#'     }
#'   }
#' @section Pajek format: The `pajek` format is provided for interoperability
#' with the Pajek software only. Since the format does not have a formal
#' specification, it is not recommended for general data exchange or archival.
#' @section LGL format:
#' The .lgl format is used by the Large Graph Layout visualization software (<https://lgl.sourceforge.net>), it can describe undirected optionally weighted graphs.
#' \describe{
#'   \item{names}{The name of a vertex attribute to use for vertex names, or
#'     NULL to use numeric IDs.}
#'   \item{weights}{The name of an edge attribute to use for edge weights, or
#'     NULL to omit weights.}
#'   \item{isolates}{Logical, whether to include isolated vertices in the file.
#'     Default is FALSE.}
#' }
#'
#' @section DIMACS format:
#' This is a line-oriented text file (ASCII) format.
#' The first character of each line defines the type of the line.
#' If the first character is c the line is a comment line and it is ignored.
#' There is one problem line (p in the file),
#' it must appear before any node and arc descriptor lines.
#' The problem line has three fields separated by spaces: the problem type (max or edge),
#' the number of vertices, and number of edges in the graph. In MAX problems,
#' exactly two node identification lines are expected (n), one for the source, and one for the target vertex.
#' These have two fields: the ID of the vertex and the type of the vertex, either s ( = source) or t ( = target).
#' Arc lines start with a and have three fields: the source vertex, the target vertex and the edge capacity.
#' In EDGE problems, there may be a node line (n) for each node. It specifies the node index and an
#'  integer node label. Nodes for which no explicit label was specified will use their index as label.
#' In EDGE problems, each edge is specified as an edge line (e).
#' \describe{
#'   \item{source}{Numeric ID of the source vertex (one-based, like all vertex IDs in R).}
#'   \item{target}{Numeric ID of the target vertex (one-based, like all vertex IDs in R).}
#'   \item{capacity}{The name of an edge attribute to use for edge capacities,
#'     or NULL to use the "capacity" attribute if it exists.}
#' }
#'
#' @section GML format:
#' GML is a quite general textual format.
#' \describe{
#'   \item{ID}{Optional numeric vertex IDs to use.}
#'   \item{creator}{Optional string specifying the creator of the file.}
#' }
#'
#' @section GraphML format:
#' GraphML is an XML-based file format for representing various types of graphs.
#' This function assumes that non-ASCII characters in attribute names and string
#' attribute values are UTF-8 encoded. If this is not the case, the resulting XML file will be invalid. Control characters, i.e. character codes up to and including 31 (with the exception of tab, cr and lf), are not allowed.
#' \describe{
#'   \item{prefixAttr}{Logical, whether to prefix attribute names to ensure
#'     uniqueness across vertex/edge/graph attributes. Default is TRUE.}
#' }
#'
#' @section LEDA format:
#' This function writes a graph to an output stream in LEDA format.
#' See <https://www.algorithmic-solutions.info/leda_guide/graphs/leda_native_graph_fileformat.html>.
#' The support for the LEDA format is very basic at the moment; igraph writes only the LEDA graph section which supports one selected vertex and edge
#' attribute and no layout information or visual attributes.
#' \describe{
#'   \item{vertex.attr}{Name of vertex attribute to include in the file.}
#'   \item{edge.attr}{Name of edge attribute to include in the file.}
#' }
#' @section DOT format:
#' DOT is the format used by the widely known GraphViz software, see <https://www.graphviz.org> for details.
#' The grammar of the DOT format can be found here: <https://www.graphviz.org/doc/info/lang.html>.
#' This is only a preliminary implementation, no visualization information is written.
#' This format is meant solely for interoperability with Graphviz. It is not recommended for
#' data exchange or archival.
#'
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @seealso [read_graph()]
#' @references Adai AT, Date SV, Wieland S, Marcotte EM. LGL: creating a map of
#' protein function with an algorithm for visualizing very large biological
#' networks. *J Mol Biol.* 2004 Jun 25;340(1):179-90.
#' @family foreign
#' @export
#' @keywords graphs
#' @examples
#'
#' g <- make_ring(10)
#' file <- tempfile(fileext = ".txt")
#' write_graph(g, file, "edgelist")
#' if (!interactive()) {
#'   unlink(file)
#' }
#'
write_graph <- function(
  graph,
  file,
  format = c(
    "edgelist",
    "pajek",
    "ncol",
    "lgl",
    "graphml",
    "dimacs",
    "gml",
    "dot",
    "leda"
  ),
  ...
) {
  ensure_igraph(graph)
  if (missing(format)) {
    format <- format_from_file_extension(
      file,
      c("graphml", "gml", "pajek")
    ) %||%
      "edgelist"
  }
  if (is.character(file)) {
    # The C writers do not expand `~`.
    file <- path.expand(file)
  }
  if (!is.character(file) || length(grep("://", file, fixed = TRUE)) > 0) {
    tmpfile <- TRUE
    origfile <- file
    file <- tempfile()
  } else {
    tmpfile <- FALSE
  }

  format <- igraph_match_arg(format)
  if (format %in% c("graphml", "gml", "dot")) {
    graph <- prepare_attrs_for_export(graph, format)
    warn_logical_na_attrs(c(
      graph_attr(graph),
      vertex_attr(graph),
      edge_attr(graph)
    ))
  }
  res <- switch(
    format,
    "pajek" = write.graph.pajek(graph, file, ...),
    "edgelist" = write.graph.edgelist(graph, file, ...),
    "ncol" = write.graph.ncol(graph, file, ...),
    "lgl" = write.graph.lgl(graph, file, ...),
    "graphml" = write.graph.graphml(graph, file, ...),
    "dimacs" = write.graph.dimacs(graph, file, ...),
    "gml" = write.graph.gml(graph, file, ...),
    "dot" = write.graph.dot(graph, file, ...),
    "leda" = write.graph.leda(graph, file, ...)
  )

  if (tmpfile) {
    buffer <- read.graph.toraw(file)
    write.graph.fromraw(buffer, origfile)
  }

  invisible(res)
}

################################################################
# Plain edge list format, not sorted
################################################################

read.graph.edgelist <- function(file, n = 0, directed = TRUE) {
  read_graph_edgelist_impl(
    instream = file,
    n = n,
    directed = directed
  )
}

write.graph.edgelist <- function(graph, file) {
  write_graph_edgelist_impl(
    graph = graph,
    outstream = file
  )
}

################################################################
# NCOL and LGL formats, quite simple
################################################################

read.graph.ncol <- function(
  file,
  predef = character(0),
  names = TRUE,
  weights = c("auto", "yes", "no"),
  directed = FALSE
) {
  weights <- igraph_match_arg(weights)
  predef <- as.character(predef)
  read_graph_ncol_impl(
    instream = file,
    predefnames = if (length(predef) > 0) predef,
    names = names,
    weights = weights,
    directed = directed
  )
}

write.graph.ncol <- function(
  graph,
  file,
  names = "name",
  weights = "weight"
) {
  names <- as.character(names)
  weights <- as.character(weights)
  if (length(names) == 0 || !names %in% vertex_attr_names(graph)) {
    names <- NULL
  }
  if (length(weights) == 0 || !weights %in% edge_attr_names(graph)) {
    weights <- NULL
  }

  on.exit(.Call(Rx_igraph_finalizer))
  .Call(
    Rx_igraph_write_graph_ncol,
    graph,
    file,
    names,
    weights
  )
}

read.graph.lgl <- function(
  file,
  names = TRUE,
  weights = c("auto", "yes", "no"),
  directed = FALSE
) {
  weights <- igraph_match_arg(weights)
  read_graph_lgl_impl(
    instream = file,
    names = names,
    weights = weights,
    directed = directed
  )
}

write.graph.lgl <- function(
  graph,
  file,
  names = "name",
  weights = "weight",
  isolates = FALSE
) {
  names <- as.character(names)
  weights <- as.character(weights)
  if (length(names) == 0 || !names %in% vertex_attr_names(graph)) {
    names <- NULL
  }
  if (length(weights) == 0 || !weights %in% edge_attr_names(graph)) {
    weights <- NULL
  }

  on.exit(.Call(Rx_igraph_finalizer))
  .Call(
    Rx_igraph_write_graph_lgl,
    graph,
    file,
    names,
    weights,
    as.logical(isolates)
  )
}

read.graph.pajek <- function(file) {
  res <- read_graph_pajek_impl(
    instream = file
  )
  if ("type" %in% vertex_attr_names(res)) {
    type <- as.logical(V(res)$type)
    res <- delete_vertex_attr(res, "type")
    res <- set_vertex_attr(res, "type", value = type)
  }
  res
}

write.graph.pajek <- function(graph, file) {
  write_graph_pajek_impl(
    graph = graph,
    outstream = file
  )
}

read.graph.dimacs <- function(file, directed = TRUE) {
  res <- .Call(Rx_igraph_read_graph_dimacs, file, as.logical(directed))
  if (res[[1]][1] == "max") {
    graph <- res[[2]]
    graph <- set_graph_attr(graph, "problem", res[[1]])
    # The C reader returns zero-based vertex IDs
    graph <- set_graph_attr(graph, "source", res[[3]] + 1)
    graph <- set_graph_attr(graph, "target", res[[4]] + 1)
    E(graph)$capacity <- res[[5]]
    graph
  } else if (res[[1]][1] == "edge") {
    graph <- res[[2]]
    graph <- set_graph_attr(graph, "problem", res[[1]])
    V(graph)$label <- res[[3]]
    graph
  }
}

write.graph.dimacs <- function(
  graph,
  file,
  source = NULL,
  target = NULL,
  capacity = NULL
) {
  if (is.null(source)) {
    source <- graph_attr(graph, "source")
  }
  if (is.null(target)) {
    target <- graph_attr(graph, "target")
  }
  if (is.null(capacity)) {
    capacity <- edge_attr(graph, "capacity")
  }
  if (is.null(source) || is.null(target)) {
    cli::cli_abort(c(
      "{.arg source} and {.arg target} are required to write a DIMACS file.",
      i = "Pass them as arguments or set the {.code source} and {.code target} graph attributes."
    ))
  }
  n <- vcount(graph)
  is_vertex_id <- function(x) {
    is.numeric(x) &&
      length(x) == 1 &&
      !is.na(x) &&
      x >= 1 &&
      x <= n &&
      x == round(x)
  }
  if (!is_vertex_id(source) || !is_vertex_id(target)) {
    cli::cli_abort(
      "{.arg source} and {.arg target} must each be a single vertex ID between 1 and {n}."
    )
  }

  # The C writer expects zero-based vertex IDs
  on.exit(.Call(Rx_igraph_finalizer))
  .Call(
    Rx_igraph_write_graph_dimacs,
    graph,
    file,
    as.numeric(source) - 1,
    as.numeric(target) - 1,
    as.numeric(capacity)
  )
}

################################################################
# GraphML
################################################################

read.graph.graphml <- function(file, index = 0) {
  read_graph_graphml_impl(
    instream = file,
    index = index
  )
}

write.graph.graphml <- function(graph, file, prefixAttr = TRUE) {
  write_graph_graphml_impl(
    graph = graph,
    outstream = file,
    prefixattr = prefixAttr
  )
}

################################################################
# GML
################################################################

read.graph.gml <- function(file) {
  read_graph_gml_impl(
    instream = file
  )
}

write.graph.gml <- function(graph, file, id = NULL, creator = NULL) {
  if (!is.null(id)) {
    id <- as.numeric(id)
  }
  if (!is.null(creator)) {
    creator <- as.character(creator)
  }
  write_graph_gml_impl(
    graph = graph,
    outstream = file,
    options = "default",
    id = id,
    creator = creator
  )
}

################################################################
# UCINET DL
################################################################

read.graph.dl <- function(file, directed = TRUE) {
  read_graph_dl_impl(
    instream = file,
    directed = directed
  )
}

################################################################
# Dot
################################################################

write.graph.dot <- function(graph, file) {
  write_graph_dot_impl(
    graph = graph,
    outstream = file
  )
}

################################################################
# Download a file from the graph database for
# isomorphic problems
################################################################

#' Load a graph from the graph database for testing graph isomorphism.
#'
#' This function downloads a graph from a database created for the evaluation
#' of graph isomorphism testing algorithms.
#'
#' `graph_from_graphdb()` reads a graph from the graph database from an FTP or
#' HTTP server or from a local copy. It has two modes of operation:
#'
#' If the `url` argument is specified then it should the complete path to
#' a local or remote graph database file. In this case we simply call
#' [read_graph()] with the proper arguments to read the file.
#'
#' If `url` is `NULL`, and this is the default, then the filename is
#' assembled from the `base`, `prefix`, `type`, `n`,
#' `pair` and `which` arguments.
#'
#' Unfortunately the original graph database homepage is now defunct, but see
#' its old version at
#' <https://web.archive.org/web/20090215182331/http://amalfi.dis.unina.it/graph/db/doc/graphdbat.html>
#' for the actual format of a graph database file and other information.
#'
#' @param url Complete URL with the file to import. Default: `NULL`.
#' @inheritParams rlang::args_dots_empty
#' @param prefix Gives the prefix. See details below. Possible values:
#'   `iso`, `i2`, `si4`, `si6`, `mcs10`, `mcs30`,
#'   `mcs50`, `mcs70`, `mcs90`.
#' @param type Gives the graph type identifier. See details below. Possible
#'   values: `r001`, `r005`, `r01`, `r02`, `m2D`,
#'   `m2Dr2`, `m2Dr4`, `m2Dr6` `m3D`, `m3Dr2`,
#'   `m3Dr4`, `m3Dr6`, `m4D`, `m4Dr2`, `m4Dr4`,
#'   `m4Dr6`, `b03`, `b03m`, `b06`, `b06m`, `b09`,
#'   `b09m`.
#' @param n The number of vertices in the graph.
#' @param pair Specifies which graph of the pair to read. Possible values:
#'   `A` and `B`.
#' @param which Gives the number of the graph to read. For every graph type
#'   there are a number of actual graphs in the database. This argument specifies
#'   which one to read.
#' @param base The base address of the database. See details below.
#' @param compressed Logical, if TRUE than the file is expected to be
#'   compressed by gzip. If `url` is `NULL` then a \sQuote{`.gz`}
#'   suffix is added to the filename.
#' @param directed Logical, whether to create a directed graph.
#' @return A new graph object.
#' @author Gabor Csardi \email{csardi.gabor@@gmail.com}
#' @seealso [read_graph()], [isomorphic()]
#' @references M. De Santo, P. Foggia, C. Sansone, M. Vento: A large database
#' of graphs and its use for benchmarking graph isomorphism algorithms,
#' *Pattern Recognition Letters*, Volume 24, Issue 8 (May 2003)
#' @family foreign
#' @export
#' @keywords graphs
graph_from_graphdb <- function(
  url = NULL,
  ...,
  prefix = "iso",
  type = "r001",
  n = NULL,
  pair = "A",
  which = 0,
  base = "https://github.com/igraph/graphsdb/raw/refs/heads/main",
  compressed = TRUE,
  directed = TRUE
) {
  # BEGIN GENERATED ARG_HANDLE: graph_from_graphdb, do not edit, see tools/generate-migrations.R
  # fmt: skip
  if (...length() > 0L) {
    .arg_ambiguous <- base::intersect(base::names(base::substitute(...())), base::c("p"))
    if (base::length(.arg_ambiguous) > 0L) cli::cli_abort("Argument {.arg {(.arg_ambiguous[[1L]])}} matches multiple arguments of {.fn graph_from_graphdb}.")
    # Pre-3.0.0 signature: graph_from_graphdb(url, prefix, type, nodes, pair, which, base, compressed, directed)
    .old_signature <- function(prefix, type, nodes, pair, which, base, compressed, directed, ...) {
      if (...length() > 0L) {
        .arg_extra <- base::names(base::substitute(...()))
        .arg_extra <- .arg_extra[base::nzchar(.arg_extra)]
        if (base::length(.arg_extra) == 0L) cli::cli_abort("Too many arguments passed to {.fn graph_from_graphdb}.", call = base::parent.frame())
        cli::cli_abort(base::c("Unexpected argument passed to {.fn graph_from_graphdb}: {.arg {(.arg_extra)}}.", i = "Arguments after {.arg ...} must be spelled out in full."), call = base::parent.frame())
      }
      base::list(env = base::environment(), recovered = base::c(
        if (!base::missing(prefix)) base::c(prefix = "prefix"),
        if (!base::missing(type)) base::c(type = "type"),
        if (!base::missing(nodes)) base::c(n = "nodes"),
        if (!base::missing(pair)) base::c(pair = "pair"),
        if (!base::missing(which)) base::c(which = "which"),
        if (!base::missing(base)) base::c(base = "base"),
        if (!base::missing(compressed)) base::c(compressed = "compressed"),
        if (!base::missing(directed)) base::c(directed = "directed")
      ))
    }
    .arg_given <- base::c(
      if (!base::missing(prefix)) "prefix",
      if (!base::missing(type)) "type",
      if (!base::missing(pair)) "pair",
      if (!base::missing(which)) "which",
      if (!base::missing(base)) "base",
      if (!base::missing(compressed)) "compressed",
      if (!base::missing(directed)) "directed"
    )
    .arg_handle <- base::eval(base::as.call(base::c(base::quote(.old_signature), base::structure(base::rep(base::list(NULL), base::length(.arg_given)), names = .arg_given), base::quote(...))))
    .arg_recovered <- .arg_handle$recovered[!base::is.element(.arg_handle$recovered, .arg_given)]
    if (base::length(.arg_recovered) > 0L) {
      .arg_names <- base::names(.arg_recovered)
      .arg_conflict <- base::intersect(.arg_names, base::c(
        if (!base::missing(n)) "n"
      ))
      if (base::length(.arg_conflict) > 0L) cli::cli_abort(base::c("Argument {.arg {(.arg_conflict)}} of {.fn graph_from_graphdb} was supplied more than once.", i = "Pass it exactly once, by its new name {.arg {(.arg_conflict)}}."))
      for (.arg_i in base::seq_along(.arg_recovered)) base::do.call(base::delayedAssign, base::list(.arg_names[[.arg_i]], base::call("[[", .arg_handle$env, .arg_recovered[[.arg_i]]), base::baseenv(), base::environment()))
      .arg_dots <- base::substitute(...())
      .arg_tags <- base::as.character(base::names(.arg_dots))
      .arg_tags <- .arg_tags[base::nzchar(.arg_tags) & !base::vapply(.arg_dots, base::identical, base::logical(1L), base::quote(expr = ))]
      .arg_tag_of <- .arg_tags[base::match(.arg_recovered, base::c("prefix", "type", "nodes", "pair", "which", "base", "compressed", "directed")[base::pmatch(.arg_tags, base::c("prefix", "type", "nodes", "pair", "which", "base", "compressed", "directed"), duplicates.ok = TRUE)])]
      .arg_shown <- base::ifelse(base::is.na(.arg_tag_of), .arg_recovered, base::paste0(.arg_tag_of, " = "))
      lifecycle::deprecate_soft(
        "3.0.0",
        what = base::I("Calling `graph_from_graphdb()` with positional, abbreviated or renamed arguments"),
        details = base::c(
          i = base::paste0("Detected call:  graph_from_graphdb(", base::paste(base::c("url", .arg_shown), collapse = ", "), ")"),
          i = base::paste0("Use instead:    graph_from_graphdb(", base::paste(base::c("url", base::paste0(.arg_names, " = ")), collapse = ", "), ")")
        )
      )
    }
  }
  # END GENERATED ARG_HANDLE

  if (is.null(n) && is.null(url)) {
    cli::cli_abort("Either {.arg n}' or `{.arg url}' must be non-null.")
  }

  if (is.null(url)) {
    prefixes <- c("iso", "si6", "mcs10", "mcs30", "mcs50", "mcs70", "mcs90")
    types <- c(
      "r001",
      "r005",
      "r01",
      "r02",
      "m2D",
      "m2Dr2",
      "m2Dr4",
      "m2Dr6",
      "m3D",
      "m3Dr2",
      "m3Dr4",
      "m3Dr6",
      "m4D",
      "m4Dr2",
      "m4Dr4",
      "m4Dr6",
      "b03",
      "b03m",
      "b06",
      "b06m",
      "b09",
      "b09m"
    )
    sizecode <- if (n <= 100) {
      "s"
    } else if (n < 2000) {
      "m"
    } else {
      "l"
    } # "l" ????
    typegroups <- rep(
      c("rand", "m2D", "m3D", "m4D", "bvg"),
      c(4L, 5L, 3L, 4L, 6L)
    )
    typegroup <- typegroups[which(types == type)]

    if (!prefix %in% prefixes) {
      cli::cli_abort(c(
        "{.value {prefix}} is not a valid prefix.",
        i = "Must be one of {.value {prefixes}}."
      ))
    }
    if (!type %in% types) {
      cli::cli_abort(c(
        "{.value {type}} is not a valid graph type.",
        i = "Must be one of {.value {types}}."
      ))
    }
    suff <- if (compressed) ".gz" else ""
    filename <- paste(
      sep = "",
      base,
      "/",
      prefix,
      "/",
      typegroup,
      "/",
      type,
      "/",
      prefix,
      "_",
      type,
      "_",
      sizecode,
      n,
      ".",
      pair,
      formatC(which, width = 2, flag = "0"),
      suff
    )
  } else {
    filename <- url
  }

  ## ok, we have the filename

  f <- try(gzcon(file(filename, open = "rb")))
  if (inherits(f, "try-error")) {
    cli::cli_abort(
      "Cannot open URL provided in {.arg filename}: {.url {filename}}"
    )
  }

  buffer <- read.graph.toraw(f)
  f <- tempfile()
  write.graph.fromraw(buffer, f)

  read_graph_graphdb_impl(
    instream = f,
    directed = directed
  )
}

read.graph.graphdb <- function(file, directed = TRUE) {
  read_graph_graphdb_impl(
    instream = file,
    directed = directed
  )
}

write.graph.leda <- function(
  graph,
  file,
  vertex.attr = NULL,
  edge.attr = NULL
) {
  check_string(vertex.attr, allow_null = TRUE)
  check_string(edge.attr, allow_null = TRUE)
  # By default, write "name" and "weight" only if the graph has them,
  # so that graphs without them export without a warning.
  if (is.null(vertex.attr) && "name" %in% vertex_attr_names(graph)) {
    vertex.attr <- "name"
  }
  if (is.null(edge.attr) && "weight" %in% edge_attr_names(graph)) {
    edge.attr <- "weight"
  }
  warn_logical_na_attrs(c(
    vertex_attr(graph)[intersect(vertex.attr, vertex_attr_names(graph))],
    edge_attr(graph)[intersect(edge.attr, edge_attr_names(graph))]
  ))
  write_graph_leda_impl(
    graph = graph,
    outstream = file,
    names = vertex.attr,
    weights = edge.attr
  )
}

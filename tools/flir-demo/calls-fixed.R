# calls.R as the rules in rules/ should rewrite it. Kept in sync by hand, and
# compared against the rules' actual output by check.R.

library(igraph)
library(magrittr)

g <- make_ring(10)

# degree(): old formals graph, v, mode, loops, normalized

# by position: mode, loops and normalized all get named
degree(g, V(g), mode = "out", loops = FALSE, normalized = TRUE)
# by position, only mode
degree(g, 1:3, mode = "in")
# by an abbreviation of the old name
degree(g, mode = "out", loops = FALSE)
# already new style: left alone
degree(g, mode = "out")
# piped: the graph comes from the left-hand side
g |> degree(V(g), mode = "out")
g %>% degree(V(g), mode = "out")
g %T>% degree(V(g), mode = "out")
g %<>% simplify(TRUE, TRUE, edge_attr_combine = "first")
# magrittr with a `.` placeholder: the graph is not first, so positions are
# as written
g %>% degree(., V(.), mode = "out")
# with the native pipe, `.` is an ordinary value: the graph still comes
# first, so `.` binds to v and `"out"` to mode
g |> degree(., mode = "out")

# Left to the runtime recovery, not rewritten by position:
# a named argument shifts the unnamed ones
degree(g, v = 1:3, "out", TRUE)
# an empty slot
degree(g, , "out")
# `...` of a wrapper
my_degree <- function(...) degree(g, ..., "out")

# another package's degree(), named with `::`: left alone; a bare degree()
# would be rewritten whatever package it comes from
sna::degree(g, V(g), "out")

# sample_gnp(): old formals n, p, directed, loops
sample_gnp(10, 0.2, directed = TRUE, loops = FALSE)
sample_gnp(10, 0.2, directed = TRUE)

# simplify(): old formals graph, remove.multiple, remove.loops, edge.attr.comb
# edge.attr.comb is renamed edge_attr_combine
simplify(g, TRUE, TRUE, edge_attr_combine = "first")
simplify(g, edge_attr_combine = "sum")
igraph::simplify(g, edge_attr_combine = "sum")

# clique_size_counts(): old formals graph, min, max, maximal
clique_size_counts(g, min = 2, max = 4, maximal = TRUE)
# `mi` binds to min, `max` to max, `maxi` to maximal
clique_size_counts(g, min = 2, max = 4, maximal = TRUE)
# `ma` is ambiguous between max and maximal: an error in R, left alone
clique_size_counts(g, ma = 4)

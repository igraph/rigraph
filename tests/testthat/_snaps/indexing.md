# [<- counts an undirected loop twice, like [

    `value` must be even on the diagonal of an undirected graph.
    i A loop counts twice there: `2` makes one loop. `TRUE` makes one loop, too.

# [ refuses a non-numeric or missing edge attribute

    Code
      g[1, 2, attr = "label"]
    Condition
      Error in `g[1, 2, attr = "label"]`:
      ! Edge attribute "label" must be numeric or logical to index the adjacency matrix.
    Code
      g[from = 1, to = 3, attr = "label"]
    Condition
      Error in `g[from = 1, to = 3, attr = "label"]`:
      ! Edge attribute "label" must be numeric or logical to index the adjacency matrix.
    Code
      g[1, 2, attr = "foo"]
    Condition
      Error in `g[1, 2, attr = "foo"]`:
      ! The graph has no edge attribute "foo".

# [ manipulation handles errors properly

    Code
      g1[1:5, ] <- 1.5
    Condition
      Error in `[<-`:
      ! `value` must be a number of edges: a whole number, zero or more.
      i To set an edge attribute, give its name in `attr`.
    Code
      g1[1, 2] <- -1
    Condition
      Error in `[<-`:
      ! `value` must be a number of edges: a whole number, zero or more.
      i To set an edge attribute, give its name in `attr`.
    Code
      g1[1, 2] <- Inf
    Condition
      Error in `[<-`:
      ! `value` must be a number of edges: a whole number, zero or more.
      i To set an edge attribute, give its name in `attr`.

# [<- refuses to set the attribute of parallel edges

    Code
      g[1, 2] <- 7
    Condition
      Error in `[<-`:
      ! Cannot set edge attribute "weight" of a cell with parallel edges.
      i Set the attribute of the edges with `E(graph)[...]$weight <- value` instead.

# [<- refuses values that do not fit the cells

    Code
      g[1:2, 1:2, attr = "weight", loops = TRUE] <- 1:4
    Condition
      Error in `[<-`:
      ! Cannot assign different values to the same cell.
      i In an undirected graph, `[v, w]` and `[w, v]` are the same cell.
    Code
      g[1:2, 3, attr = "weight"] <- 1:3
    Condition
      Error in `[<-`:
      ! `value` must have length 1 or one element per cell (2), not 3.

# [<- changes a cell given more than once only once

    Code
      g[c(1, 1), 2, attr = "weight"] <- c(5, 7)
    Condition
      Error in `[<-`:
      ! Cannot assign different values to the same cell.


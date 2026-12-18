# [ refuses a non-numeric edge attribute

    Code
      g[1, 2, attr = "label"]
    Condition
      Error in `g[1, 2, attr = "label"]`:
      ! Edge attribute "label" must be numeric or logical to index the adjacency matrix.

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

# [<- refuses to set the attribute of parallel edges

    Code
      g[1, 2] <- 7
    Condition
      Error in `[<-`:
      ! Cannot set `weight` of a cell with parallel edges.
      i Set the attribute of the edges with `E(graph)[...]$weight <- value` instead.

# [<- refuses values that do not fit the cells

    Code
      g[1:2, 1:2, attr = "weight", loops = TRUE] <- 1:4
    Condition
      Error in `[<-`:
      ! Cannot assign different values to the cells `[v, w]` and `[w, v]` of an undirected graph.
    Code
      g[1:2, 3, attr = "weight"] <- 1:3
    Condition
      Error in `[<-`:
      ! `value` must have length 1 or one element per cell (2), not 3.


# classic: print.igraph.es() uses vertex names

    Code
      E(g)
    Output
      + 1/1 edge (vertex names):
      [1] A->B

# classic: vs printing

    Code
      V(g)[[1]]
    Output
      + 1/3 vertex, named:
        name color weight
      1    A   red     10
    Code
      V(g)[[2]]
    Output
      + 1/3 vertex, named:
        name color weight
      2    B   red      9
    Code
      V(g)[1:2]
    Output
      + 2/3 vertices, named:
      [1] A B
    Code
      V(g)[2:3]
    Output
      + 2/3 vertices, named:
      [1] B C

# classic: vs printing, complex attributes

    Code
      V(g)[[1]]
    Output
      + 1/3 vertex, named:
      $name
      [1] "A"
      
      $color
      [1] "red"
      
      $weight
      [1] 10
      
      $cplx
      $cplx[[1]]
      [1] 1 2 3 4
      
      
    Code
      V(g)[[2:3]]
    Output
      + 2/3 vertices, named:
      $name
      [1] "B" "C"
      
      $color
      [1] "red" "red"
      
      $weight
      [1] 9 3
      
      $cplx
      $cplx[[1]]
      [1] 1 2 3 4
      
      $cplx[[2]]
      [1] 1 2 3 4
      
      

# classic: es printing

    Code
      E(g)[[1]]
    Output
      + 1/3 edge (vertex names):
        tail head tid hid color weight
      1    A    B   1   2   red     10
    Code
      E(g)[[2:3]]
    Output
      + 2/3 edges (vertex names):
        tail head tid hid color weight
      2    A    C   1   3   red      9
      3    B    C   2   3   red      3

# classic: es printing, complex attributes

    Code
      E(g)[[1]]
    Output
      + 1/3 edge (vertex names):
      $color
      [1] "red"
      
      $weight
      [1] 10
      
      $cmpx
      $cmpx[[1]]
      [1] 1 2 3 4
      
      
    Code
      E(g)[[2:3]]
    Output
      + 2/3 edges (vertex names):
      $color
      [1] "red" "red"
      
      $weight
      [1] 9 3
      
      $cmpx
      $cmpx[[1]]
      [1] 1 2 3 4
      
      $cmpx[[2]]
      [1] 1 2 3 4
      
      

# classic: edge attributes print with `NA` vertex names

    Code
      print(g, full = TRUE, edge.attributes = TRUE)
    Output
      IGRAPH UN-- 3 3 -- Ring graph
      + attr: name (g/c), mutual (g/l), circular (g/l), name (v/c), w (e/n)
      + edges (vertex names) and their attributes:
            edge w
      [1] a --NA 1
      [2] NA--c  2
      [3] a --c  3

# classic: edge attributes are truncated at `max.print`

    Code
      print(g, full = TRUE, edge.attributes = TRUE)
    Output
      IGRAPH U--- 10 10 -- Ring graph
      + attr: name (g/c), mutual (g/l), circular (g/l), w (e/n), name (e/c)
      + edges and their attributes:
            edge w
      ['a'] 1--2 1
      ['b'] 2--3 2
       [ reached 'max' / getOption("max.print") -- omitted 3 rows ]
      [ reached getOption("max.print") -- omitted 5 edges ]
      

# classic: a graph without vertices prints no vertex attribute rows

    Code
      print(g, full = TRUE, vertex.attributes = TRUE)
    Output
      IGRAPH D--- 0 0 -- 
      + attr: x (v/n)
      + vertex attributes:


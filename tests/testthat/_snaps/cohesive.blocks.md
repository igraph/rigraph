# cohesive blocks are printed correctly for any number of vertices

    Code
      cohesive_blocks(triangle_with_path(4))
    Output
      Cohesive block structure:
      B-1      c 1, n 4
      '- B-2   c 2, n 3   ooo. 
    Code
      cohesive_blocks(triangle_with_path(10))
    Output
      Cohesive block structure:
      B-1      c 1, n 10
      '- B-2   c 2, n  3   ooo....... 
    Code
      cohesive_blocks(triangle_with_path(12))
    Output
      Cohesive block structure:
      B-1      c 1, n 12
      '- B-2   c 2, n  3   ooo....... .. 


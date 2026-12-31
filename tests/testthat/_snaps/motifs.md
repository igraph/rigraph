# motifs with callback output matches expected

    Code
      cat("Number of motifs found:", length(motif_data), "\n")
    Output
      Number of motifs found: 12 
    Code
      motif_data[1:2]
    Output
      [[1]]
      [[1]]$vids
      [1] 1 4 2
      
      [[1]]$isoclass
      [1] 3
      
      
      [[2]]
      [[2]]$vids
      [1] 1 4 3
      
      [[2]]$isoclass
      [1] 4
      
      

# count_motifs() and sample_motifs() check the length of cut_prob

    Code
      count_motifs(g, 3, cut_prob = c(0, 0))
    Condition
      Error in `count_motifs()`:
      ! `cut_prob` must be the same length as `size`

---

    Code
      sample_motifs(g, 3, cut_prob = c(0, 0))
    Condition
      Error in `sample_motifs()`:
      ! `cut_prob` must be the same length as `size`


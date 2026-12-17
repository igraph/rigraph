# stochastic_matrix() rejects a non-scalar column_wise

    Code
      stochastic_matrix(make_ring(3), column_wise = c(TRUE, FALSE))
    Condition
      Error in `stochastic_matrix()`:
      ! `column_wise` must be a single logical value, not a logical vector.


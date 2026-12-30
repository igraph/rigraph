# sample_degseq() works -- exponential degree error

    Code
      sample_degseq(exponential_degrees, algorithm = "vl")
    Condition
      Error in `degree_sequence_game_impl()`:
      ! Cannot make a connected graph from the given degree sequence. Invalid value
      Source: <file>:<line>

# sample_degseq() works -- Power-law degree error

    Code
      sample_degseq(powerlaw_degrees, algorithm = "vl")
    Condition
      Error in `degree_sequence_game_impl()`:
      ! Cannot realize the given degree sequence as an undirected, simple graph. Invalid value
      Source: <file>:<line>

# sample_sbm() rejects a number of vertices that differs from the block sizes

    Code
      sample_sbm(9, pref_matrix = pm, block_sizes = c(4, 6))
    Condition
      Error in `sample_sbm()`:
      ! Sum of the block sizes (10) must equal the number of vertices (9).

# sample_correlated_gnp() validates the permutation

    Code
      sample_correlated_gnp(gnp_graph, corr = 0.5, permutation = c(1, 2, 3))
    Condition
      Error in `sample_correlated_gnp()`:
      ! `permutation` must have length equal to the number of vertices.
      i Expected length 4, got 3.

---

    Code
      sample_correlated_gnp(gnp_graph, corr = 0.5, permutation = c(NA, 2, 3, 4))
    Condition
      Error in `sample_correlated_gnp()`:
      ! `permutation` must not contain missing values.
      i Found NA at position 1.

---

    Code
      sample_correlated_gnp(gnp_graph, corr = 0.5, permutation = c(1.5, 2, 3, 4))
    Condition
      Error in `sample_correlated_gnp()`:
      ! `permutation` must contain whole numbers.
      i Found 1.5 at position 1.

---

    Code
      sample_correlated_gnp(gnp_graph, corr = 0.5, permutation = c(1, 2, 3, 5))
    Condition
      Error in `sample_correlated_gnp()`:
      ! `permutation` must contain values between 1 and 4.
      i Found 5 at position 4.

---

    Code
      sample_correlated_gnp(gnp_graph, corr = 0.5, permutation = c(1, 1, 2, 3))
    Condition
      Error in `sample_correlated_gnp()`:
      ! `permutation` must not contain duplicate values.
      i Found 1 more than once.

# sample_correlated_gnp_pair() validates the permutation

    Code
      sample_correlated_gnp_pair(4, corr = 0.5, p = 0.5, permutation = "1")
    Condition
      Error in `sample_correlated_gnp_pair()`:
      ! `permutation` must be a numeric vector, not a string.

---

    Code
      sample_correlated_gnp_pair(4, corr = 0.5, p = 0.5, permutation = 1:5)
    Condition
      Error in `sample_correlated_gnp_pair()`:
      ! `permutation` must have length equal to the number of vertices.
      i Expected length 4, got 5.

---

    Code
      sample_correlated_gnp_pair(4, corr = 0.5, p = 0.5, permutation = c(0, 1, 2, 3))
    Condition
      Error in `sample_correlated_gnp_pair()`:
      ! `permutation` must contain values between 1 and 4.
      i Found 0 at position 1.

---

    Code
      sample_correlated_gnp_pair(4, corr = 0.5, p = 0.5, permutation = c(4, 4, 4, 1))
    Condition
      Error in `sample_correlated_gnp_pair()`:
      ! `permutation` must not contain duplicate values.
      i Found 4 more than once.

# sample_pa_age() covers tail args by name and recovers positional calls

    Code
      sample_pa_age(10, 1, -1, out_seq = rep(1, 9))
    Condition
      Error in `sample_pa_age()`:
      ! `out_seq` must have length 10, not 9.

# sample_pa_age() warns about arguments ignored with `time_window`

    Code
      g_ignored <- sample_pa_age(30, pa_exp = 1, aging_exp = -0.5, m = 2,
        zero_age_appeal = 1, deg_coef = 2, age_coef = 3, time_window = 10)
    Condition
      Warning:
      `zero_age_appeal`, `deg_coef`, and `age_coef` are ignored when `time_window` is given.
      Warning:
      Relying on the default `directed = TRUE` of `sample_pa_age()` was deprecated in igraph 3.0.0.
      i The default will change to `directed = FALSE` in a future version.
      i Pass `directed = TRUE` to keep the current behavior.

# sample_grg(nodes = ) is deprecated but still works

    Code
      g <- sample_grg(nodes = 10, radius = 1)
    Condition
      Warning:
      The `nodes` argument of `sample_grg()` is deprecated as of igraph 3.0.0.
      i Please use the `n` argument instead.

# sample_grg() rejects `n` supplied both directly and as `nodes`

    Code
      sample_grg(n = 10, radius = 1, nodes = 10)
    Condition
      Error in `sample_grg()`:
      ! Argument `n` of `sample_grg()` was supplied more than once.
      i It was also supplied via its legacy name `nodes`.

# sample_grg(nodes = ) keeps the old order for positional values

    Code
      g <- sample_grg(nodes = 10, 0.5, TRUE)
    Condition
      Warning:
      The `nodes` argument of `sample_grg()` is deprecated as of igraph 3.0.0.
      i Please use the `n` argument instead.
      Warning:
      Calling `sample_grg()` with positional, abbreviated or renamed arguments was deprecated in igraph 3.0.0.
      i Detected call: sample_grg(n, radius, torus)
      i Use instead: sample_grg(n, radius, torus = )

# sample_pa() rejects a start_graph that is not a graph

    Code
      sample_pa(10, start_graph = 1)
    Condition
      Error in `sample_pa()`:
      ! `start_graph` must be an <igraph> object, not a number.


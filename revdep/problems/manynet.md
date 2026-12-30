# manynet (2.5.0)

* GitHub: <https://github.com/stocnet/manynet>
* Email: <mailto:james.hollway@graduateinstitute.ch>
* GitHub mirror: <https://github.com/cran/manynet>

Run `revdepcheck::revdep_details(, "manynet")` for more info

## Newly broken

*   checking tests ... ERROR
     ```
     ...
       Expected `unname(diag(as_matrix(looped)))` to equal `rep(1, 4)`.
       Differences:
         `actual`: 2.0 2.0 2.0 2.0
       `expected`: 1.0 1.0 1.0 1.0
       
       ── Failure ('test-modif_influence.R:17:3'): to_influence() keeps self-loops as self-weights ──
       Expected `W["A", "A"]` to equal `2/3`.
       Differences:
         `actual`: 0.80
       `expected`: 0.67
       
       
       [ FAIL 15 | WARN 4753 | SKIP 127 | PASS 9048 ]
       Error:
       ! Test failures.
       Warning messages:
       1: Calling `make_ring()` with positional or abbreviated arguments was deprecated
       in igraph 3.0.0.
       ℹ Detected call: make_ring(n, directed)
       ℹ Use instead: make_ring(n, directed = ) 
       2: The `attr` argument of `as_adjacency_matrix()` is deprecated as of igraph
       3.0.0.
       ℹ Please use the `weights` argument instead.
       ℹ `attr = NULL` becomes `weights = NA`, not `weights = NULL`. 
       Execution halted
     ```


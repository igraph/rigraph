# fastRG (0.4.0)

* GitHub: <https://github.com/RoheLab/fastRG>
* Email: <mailto:alexpghayes@gmail.com>
* GitHub mirror: <https://github.com/cran/fastRG>

Run `revdepcheck::revdep_details(, "fastRG")` for more info

## Newly broken

*   checking tests ... ERROR
     ```
     ...
       
           equals, is_less_than, not
       
       Saving _problems/test-poisson_edges-35.R
       Saving _problems/test-poisson_edges-40.R
       [ FAIL 2 | WARN 1 | SKIP 0 | PASS 111 ]
       
       ══ Failed tests ════════════════════════════════════════════════════════════════
       ── Failure ('test-poisson_edges.R:35:3'): undirected graphs poisson_edges = FALSE ──
       Expected `max(as_adjacency_matrix(igraph))` to equal 1.
       Differences:
         `actual`: 2.0
       `expected`: 1.0
       
       ── Failure ('test-poisson_edges.R:40:3'): undirected graphs poisson_edges = FALSE ──
       Expected `max(as_adjacency_matrix(tbl_graph))` to equal 1.
       Differences:
         `actual`: 2.0
       `expected`: 1.0
       
       
       [ FAIL 2 | WARN 1 | SKIP 0 | PASS 111 ]
       Error:
       ! Test failures.
       Execution halted
     ```


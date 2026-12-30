# handwriter (3.3.0)

* GitHub: <https://github.com/CSAFE-ISU/handwriter>
* Email: <mailto:srein@iastate.edu>
* GitHub mirror: <https://github.com/cran/handwriter>

Run `revdepcheck::revdep_details(, "handwriter")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     Skeletonizing writing...
     Splitting document into components...
     Merging nodes...
     Finding paths...
     Warning in igraph::graph_from_adjacency_matrix(unusedAdj, mode = "undirected") :
       `graph_from_adjacency_matrix()` counts a loop of an undirected graph twice on
     the diagonal of the adjacency matrix as of igraph 3.0.0; it counted once
     before.
     ℹ Give `loops` to choose: `loops = "twice"` keeps the new behavior, `loops =
       "once"` the earlier one.
     This warning is displayed once per session.
     Error in `igraph::graph_from_adjacency_matrix()`:
     ! The diagonal of `adjmatrix` must be even with `loops = "twice"`.
     ℹ A diagonal entry counts each loop twice. Use `loops = "once"` if it is the
       number of loops.
     Backtrace:
         ▆
      1. └─handwriter::processHandwriting(csafe_document$thin, dim(csafe_document$image))
      2.   └─handwriter:::getPaths(comps = comps, dims = dims)
      3.     └─handwriter (local) getAllLoops(comps = comps, dims = dims)
      4.       └─handwriter (local) getLoopsForComponent(...)
      5.         └─igraph::graph_from_adjacency_matrix(unusedAdj, mode = "undirected")
      6.           └─cli::cli_abort(...)
      7.             └─rlang::abort(...)
     Execution halted
     ```

*   checking tests ... ERROR
     ```
     ...
        1. └─handwriter::processDocument(...) at test-process-writing.R:5:3
        2.   └─handwriter::processHandwriting(doc$thin, dim(doc$image))
        3.     └─handwriter:::getPaths(comps = comps, dims = dims)
        4.       └─handwriter (local) getAllLoops(comps = comps, dims = dims)
        5.         └─handwriter (local) getLoopsForComponent(...)
        6.           └─igraph::graph_from_adjacency_matrix(unusedAdj, mode = "undirected")
        7.             └─cli::cli_abort(...)
        8.               └─rlang::abort(...)
       ── Error ('test-process-writing.R:31:3'): processHandwriting works on w0016_s01_pLND_r01.png ──
       Error in `igraph::graph_from_adjacency_matrix(unusedAdj, mode = "undirected")`: The diagonal of `adjmatrix` must be even with `loops = "twice"`.
       i A diagonal entry counts each loop twice. Use `loops = "once"` if it is the number of loops.
       Backtrace:
           ▆
        1. └─handwriter::processHandwriting(actual$thin, dim(actual$image)) at test-process-writing.R:31:3
        2.   └─handwriter:::getPaths(comps = comps, dims = dims)
        3.     └─handwriter (local) getAllLoops(comps = comps, dims = dims)
        4.       └─handwriter (local) getLoopsForComponent(...)
        5.         └─igraph::graph_from_adjacency_matrix(unusedAdj, mode = "undirected")
        6.           └─cli::cli_abort(...)
        7.             └─rlang::abort(...)
       
       [ FAIL 2 | WARN 3781 | SKIP 25 | PASS 164 ]
       Error:
       ! Test failures.
       Execution halted
     ```

## In both

*   checking compilation flags used ... NOTE
     ```
     Compilation used the following non-portable flag(s):
       ‘-Wdate-time’ ‘-Werror=format-security’ ‘-Wformat’
     ```


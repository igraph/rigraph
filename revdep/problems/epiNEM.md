# epiNEM (1.36.0)

* GitHub: <https://github.com/cbg-ethz/epiNEM>
* Email: <mailto:martinpirkl@yahoo.de>
* GitHub mirror: <https://github.com/cran/epiNEM>

Run `revdepcheck::revdep_details(, "epiNEM")` for more info

## Newly broken

*   checking examples ... ERROR
     ```
     ...
     > rownames(data) <- paste("E", 1:100, sep = "_")
     > res <- epiNEM(data, method = "exhaustive")
     > plot(res)
     Warning: `graph.adjacency()` was deprecated in igraph 2.0.0.
     ℹ Please use `graph_from_adjacency_matrix()` instead.
     ℹ The deprecated feature was likely used in the epiNEM package.
       Please report the issue at <https://github.com/cbg-ethz/epiNEM/issues>.
     Warning: `layout.fruchterman.reingold()` was deprecated in igraph 2.1.0.
     ℹ Please use `layout_with_fr()` instead.
     ℹ The deprecated feature was likely used in the igraph package.
       Please report the issue at <https://github.com/igraph/rigraph/issues>.
     Error in `plot.igraph()`:
     ! Invalid length for edge aesthetic arrow.size.
     ✖ It has length 8, but must be length 1 or 5.
     ℹ The graph has 5 edges.
     Backtrace:
         ▆
      1. ├─base::plot(res)
      2. └─epiNEM:::plot.epiNEM(res)
      3.   └─igraph::plot.igraph(...)
      4.     └─igraph:::i.check_aes_lengths(...)
      5.       └─igraph (local) one_scope(edge, ec, "edge", "edges")
      6.         └─cli::cli_abort(...)
      7.           └─rlang::abort(...)
     Execution halted
     ```

*   checking re-building of vignette outputs ... ERROR
     ```
     ...
     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     <error/rlang_error>
     Error in `plot.igraph()`:
     ! Invalid length for edge aesthetic arrow.size.
     ✖ It has length 8, but must be length 1 or 5.
     ℹ The graph has 5 edges.
     ---
     Backtrace:
         ▆
      1. ├─base::plot(res)
      2. └─epiNEM:::plot.epiNEM(res)
      3.   └─igraph::plot.igraph(...)
     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     
     Error: processing vignette 'epiNEM.Rmd' failed with diagnostics:
     Invalid length for edge aesthetic arrow.size.
     ✖ It has length 8, but must be length 1 or 5.
     ℹ The graph has 5 edges.
     --- failed re-building ‘epiNEM.Rmd’
     
     SUMMARY: processing the following file failed:
       ‘epiNEM.Rmd’
     
     Error: Vignette re-building failed.
     Execution halted
     ```

## In both

*   checking foreign function calls ... NOTE
     ```
     Foreign function call to a different package:
       .Call("getTruthTable_R", ..., PACKAGE = "BoolNet")
     See chapter ‘System and foreign language interfaces’ in the ‘Writing R
     Extensions’ manual.
     ```

*   checking R code for possible problems ... NOTE
     ```
     SimEpiNEM: no visible global function definition for ‘epiNEM2Bg’
     SimEpiNEM: no visible global function definition for ‘dummyCNOlist’
     SimEpiNEM: no visible global function definition for ‘readSIF’
     SimEpiNEM: no visible global function definition for ‘preprocessing’
     SimEpiNEM: no visible global function definition for ‘absorption’
     SimEpiNEM: no visible global function definition for ‘bnem’
     SimEpiNEM: no visible binding for global variable ‘popSize’
     SimEpiNEM: no visible global function definition for ‘computeFc’
     SimEpiNEM: no visible global function definition for
       ‘simulateStatesRecursive’
     SimEpiNEM: no visible global function definition for ‘dnf2adj’
     epiNEM: no visible binding for global variable ‘inference’
     plot.epiSim: no visible binding for global variable ‘sim’
     plot.epiSim: no visible global function definition for ‘layout’
     plot.epiSim: no visible global function definition for ‘boxplot’
     plot.epiSim: no visible global function definition for ‘abline’
     plot.epiSim: no visible global function definition for ‘axis’
     Undefined global functions or variables:
       abline absorption axis bnem boxplot computeFc dnf2adj dummyCNOlist
       epiNEM2Bg inference layout popSize preprocessing readSIF sim
       simulateStatesRecursive
     Consider adding
       importFrom("graphics", "abline", "axis", "boxplot", "layout")
     to your NAMESPACE file.
     ```


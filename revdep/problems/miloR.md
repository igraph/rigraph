# miloR (2.8.1)

* GitHub: <https://github.com/MarioniLab/miloR>
* Email: <mailto:michael.morgan@abdn.ac.uk>
* GitHub mirror: <https://github.com/cran/miloR>

Run `revdepcheck::revdep_details(, "miloR")` for more info

## Newly broken

*   checking tests ... ERROR
     ```
     ...
       - Guides are collected
       
       Layout:
       2 patch areas, spanning 2 columns and 1 rows
       
           t l b r
       1:  1 1 1 1
       2:  1 2 1 2
       Coefficients not estimable: ConditionA 
       [ FAIL 1 | WARN 3 | SKIP 0 | PASS 205 ]
       
       ══ Failed tests ════════════════════════════════════════════════════════════════
       ── Error ('test_makeNhoods.R:100:5'): No errors arise with any of the possible inputs (igraph or milo object, named or unnamed) ──
       Error in `set_vertex_attr(sim1.graph, "name", index = V(sim1.graph), as.character(colnames(sim1.mylo)))`: Argument `vertices` of `set_vertex_attr()` was supplied more than once.
       ℹ It was also supplied via its legacy name `index`.
       Backtrace:
           ▆
        1. └─igraph::set_vertex_attr(sim1.graph, "name", index = V(sim1.graph), as.character(colnames(sim1.mylo))) at test_makeNhoods.R:100:5
        2.   └─cli::cli_abort(...)
        3.     └─rlang::abort(...)
       
       [ FAIL 1 | WARN 3 | SKIP 0 | PASS 205 ]
       Error:
       ! Test failures.
       Execution halted
     ```

*   checking re-building of vignette outputs ... ERROR
     ```
     ...
     
     Quitting from milo_gastrulation.Rmd:420-426 [unnamed-chunk-36]
     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     <error/rlang_error>
     Error in `plotNhoodExpressionGroups()`:
     ! features is empty
     ---
     Backtrace:
         ▆
      1. └─miloR::plotNhoodExpressionGroups(...)
     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     
     Error: processing vignette 'milo_gastrulation.Rmd' failed with diagnostics:
     features is empty
     --- failed re-building ‘milo_gastrulation.Rmd’
     
     --- re-building ‘milo_glmm.Rmd’ using rmarkdown
     Warning: call dbDisconnect() when finished working with a connection
     --- finished re-building ‘milo_glmm.Rmd’
     
     SUMMARY: processing the following file failed:
       ‘milo_gastrulation.Rmd’
     
     Error: Vignette re-building failed.
     Execution halted
     ```

## In both

*   checking top-level files ... NOTE
     ```
     Non-standard files/directories found at top level:
       ‘codecov.yml’ ‘miloR.R’ ‘miloR_sticker.png’ ‘milo_schematic.png’
     ```

*   checking dependencies in R code ... NOTE
     ```
     Unexported object imported by a ':::' call: ‘S4Vectors:::disableValidity’
       See the note in ?`:::` about the use of this operator.
     ```

*   checking R code for possible problems ... NOTE
     ```
     ...
     plotNhoodExpressionGroups: no visible binding for global variable
       ‘feature’
     plotNhoodExpressionGroups: no visible binding for global variable
       ‘logFC_rank’
     plotNhoodExpressionGroups: no visible binding for global variable
       ‘avg_expr’
     plotNhoodExpressionGroups: no visible binding for global variable ‘.’
     plotNhoodExpressionGroups: no visible binding for global variable
       ‘label’
     plotNhoodGraph: no visible binding for global variable ‘weight’
     plotNhoodGraph: no visible binding for global variable ‘size’
     plotNhoodGraphDA: no visible binding for global variable ‘layout’
     plotNhoodGroups: no visible binding for global variable ‘layout’
     plotNhoodMA: no visible binding for global variable ‘logCPM’
     plotNhoodMA: no visible binding for global variable ‘logFC’
     plotNhoodMA: no visible binding for global variable ‘Sig’
     plotNhoodSizeHist: no visible binding for global variable ‘nh_size’
     testNhoods: no visible global function definition for ‘type’
     Undefined global functions or variables:
       . Nhood NhoodGroup Sig SpatialFDR avg_expr cond feature is_signif
       label layout logCPM logFC logFC_color logFC_rank nh_size size type
       values weight y
     Consider adding
       importFrom("graphics", "layout")
     to your NAMESPACE file.
     ```

*   checking Rd line widths ... NOTE
     ```
     Rd file 'checkSeparation.Rd':
       \examples lines wider than 100 characters:
          test.meta <- data.frame("Condition"=c(rep("A", 3), rep("B", 3)), "Replicate"=rep(c("R1", "R2", "R3"), 2))
     
     Rd file 'findNhoodMarkers.Rd':
       \examples lines wider than 100 characters:
          test.meta <- data.frame("Condition"=c(rep("A", 3), rep("B", 3)), "Replicate"=rep(c("R1", "R2", "R3"), 2))
          da.res <- testNhoods(milo, design=~0 + Condition, design.df=test.meta[colnames(nhoodCounts(milo)), ])
     
     Rd file 'fitGLMM.Rd':
       \examples lines wider than 100 characters:
                                REML = TRUE, glmm.control=glmm.control, dispersion=dispersion, solver="Fisher")
     
     Rd file 'testDiffExp.Rd':
       \examples lines wider than 100 characters:
          test.meta <- data.frame("Condition"=c(rep("A", 3), rep("B", 3)), "Replicate"=rep(c("R1", "R2", "R3"), 2))
     
     Rd file 'testNhoods.Rd':
       \examples lines wider than 100 characters:
          test.meta <- data.frame("Condition"=c(rep("A", 3), rep("B", 3)), "Replicate"=rep(c("R1", "R2", "R3"), 2))
          da.res <- testNhoods(milo, design=~Condition, design.df=test.meta[colnames(nhoodCounts(milo)), ], norm.method="TMM")
     
     These lines will be truncated in the PDF manual.
     ```

*   checking Rd cross-references ... NOTE
     ```
     Found the following Rd file(s) with Rd \link{} targets missing package
     anchors:
       Milo.Rd: SingleCellExperiment-class
       buildGraph.Rd: SingleCellExperiment-class
       testNhoods.Rd: BiocParallelParam-class
     Please provide package anchors for all Rd \link{} targets not in the
     package itself and the base packages.
     ```

*   checking compilation flags used ... NOTE
     ```
     Compilation used the following non-portable flag(s):
       ‘-Wdate-time’ ‘-Werror=format-security’ ‘-Wformat’
     ```


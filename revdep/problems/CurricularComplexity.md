# CurricularComplexity (1.1.0)

* Email: <mailto:reepindp@ucmail.uc.edu>
* GitHub mirror: <https://github.com/cran/CurricularComplexity>

Run `revdepcheck::revdep_details(, "CurricularComplexity")` for more info

## Newly broken

*   checking re-building of vignette outputs ... ERROR
     ```
     ...
     
     Quitting from CurricularComplexity-demo.Rmd:67-69 [unnamed-chunk-5]
     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     <error/rlang_error>
     Error in `set_vertex_attr()`:
     ! Argument `vertices` of `set_vertex_attr()` was supplied more than
       once.
     ℹ It was also supplied via its legacy name `index`.
     ---
     Backtrace:
         ▆
      1. └─CurricularComplexity::plot_plan_of_study(example_plan_of_study)
      2.   └─igraph::set_vertex_attr(plan_of_study, "cruciality", index = V(plan_of_study), crucialities)
     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     
     Error: processing vignette 'CurricularComplexity-demo.Rmd' failed with diagnostics:
     Argument `vertices` of `set_vertex_attr()` was supplied more than once.
     ℹ It was also supplied via its legacy name `index`.
     --- failed re-building ‘CurricularComplexity-demo.Rmd’
     
     SUMMARY: processing the following file failed:
       ‘CurricularComplexity-demo.Rmd’
     
     Error: Vignette re-building failed.
     Execution halted
     ```


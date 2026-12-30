# autograph (1.3.1)

* GitHub: <https://github.com/stocnet/autograph>
* Email: <mailto:james.hollway@graduateinstitute.ch>
* GitHub mirror: <https://github.com/cran/autograph>

Run `revdepcheck::revdep_details(, "autograph")` for more info

## Newly broken

*   checking tests ... ERROR
     ```
     ...
         'test-layout_scaling.R:26:3', 'test-layout_scaling.R:40:3',
         'test-layout_scaling.R:53:3', 'test-layout_scaling.R:62:3',
         'test-layout_scaling.R:73:3', 'test-layout_scaling.R:83:3',
         'test-plot_gof.R:27:3', 'test-plot_gof.R:37:3', 'test-plot_gof.R:48:3',
         'test-plot_gof.R:64:3', 'test-plot_summaries.R:14:3',
         'test-plot_summaries.R:28:3', 'test-plot_summaries.R:45:3',
         'test-plot_summaries.R:62:3', 'test-plot_summaries.R:82:3',
         'test-plot_summaries.R:96:3', 'test-plot_summaries.R:126:3',
         'test-plot_summaries.R:208:3', 'test-plot_summaries.R:234:3',
         'test-plot_summaries.R:258:3', 'test-plot_summaries.R:278:3',
         'test-plot_summaries.R:298:3', 'test-plot_summaries.R:323:3'
       • {goldfish} is not installed (6): 'test-plot_goldfish.R:258:3',
         'test-plot_goldfish.R:267:3', 'test-plot_goldfish.R:275:3',
         'test-plot_goldfish.R:287:3', 'test-plot_goldfish.R:299:3',
         'test-plot_goldfish.R:312:3'
       
       ══ Failed tests ════════════════════════════════════════════════════════════════
       ── Failure ('test-graph_completion.R:193:3'): only a symbol is looked up, and never a call ──
       Expected `autograph:::.completion_object("net", environment())` to be an S3 object.
       Actual OO type: none.
       
       [ FAIL 1 | WARN 4 | SKIP 208 | PASS 1573 ]
       Error:
       ! Test failures.
       Execution halted
     ```


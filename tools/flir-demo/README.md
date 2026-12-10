# flir migration rules on sample calls

*Handbook: [`architecture/r-layer/conventions/`](/handbook/architecture/r-layer/conventions/README.md) is the node this folder serves.*

`calls.R` holds old-style calls to `degree()`, `sample_gnp()`, `simplify()` and `clique_size_counts()`,
each with a comment saying what the rules should do with it.
`rules/` holds the rules igraph writes for those four functions,
and `calls-fixed.R` holds `calls.R` as those rules should rewrite it.

To check that the rule files are well-formed and still produce `calls-fixed.R`, run from the repository root:

```sh
Rscript tools/flir-demo/check.R
```

To see the rules at work, rewrite `calls.R` in place from the repository root and read the diff:

```r
flir::fix(
  "tools/flir-demo/calls.R",
  linters = list.files("tools/flir-demo/rules", full.names = TRUE)
)
```

```sh
git diff tools/flir-demo/calls.R
git checkout tools/flir-demo/calls.R
```

`flir::lint()` with the same arguments lists the matches without changing the file.

After a change to `R/flir.R`, its template `inst/flir/rule.yml.mustache` or the registry,
regenerate the rules before running flir or `check.R` again, from the repository root:

```sh
Rscript tools/generate-flir-rules.R
Rscript -e 'pkgload::load_all(); flir_write_rules("tools/flir-demo/rules", c("degree", "sample_gnp", "simplify", "clique_size_counts"))'
```

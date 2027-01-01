# Keep the in-place ARG_HANDLE blocks in sync with the registry during
# development: regenerate them before the tests run so editing any registry
# file under tools/migrations/ and re-running the tests refreshes the
# spliced code.
#
# tools/ is excluded from the built package (.Rbuildignore), so this is a no-op
# under `R CMD check` of the tarball; it only fires from a source checkout
# (devtools::test(), covr). The generator only rewrites a file when its block
# actually changes, so a clean tree stays clean. CI additionally guards against
# committed drift (see .github/workflows/custom/before-install).
# The migration generator. tools/ is excluded from the built package, so it
# only exists in a source checkout.
migration_generator_path <- function() {
  testthat::test_path("..", "..", "tools", "generate-migrations.R")
}

# The generator's functions, sourced into a fresh environment, for tests of
# the generator itself. Skips the test when the generator is not available.
migration_generator_env <- function() {
  generator <- migration_generator_path()
  testthat::skip_if_not(
    file.exists(generator),
    "tools/generate-migrations.R is only available in a source checkout"
  )
  gen_env <- new.env()
  sys.source(generator, envir = gen_env)
  gen_env
}

local({
  generator <- migration_generator_path()
  if (!file.exists(generator)) {
    return(invisible())
  }
  src_dir <- testthat::test_path("..", "..", "R")

  gen_env <- new.env()
  sys.source(generator, envir = gen_env)
  registry <- gen_env$migration_registry_files(
    testthat::test_path("..", "..")
  )
  if (length(registry) == 0) {
    return(invisible())
  }
  suppressMessages(gen_env$generate_migrations(registry, src_dir))
})

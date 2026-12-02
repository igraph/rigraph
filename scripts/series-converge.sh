#!/bin/bash
# Does a forward series still carry the same package as the series it replaces?
#
# A forward series is the same series rebuilt on a newer `main`
# (.claude/skills/series-forward/SKILL.md). Its *history* differs by construction -- a
# regenerated seed, version counters renumbered as a true counter, the ported
# commits the replay leaves behind -- and its *content* must not. So the
# statement a cutover rests on is about trees, not ancestry:
#
#   at the end of a forwarding, `<S>-dev` and `<S>-fwd-dev` are identical, or
#   every difference between them is explicable.
#
# This prints the difference and sorts it into those two, so "explicable" is
# something a reader checks rather than something a cutover assumes. Nothing is
# hidden: an explained difference is still printed, with its line counts, so one
# that changed by more than its explanation accounts for stays visible rather
# than being filed away.
#
# It is also why the loop keeps consuming a base series that has a live forward
# counterpart (scripts/series-advance.sh, stage 5). A base frozen where the
# forward went live can only be compared at the commit it stopped on, which is
# the one point the two are known to agree; every commit the forward vendored
# afterwards is unverifiable against anything. Both series advancing is what
# turns this from a claim into a reading.
#
# **Read-only.** It writes no ref, makes no commit, and touches no worktree.
#
# What counts as explicable, and why each one:
#
#   * `DESCRIPTION` -- but only its `Version:` line. The replay renumbers the
#     fifth component as a counter of its own chain, so the versions differ by
#     construction. Anything else in that file is a real difference, and the
#     file is diffed line-wise to tell the two apart. Both versions are named
#     where the difference is explained: "renumbered" accounts for a counter
#     that restarted, and for nothing that happened to the four components
#     above it.
#   * `NEWS.md` -- the release paperwork a version bump carries, and stage 4
#     never ports one: `main`'s R-side counter is not a series'
#     (scripts/series-port.sh, .claude/skills/series-loop/references/4-port.md).
#     So the two branches hold whatever their seeds' release lines held, and
#     the file is fledge-maintained, never edited by hand.
#   * The **vendored strand** -- `series_strand` in scripts/series-config.sh:
#     `src/vendor/cigraph/`, the version and threading headers beside it,
#     `src/vendor/io/`, `patch/` and the `src/sources-*.mk` lists -- and what
#     vendoring regenerates (`series_regenerated`, `series_regenerated_dirs`:
#     the R/C interface Stimulus writes, `R/aaa-*.R` among it, and the cpp11
#     registration), but **only while the two branches vendor different
#     upstream commits**, where it is the gap itself rather than a finding.
#     Everything in it is a function of the upstream tree:
#     `src/vendor/igraph_version.h` carries the engine's own version
#     (`git describe --tags` in the upstream clone), the source lists and the
#     interface are generated from that tree, and `patch/` retires entries as
#     upstream absorbs them. Once both sit on the same upstream SHA every one of
#     them must agree: the forward regenerates the vendored tree from its own
#     patch stack, and series-forward-build.sh verifies exactly that at replay
#     time.
#   * The **flavored docs** -- `README.Rmd`, `README.md` and `.github/README.md`.
#     These are per-branch by design: scripts/flavor.patch rewrites `README.md`
#     for the flavor, scripts/series-port.sh excludes `.github/README.md` from
#     the tooling sync by name, and the READMEs are in no ported path at all.
#     So each branch carries the wording its seed was made with, and a forward
#     -- whose seed is regenerated on today's `main` -- carries `main`'s current
#     wording while the base carries its own seed's. rigraph has `README.md`
#     alone; the other two are kept from duckdb-r (.series-source), where all
#     three live series showed the same difference on 2026-08-15, and where
#     `README.Rmd`, the source the other two are knitted from, was the sole
#     DIVERGED line of a forward whose every other path agreed.
#   * The **Windows export list**, `src/*-win.def` -- but only when each side
#     carries the list its own package needs and the two then differ by the
#     flavor rename alone. The file name, the `LIBRARY` line and the single
#     symbol it exports are each a function of `Package:`: `src/igraph-win.def`
#     names `igraph.dll` and exports `R_init_igraph`, and the `igraph.dev`
#     flavor's is `src/igraph.dev-win.def` naming `igraph.dev.dll` and
#     exporting `R_init_igraph_dev` (scripts/flavor.patch). The comment prose
#     is compared verbatim and only those two lines may differ, so a real edit
#     to the list is still a finding.
#
#     Each side is checked against its own `Package:` before the two are
#     compared at all. In duckdb-r a base carried `src/duckdb-win.def`
#     exporting `R_init_duckdb` under `Package: duckdb.1.5.dev` -- a port of the
#     `main` commit that added the file, never renamed, so R found no export
#     list and generated one from every object -- and a comparison that only
#     took the symbol out read it as explained for weeks: a side that is simply
#     unrenamed and a side that is correctly renamed are indistinguishable to
#     it.
#
# Note what is *not* here. Stage 5's carry excludes the same generated files
# (scripts/series-advance.sh), but for an unrelated reason -- so the twin's copy
# does not overwrite the one the buffer's own vendor run just produced -- and
# that exclusion is no evidence they may differ. At a matching upstream SHA the
# generated files must be identical, and the logos under `man/figures/` are not
# derived from upstream at all, so a difference there is a finding like any
# other.
#
# Everything else is unexplained and printed as a finding -- glue under `src/`,
# tests, R code, `man/`, and the tooling directories, which stage 4 brings to
# `main`'s state on both branches every firing and which therefore have no
# reason to differ at all.
#
# The list is deliberately short. A class is added here only once something has
# shown the difference to be benign, because a check that explains away what it
# has not accounted for is worse than no check: it reads as a clean bill. When a
# firing proves a new class benign, it adds it with the evidence.
#
# Usage: series-converge.sh <series> [--remote <name>] [--no-fetch]
#   series-converge.sh main            # the base name
#   series-converge.sh main-fwd        # or the forward's; the same comparison
#
# --remote is spelled the same in every scripts/series-*.sh; see the shared
# contract in handbook/operations/vendoring/series-loop/README.md.
#
# Exit status: 0 when nothing is unexplained, 1 when something is, 2 on a usage
# or lookup error -- so a caller can gate on it. `--no-fetch` is for a caller
# that has just fetched (scripts/series-cutover.sh).

set -euo pipefail
# shellcheck source=series-lib.sh
. "$(dirname "$0")/series-lib.sh"

usage='usage: series-converge.sh <series> [--remote <name>] [--no-fetch]'
argerr() { echo "$usage" >&2; exit 2; }
remote=${SERIES_REMOTE:-origin}
fetch=1
args=()
while [ $# -gt 0 ]; do
  case "$1" in
    --remote) [ $# -ge 2 ] || argerr; remote=$2; shift 2 ;;
    --no-fetch) fetch=; shift ;;
    -h | --help) echo "$usage"; exit 0 ;;
    -*) argerr ;;
    *) args+=("$1"); shift ;;
  esac
done
[ ${#args[@]} -eq 1 ] || argerr
S=${args[0]}

# Either name asks the same question, so neither is wrong to type.
S=${S%-fwd}
dev="$remote/$S-dev"
fwd="$remote/$S-fwd-dev"

[ -z "$fetch" ] || git fetch -q "$remote"

for r in "$dev" "$fwd"; do
  git rev-parse -q --verify "$r" >/dev/null || {
    echo "Error: ${r#"$remote"/} does not exist on $remote" >&2
    echo "  There is no forwarding to check unless both branches are there." >&2
    exit 2
  }
done

# The name, library and symbol a branch's Windows export list must carry,
# printed as "<path> <library> <symbol>". R links against
# `<dll base>-win.def`, and the dll base is the package name, so all three are
# a function of that branch's `Package:` alone -- which is what makes this
# answerable per branch rather than by comparison.
def_expected() {
  local pkg
  pkg=$(git show "$1:DESCRIPTION" | sed -n 's/^Package: *//p' | head -n 1)
  echo "src/$pkg-win.def $pkg.dll R_init_${pkg//./_}"
}

# The lines of an export list that name the package: `LIBRARY <pkg>.dll` and
# the indented `R_init_<pkg>` below `EXPORTS`.
def_named_re='^(LIBRARY |[[:space:]]*R_init_)'

# What one side's export list names, as "<path> <library> <symbol>".
def_actual() { # <ref> <path>
  local lib sym
  lib=$(git show "$1:$2" | sed -En 's/^LIBRARY[[:space:]]+([^[:space:]]+).*$/\1/p' | head -n 1)
  sym=$(git show "$1:$2" | sed -En 's/^[[:space:]]*(R_init_[^[:space:]]+).*$/\1/p' | head -n 1)
  echo "$2 $lib $sym"
}

# The version a branch declares, for naming the two the explanation covers.
desc_version() {
  git show "$1:DESCRIPTION" 2>/dev/null | sed -n 's/^Version: *//p' | head -n 1 || true
}

# True when each branch's Windows export list is the one its own package needs,
# and the two differ by the flavor rename and nothing else.
#
# Comparing the two files to each other is not enough, and used to be all this
# did in duckdb-r. Both sides can be self-consistent and differ by the rename;
# so can a side that simply never got renamed, and the two shapes are identical
# to a comparison that only takes the named lines out. A stage 4 port of a
# `main` commit that adds or renames the file carries the mainline name,
# because scripts/flavor.patch runs at seed time and nothing rewrites a ported
# file afterwards. R then finds no export list at all and falls back to
# generating one from every object, which is what the file exists to prevent.
#
# So each side is checked against its own `Package:` first, and only then are
# the two compared. The rename means the pair cannot be found by path -- it is
# found by suffix, one per branch.
def_renamed_only() {
  local dev_def fwd_def
  dev_def=$(git ls-tree -r --name-only "$dev" src/ | grep -- '-win\.def$' || true)
  fwd_def=$(git ls-tree -r --name-only "$fwd" src/ | grep -- '-win\.def$' || true)
  # One on each side, or there is no pair and the difference is not a rename.
  [ "$(grep -c . <<<"$dev_def")" = 1 ] || return 1
  [ "$(grep -c . <<<"$fwd_def")" = 1 ] || return 1
  # Each side's file named, and naming, what its own package needs.
  [ "$(def_actual "$dev" "$dev_def")" = "$(def_expected "$dev")" ] || return 1
  [ "$(def_actual "$fwd" "$fwd_def")" = "$(def_expected "$fwd")" ] || return 1
  cmp -s <(git show "$dev:$dev_def" | grep -Ev "$def_named_re") \
         <(git show "$fwd:$fwd_def" | grep -Ev "$def_named_re")
}

dev_up=$(series_vendored_sha "$dev")
fwd_up=$(series_vendored_sha "$fwd")
# An `if`, not an `&&` chain: as a bare statement the chain's own failure is
# what `set -e` would have to be trusted to overlook, and a reader should not
# have to know that rule to see that this line is safe.
same=
if [ -n "$dev_up" ] && [ "$dev_up" = "$fwd_up" ]; then
  same=1
fi

printf '=== %s\n' "$S"
printf '  %-26s %s  vendors %s\n' "$S-dev" "$(git rev-parse --short "$dev")" "${dev_up:0:10}"
printf '  %-26s %s  vendors %s\n' "$S-fwd-dev" "$(git rev-parse --short "$fwd")" "${fwd_up:0:10}"
if [ -z "$same" ]; then
  echo "  The two are not on the same upstream commit, so this is an interim read:"
  echo "  the vendored strand (src/vendor/, patch/, and the files generated from"
  echo "  that tree) is the gap between them, counted rather than listed."
  echo "  Everything else still has to agree."
fi
echo

explained=()
unexplained=()
gap=0

while IFS=$'\t' read -r add del f; do
  case "$f" in
    DESCRIPTION)
      # Line-wise, because only one line of this file is allowed to differ.
      # `^[+-][^+-]` takes the changed lines and leaves the `+++`/`---` headers.
      other=$(git diff "$dev" "$fwd" -- DESCRIPTION |
                sed -n '/^[+-][^+-]/p' | grep -vE '^[+-]Version:' || true)
      if [ -n "$other" ]; then
        unexplained+=("$f|$add/$del|differs beyond its Version: line")
      else
        renumbered="version counter, renumbered by the replay:"
        renumbered="$renumbered $(desc_version "$dev") -> $(desc_version "$fwd")"
        explained+=("$f|$add/$del|$renumbered")
      fi
      ;;
    NEWS.md)
      explained+=("$f|$add/$del|release paperwork; stage 4 never ports a version bump")
      ;;
    README.Rmd | README.md | .github/README.md)
      explained+=("$f|$add/$del|flavored doc, never ported; each branch carries its seed's wording")
      ;;
    src/*-win.def)
      # Only the flavor rename is explained, and only between two sides that are
      # each already correct for themselves. The file's own comment says its name
      # and the two names in it carry the package name, so each side is checked
      # against its own `Package:`; everything else is prose that is the same on
      # every flavor, so compare that verbatim and allow only the `LIBRARY` and
      # `R_init_` lines to differ. A path that is present on one side alone diffs
      # against the empty tree, and its prose then differs too -- which is
      # exactly the rename, so pair the two by their suffix before comparing.
      if def_renamed_only; then
        explained+=("$f|$add/$del|Windows export list, flavor-renamed")
      else
        unexplained+=("$f|$add/$del|export list not named for its own package, or edited beyond its LIBRARY and R_init_ lines")
      fi
      ;;
    *)
      # The vendored strand and what vendoring regenerates
      # (scripts/series-config.sh); the logos are a finding like any other.
      if series_in_strand "$f" || series_is_regenerated "$f"; then
        if [ -n "$same" ]; then
          unexplained+=("$f|$add/$del|vendored strand, at one and the same upstream commit")
        else
          gap=$((gap + 1))
        fi
      else
        unexplained+=("$f|$add/$del|")
      fi
      ;;
  esac
# --no-renames, so every path is classified as itself. Rename detection prints
# the pair as one `src/{a => b}` entry, which matches no case below and is not a
# path anything else here could act on.
done < <(git diff --numstat --no-renames "$dev" "$fwd")

show() { # <heading> <entries...>
  local heading=$1 e f n w
  shift
  [ $# -gt 0 ] || return 0
  printf '  %s (%d):\n' "$heading" "$#"
  for e in "$@"; do
    IFS='|' read -r f n w <<<"$e"
    printf '    %-44s %-9s %s\n' "$f" "$n" "$w"
  done
  echo
}

show "explained by the forwarding" ${explained[@]+"${explained[@]}"}
if [ "$gap" -gt 0 ]; then
  printf '  upstream gap: %d path(s) in the vendored strand\n\n' "$gap"
fi
show "UNEXPLAINED" ${unexplained[@]+"${unexplained[@]}"}

if [ ${#unexplained[@]} -eq 0 ]; then
  echo "CONVERGED: the two branches differ only where the forwarding explains it."
  exit 0
fi
echo "DIVERGED: ${#unexplained[@]} path(s) the forwarding does not explain."
echo "  Each is a difference somebody has to account for before the swap:"
echo "  a fix folded on one branch and not the other, a port that reached one"
echo "  of them, or a carry that stage 5 could not make. See"
echo "  .claude/skills/series-forward/SKILL.md."
exit 1

#!/bin/bash
# Check a cutover, offline, against a synthetic fork, canonical repository and
# clone built here: no network, no fixtures on disk, and a `gh` that records
# what it is asked instead of reaching GitHub.
#
# The claim is that scripts/series-cutover.sh keeps every lineage the swap
# replaces as the head of a closed pull request, swaps the four refs atomically,
# moves the canonical copy of green, deletes what the forward leaves behind in
# both repositories, and refuses to move anything when it cannot archive.
# Seven things were checked where this suite was ported from (duckdb/duckdb-r,
# .series-source); the sixth is about scripts/series-prune.sh, which this
# repository has not ported, so rigraph checks its own Windows export list
# there instead, and the original is kept below only as a record.
#
#   1. Without a terminal the cutover refuses before fetching anything, and
#      names --prepare.
#   2. --prepare prints the gates, the convergence read, the package on both
#      sides, the review stat with the engine excluded, the archive plan and the
#      cleanup plan, writes the review diff, and moves nothing.
#  2b. The GitHub repository the archive opens pull requests in is read out of
#      a remote URL in every form git and `gh` write, with BSD sed as with GNU.
#   3.A cutover whose archive fails swaps nothing; one against a remote that
#      is not on GitHub refuses too, unless --no-archive.
#   4. The cutover, confirmed on a terminal: four archive pull requests opened
#      as drafts and closed (-dev, -build and the vendor strand in
#      the fork, green's copy in the canonical repository), the four refs and
#      the vendor strand swapped to the forward's tips, the canonical green
#      forced to the new one, and the forward's refs, its vendor strand, its rc
#      strand, its retry ledger and its canonical copy deleted.
#   5. series-check.sh ignores what a refused deletion leaves as cutover litter.
#   6. series-converge.sh explains a Windows export list that differs by the
#      flavor rename alone, in its file name, its `LIBRARY` line and its
#      `R_init_` symbol, and finds one whose `LIBRARY` line was not renamed.
#      (duckdb-r's sixth, not ported: series-prune.sh lists that litter with
#      the commands that remove it and runs none of them; it offers nothing of
#      a live forward.)
#   7. series-advance.sh mirrors a forward's green into the canonical repository
#      under a lease, so a rebase that reset it does not stop the firing, and
#      a base green plainly, so a divergence there does.
#
# Usage:
#   scripts/series-cutover-test.sh
#
# The cutover is confirmed on a terminal, which python3's `pty` lends it here,
# since `script` takes other arguments on macOS than on Linux.
#
# Environment variables:
#   KEEP - if non-empty, do not delete the scratch directory

set -euo pipefail

HERE=$(cd "$(dirname "$0")" && pwd)
SCRATCH=$(mktemp -d)
[ -n "${KEEP:-}" ] || trap 'rm -rf "$SCRATCH"' EXIT
[ -z "${KEEP:-}" ] || echo "scratch: $SCRATCH"
export TMPDIR=$SCRATCH

pass=0
fail=0
ok() { pass=$((pass + 1)); echo "  ok   $1"; }
no() { fail=$((fail + 1)); echo "  FAIL $1"; }
is() { if [ "$2" = "$3" ]; then ok "$1"; else no "$1"; echo "         actual: $2"; echo "       expected: $3"; fi; }
has() { case "$2" in *"$3"*) ok "$1" ;; *) no "$1"; echo "       missing: $3" ;; esac; }
hasnt() { case "$2" in *"$3"*) no "$1"; echo "     unexpected: $3" ;; *) ok "$1" ;; esac; }

# --- the fixture -----------------------------------------------------------
#
# A series `main` seeded on an older `main`, two vendor commits deep, and its
# forward seeded on the current `main`, three deep: the forward covers the
# series. Both have a green at their tip, a buffer one commit ahead of green on
# the series, an rc strand, a retry ledger and a vendor strand on the forward.
# The canonical repository holds `main` and both greens, as the loop's
# mirroring leaves them.

FORK=$SCRATCH/fork.git
CANON=$SCRATCH/canonical.git
WORK=$SCRATCH/work
BIN=$SCRATCH/bin
for r in "$FORK" "$CANON"; do git init -q --bare -b main "$r"; done

# The `gh` stand-in: every call appended to a log, a pull request number for a
# POST, the number back for a PATCH, an existing pull request for a GET where
# $GH_EXISTING names one as `<head>:<number>`, and a failure on demand.
mkdir -p "$BIN"
cat > "$BIN/gh" <<'EOF'
#!/bin/bash
echo "$*" >> "$GH_LOG"
[ -z "${GH_FAIL:-}" ] || { echo "gh: refused" >&2; exit 1; }
case " $* " in
  *" -X POST "*) n=$(( $(grep -c -- '-X POST' "$GH_LOG") + 100 )); echo "$n" ;;
  *" -X PATCH "*) sed -n 's#.*/pulls/\([0-9]*\) .*#\1#p' <<<"$*" ;;
  *" -X GET "*) case " $* " in *" head=test:${GH_EXISTING%%:*} "*) echo "${GH_EXISTING#*:}" ;; esac ;;
esac
EOF
chmod +x "$BIN/gh"
export GH_LOG=$SCRATCH/gh.log
export SERIES_GH=$BIN/gh
: > "$GH_LOG"

git init -q -b main "$WORK"
cd "$WORK"
git config user.name Test
git config user.email test@example.invalid
git config commit.gpgsign false
git remote add origin "$FORK"
git remote add upstream "$CANON"
git config remote.origin.github test/fork
git config remote.upstream.github test/canonical

mkdir -p scripts R src/vendor/cigraph tests/testthat
for s in series-cutover.sh series-converge.sh series-check.sh series-advance.sh \
  series-tests.sh setup-git.sh merge-version.sh series-config.sh series-lib.sh vendor-lib.sh; do
  cp "$HERE/$s" scripts/
done
chmod +x scripts/*.sh
echo 'DESCRIPTION merge=ours-version' > .gitattributes
scripts/setup-git.sh >/dev/null

desc() { printf 'Package: igraph.dev\nVersion: %s\n' "$1" > DESCRIPTION; }
commit() { git add -A; git commit -qm "$1"; }

desc 1.0.0.9000
echo 'engine 0' > src/vendor/cigraph/engine.c
echo '#define IGRAPH_VERSION "0.0.0"' > src/vendor/igraph_version.h
echo 'foo <- function() 1' > R/foo.R
echo 'glue 0' > src/rinterface_extra.c
echo 'test_that("one", expect_true(TRUE))' > tests/testthat/test-one.R
cat > scripts/series.yaml <<'EOF'
flavors:
  - flavor: igraph.dev
    kind: dev
    upstream: main
    series: main
    releases_from: main
    publishes_from: main-green
    repo: igraph/rigraph
    badges: [r-universe]
EOF
commit 'vendor: Update vendored sources to igraph/igraph@0000000 (#1)'
OLD_MAIN=$(git rev-parse HEAD)
echo 'bar <- function() 2' > R/bar.R
commit 'feat: Add bar()'
MAIN=$(git rev-parse HEAD)
git push -q origin main
git push -q upstream main

shas=(aaaa111 bbbb222 cccc333 dddd444)
series() { # <series> <seed> <vendor commits on -dev> <on -build> <fourth component>
  local s=$1 seed=$2 ndev=$3 nbuild=$4 v=$5 i sha
  git checkout -q --detach "$seed"
  desc "1.0.0.$v.0"
  commit 'chore: Add fifth version component'
  local top; top=$(git rev-parse HEAD)
  for ((i = 0; i < nbuild; i++)); do
    sha=${shas[i]}
    echo "engine $sha" > src/vendor/cigraph/engine.c
    echo "glue $sha" > src/rinterface_extra.c
    desc "1.0.0.$v.$((i + 1))"
    commit "vendor: Update vendored sources to igraph/igraph@$sha"
  done
  git branch -f "$s-build" HEAD
  git checkout -q --detach "$top"
  for ((i = 0; i < ndev; i++)); do
    sha=${shas[i]}
    echo "engine $sha" > src/vendor/cigraph/engine.c
    echo "glue $sha" > src/rinterface_extra.c
    desc "1.0.0.$v.$((i + 1))"
    commit "vendor: Update vendored sources to igraph/igraph@$sha"
  done
  git branch -f "$s-dev" HEAD
  git branch -f "$s-green" HEAD
  git branch -f "$s-build-base" "$s-build~$((nbuild - ndev))"
}
series main "$OLD_MAIN" 2 3 9000
series main-fwd "$MAIN" 3 3 9001
git branch -f main-fwd-rc-dev main-fwd-dev
git branch -f retry-main-fwd-dev main-fwd-dev
git branch -f main-vendor main-build~1
git branch -f main-fwd-vendor main-fwd-build~1

# The store stub, empty: every commit reads `missing`.
git checkout -q --orphan rcc2
git rm -rqf .
echo stub > README
commit 'chore: store stub'

git checkout -q main
git push -q origin rcc2 \
  main-build main-dev main-green main-build-base main-vendor \
  main-fwd-build main-fwd-dev main-fwd-green main-fwd-build-base \
  main-fwd-rc-dev retry-main-fwd-dev main-fwd-vendor
git push -q upstream main-green main-fwd-green
git fetch -q origin
git fetch -q upstream

run() { set +e; "$@" 2>&1; echo "EXIT=$?"; set -e; }
heads() { git ls-remote --heads "$1" | sort; }
# The cutover on a terminal: python3's `pty` lends it one, and the
# confirmation is typed into it.
tty_run() { # <args...> -> output and EXIT=
  set +e
  printf 'main\n' |
    python3 -I -c 'import os, pty, sys; sys.exit(os.waitstatus_to_exitcode(pty.spawn(sys.argv[1:])))' "$@" 2>&1 |
    tr -d '\r'
  echo "EXIT=${PIPESTATUS[1]}"
  set -e
}

OLD_DEV=$(git rev-parse origin/main-dev)
OLD_BUILD=$(git rev-parse origin/main-build)
OLD_GREEN=$(git rev-parse origin/main-green)
NEW_DEV=$(git rev-parse origin/main-fwd-dev)
NEW_BUILD=$(git rev-parse origin/main-fwd-build)
NEW_GREEN=$(git rev-parse origin/main-fwd-green)
NEW_BB=$(git rev-parse origin/main-fwd-build-base)
NEW_VENDOR=$(git rev-parse main-fwd-vendor)

echo "=== 1. without a terminal the cutover refuses, and names --prepare"
before_fork=$(heads origin); before_canon=$(heads upstream)
out=$(run scripts/series-cutover.sh main </dev/null)
has "it refuses" "$out" "EXIT=1"
has "as a manual operation" "$out" "cutover is a manual operation"
has "naming the read-only mode" "$out" "--prepare runs the gates and the review alone"
is "and moved nothing" "$(heads origin)" "$before_fork"

echo
echo "=== 2. --prepare prints the gates, the review and the plan, and moves nothing"
OUT=$SCRATCH/prepare
out=$(run scripts/series-cutover.sh main --prepare --out "$OUT")
[ -z "${KEEP:-}" ] || echo "$out"
has "the run finishes" "$out" "EXIT=0"
has "old green named" "$out" "old green vendors: bbbb222"
has "new green named" "$out" "new green vendors: cccc333"
has "coverage not verified without a clone" "$out" "no upstream clone given, coverage gate not verified"
has "the convergence read is printed" "$out" "=== main"
has "the package on both sides" "$out" "package: igraph.dev"
has "the four refs with their versions" "$out" "main-green                 ${OLD_GREEN:0:7} 1.0.0.9000.2     ->  ${NEW_GREEN:0:7} 1.0.0.9001.3"
has "the review names the glue" "$out" "src/rinterface_extra.c"
hasnt "and not the engine" "$out" "src/vendor/cigraph/engine.c"
has "the archive plan names -dev in the fork" "$out" "main-dev -> main-fwd-dev in test/fork"
has "and -build" "$out" "main-build -> main-fwd-build in test/fork"
hasnt "but not green, which is on -dev" "$out" "main-green -> main-fwd-green in test/fork"
hasnt "nor build-base, which is on -build" "$out" "main-build-base ->"
has "and the vendor strand against the forward's" "$out" "main-vendor -> main-fwd-vendor in test/fork"
has "and green's copy in the canonical repository" "$out" "main-green -> main-fwd-green in test/canonical"
has "the cleanup names the forward's refs and strands" "$out" \
  "deleted after the swap: main-fwd-build main-fwd-dev main-fwd-green main-fwd-build-base main-fwd-vendor main-fwd-rc-dev retry-main-fwd-dev on origin"
has "and the canonical copy" "$out" "main-fwd-green on upstream"
has "and says nothing happened" "$out" "Prepared; nothing was opened, pushed or deleted."
is "the review diff is written" "$([ -s "$OUT/review.diff" ] && echo yes)" yes
hasnt "without the version bookkeeping" "$(cat "$OUT/review.stat")" "DESCRIPTION"
has "with the forward's R side" "$(cat "$OUT/review.diff")" "+glue cccc333"
is "the fork's refs are untouched" "$(heads origin)" "$before_fork"
is "and the canonical repository's" "$(heads upstream)" "$before_canon"
is "and gh was not called" "$(wc -l < "$GH_LOG")" 0

echo
echo "=== 2b. the repository a remote's URL names"
# The fixture's remotes are paths, so github_slug() is read out of the script
# and run against a scratch remote, in every URL form `gh` and git write.
eval "$(sed -n '/^github_slug() {/,/^}/p' scripts/series-cutover.sh)"
for url in git@github.com:test/re.po.git https://github.com/test/re.po \
  https://github.com/test/re.po.git https://github.com/test/re.po/ \
  ssh://git@github.com/test/re.po.git; do
  git remote add slugtest "$url"
  is "$url names test/re.po" "$(github_slug slugtest)" "test/re.po"
  git remote remove slugtest
done
git remote add slugtest https://gitlab.com/test/re.po.git
is "a URL off GitHub names nothing" "$(github_slug slugtest)" ""
git remote remove slugtest

echo
echo "=== 3. a cutover that cannot archive swaps nothing"
out=$(GH_FAIL=1 tty_run scripts/series-cutover.sh main --out "$OUT")
[ -z "${KEEP:-}" ] || echo "$out"
has "the archive fails" "$out" "could not open the archive pull request for main-dev in test/fork"
has "and the run stops" "$out" "EXIT=1"
is "with the fork's refs untouched" "$(heads origin)" "$before_fork"
is "and the canonical repository's" "$(heads upstream)" "$before_canon"
: > "$GH_LOG"
git config --unset remote.origin.github
out=$(tty_run scripts/series-cutover.sh main --out "$OUT")
has "a remote that is not on GitHub is refused" "$out" "origin is not a GitHub remote, so main-dev cannot be archived there"
has "naming the override" "$out" "pass --no-archive"
has "and the run stops" "$out" "EXIT=1"
is "with the fork's refs untouched" "$(heads origin)" "$before_fork"
out=$(run scripts/series-cutover.sh main --prepare --out "$OUT" --no-archive)
has "--no-archive says what it costs" "$out" "archive pull requests: skipped (--no-archive); the replaced history is reachable from nothing"
git config remote.origin.github test/fork
: > "$GH_LOG"

echo
echo "=== 4. the cutover: archive, swap, mirror, delete"
# A rerun after a swap that failed: -build was archived the first time, as #99.
out=$(GH_EXISTING=main-build:99 tty_run scripts/series-cutover.sh main --out "$OUT")
[ -z "${KEEP:-}" ] || echo "$out"
has "the run finishes" "$out" "EXIT=0"
has "the series is replaced" "$out" "Series main replaced by its forward counterpart."
has "-dev archived in the fork" "$out" "archived main-dev as test/fork#101 (closed; its head is refs/pull/101/head there)"
has "-build was archived already, and is not archived twice" "$out" "already archived main-build as test/fork#99 (its head is refs/pull/99/head there)"
has "the vendor strand archived in the fork" "$out" "archived main-vendor as test/fork#102"
has "green's copy archived in the canonical repository" "$out" "archived main-green as test/canonical#103"
has "the canonical green moved" "$out" "canonical main-green -> ${NEW_GREEN:0:7}"
has "the strands are to be re-cut" "$out" "scripts/series-rc.sh main --push"
log=$(cat "$GH_LOG")
has "each archive is looked up first, closed, by head" "$log" "api -X GET repos/test/fork/pulls -f state=closed -f head=test:main-dev -f per_page=20"
has "the -dev pull request is a draft from -dev against -fwd-dev" "$log" \
  "api -X POST repos/test/fork/pulls -f title=chore(series): Archive main-dev before its cutover -f head=main-dev -f base=main-fwd-dev -F draft=true -f body=Archive of \`main-dev\` as it stood before the cutover of \`main\` on"
has "naming the tip it keeps" "$log" "$OLD_DEV"
has "and is closed" "$log" "api -X PATCH repos/test/fork/pulls/101 -f state=closed"
hasnt "the -build pull request is not opened again" "$log" "-f head=main-build -f base=main-fwd-build -F draft=true"
has "the vendor strand's pull request" "$log" "-f head=main-vendor -f base=main-fwd-vendor -F draft=true"
has "the canonical green's pull request" "$log" "api -X POST repos/test/canonical/pulls -f title=chore(series): Archive main-green before its cutover -f head=main-green -f base=main-fwd-green"
is "four lookups, three pull requests opened and closed, nothing else" "$(grep -c -- "-X " "$GH_LOG")" 10
is "-dev is the forward's" "$(git ls-remote origin refs/heads/main-dev | cut -f1)" "$NEW_DEV"
is "-build is the forward's" "$(git ls-remote origin refs/heads/main-build | cut -f1)" "$NEW_BUILD"
is "-green is the forward's" "$(git ls-remote origin refs/heads/main-green | cut -f1)" "$NEW_GREEN"
is "-build-base is the forward's" "$(git ls-remote origin refs/heads/main-build-base | cut -f1)" "$NEW_BB"
is "-vendor is the forward's" "$(git ls-remote origin refs/heads/main-vendor | cut -f1)" "$NEW_VENDOR"
is "the forward's refs, its vendor strand, its rc strand and its ledger are gone" "$(git ls-remote origin 'refs/heads/*fwd*' | wc -l)" 0
is "the canonical green is the forward's" "$(git ls-remote upstream refs/heads/main-green | cut -f1)" "$NEW_GREEN"
is "and the canonical copy of the forward's green is gone" "$(git ls-remote upstream refs/heads/main-fwd-green | wc -l)" 0
is "the old -dev is still an object in the fork" "$(git -C "$FORK" cat-file -t "$OLD_DEV")" commit
is "and so is the old -build" "$(git -C "$FORK" cat-file -t "$OLD_BUILD")" commit

echo
echo "=== 5. series-check.sh ignores cutover litter"
# A refused deletion leaves the forward's refs at the series' tips; and an
# older cutover left its rc strand behind.
git push -q origin "$NEW_GREEN:refs/heads/main-fwd-green" "$NEW_DEV:refs/heads/main-fwd-dev" \
  "$NEW_BUILD:refs/heads/main-fwd-build" "$NEW_DEV:refs/heads/main-fwd-rc-dev" "$NEW_BUILD~1:refs/heads/main-fwd-vendor"
git push -q upstream "$NEW_GREEN:refs/heads/main-fwd-green"
git fetch -q origin
out=$(run scripts/series-check.sh --canonical '')
[ -z "${KEEP:-}" ] || echo "$out"
has "the forward is litter" "$out" "main-fwd: green is an ancestor of main's — cutover litter, ignoring"
has "and the series gets a verdict" "$out" "=== main:"

echo
echo "=== 6. series-converge.sh explains a Windows export list renamed for its flavor"
# rigraph's own check, in place of duckdb-r's series-prune.sh. Two branches of a
# series `x` whose packages differ, as a base and a forward seeded with
# different flavors would: each export list is named for its own package in its
# file name, its `LIBRARY` line and its `R_init_` symbol.
def_file() { # <package> <library base>
  printf '; The export list of the Windows DLL.\nLIBRARY %s.dll\nEXPORTS\n  R_init_%s\n' "$2" "${1//./_}" > "src/$1-win.def"
}
flavored() { # <ref> <package> <library base>
  git checkout -q --detach "$MAIN"
  git rm -q --ignore-unmatch 'src/*-win.def'
  printf 'Package: %s\nVersion: 1.0.0.9000.1\n' "$2" > DESCRIPTION
  def_file "$2" "$3"
  echo 'engine aaaa111' > src/vendor/cigraph/engine.c
  commit 'vendor: Update vendored sources to igraph/igraph@aaaa111'
  git push -q -f origin "HEAD:refs/heads/$1"
}
flavored x-dev igraph.1.3 igraph.1.3
flavored x-fwd-dev igraph.1.4 igraph.1.4
git checkout -q main
out=$(run scripts/series-converge.sh x)
[ -z "${KEEP:-}" ] || echo "$out"
has "the renamed list is explained" "$out" "Windows export list, flavor-renamed"
hasnt "and not a finding" "$out" "export list not named for its own package"
flavored x-fwd-dev igraph.1.4 igraph
git checkout -q main
out=$(run scripts/series-converge.sh x)
[ -z "${KEEP:-}" ] || echo "$out"
has "a LIBRARY line left unrenamed is a finding" "$out" "export list not named for its own package, or edited beyond its LIBRARY and R_init_ lines"
has "and the read diverges" "$out" "EXIT=1"
git push -q origin :refs/heads/x-dev :refs/heads/x-fwd-dev
git fetch -q --prune origin
# A live forward, for 7: its green is no ancestor of the series'.
git checkout -q --detach "$MAIN"
echo 'engine dddd444' > src/vendor/cigraph/engine.c
desc 1.0.0.9002.1
commit 'vendor: Update vendored sources to igraph/igraph@dddd444'
git push -q -f origin HEAD:refs/heads/main-fwd-green HEAD:refs/heads/main-fwd-dev
git checkout -q main

echo
echo "=== 7. series-advance.sh mirrors a forward's green under a lease, a base green plainly"
# The live forward's green was reset at the end of 6, as a rebase resets one, and the
# canonical copy still holds the pre-reset green.
RESET=$(git rev-parse origin/main-fwd-green)
git push -q origin "$NEW_BUILD:refs/heads/main-fwd-build-base"
out=$(run scripts/series-advance.sh main-fwd --chunk 0)
[ -z "${KEEP:-}" ] || echo "$out"
has "the reset green is mirrored" "$out" "green mirrored to upstream"
is "and the canonical copy is the reset one" "$(git ls-remote upstream refs/heads/main-fwd-green | cut -f1)" "$RESET"
git push -q -f upstream "$OLD_GREEN:refs/heads/main-green"
out=$(run scripts/series-advance.sh main --chunk 0)
[ -z "${KEEP:-}" ] || echo "$out"
has "a base green that would not fast-forward stops the firing" "$out" "main-green would not fast-forward in upstream"
has "with an error" "$out" "EXIT=1"
is "and the canonical copy is untouched" "$(git ls-remote upstream refs/heads/main-green | cut -f1)" "$OLD_GREEN"

echo
echo "$pass passed, $fail failed"
[ "$fail" -eq 0 ]

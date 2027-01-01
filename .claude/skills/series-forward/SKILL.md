---
name: series-forward
description: Forward rigraph's `main` series onto a newer igraph/rigraph `main` by building a `main-fwd` sibling beside it from the series' own `main-dev`, so its commits keep what the series proved, and swapping it in by hand once it has caught up, so `main-green`, which r-universe builds `igraph.dev` from, is never rewritten in place. Use when `main` has moved under the series and its branches need the newer base (after a landing, above all), when stage 4's ports stop applying, or when asked to forward the series or cut a forward over.
---

# Forwarding a series to a newer base

*Handbook: [`operations/vendoring/series-loop/`](/handbook/operations/vendoring/series-loop/README.md) —
what this routine is, and when it runs.*

Ported from duckdb-r ([`.series-source`](/.series-source) records from where).
rigraph has one series, `main`, published as `igraph.dev`,
so `<S>` below is `main` and the forward is `main-fwd`:
the refs `main-fwd-vendor`, `main-fwd-build`, `main-fwd-dev`, `main-fwd-green` and `main-fwd-build-base`.

`main` moves under a series:
R-side fixes, workflow changes, version bumps, and a landing above all,
after which `main` carries the series' vendor commits under other SHAs.
The series' branches are built on yesterday's `main`,
and rebasing them in place would rewrite `main-green` —
the one ref consumers depend on.
So the rebase happens **beside** the series, not in it:
a forward counterpart is built as a sibling series,
out of the commits the series has already had judged,
verified again by the ordinary loop on the new base,
and swapped in atomically once it has caught up.

**A landing or a release is the largest instance of `main` moving, and not a rule of its own.**
Nothing schedules a forward; what makes one due is drift worth resolving:
the first landing ([`series-land`](/.claude/skills/series-land/SKILL.md)),
or `main` moving so far under the seed that stage 4's ports stop applying.
For a series whose seed sits below a release `main` has made since,
the version is one reading of that drift, and re-seeding is what restores the correspondence.

## What is not ported

The forward runs on the scripts it needs, and three of duckdb-r's companions to it are not here:

* `scripts/series-glue.sh`, the glue forecast before the replay, and `scripts/series-learned.sh`,
  what `-dev` carries beyond its `-build` twin.
  Both only read, and [`references/create.md`](references/create.md) gives the `git log` that stands in for each.
* duckdb-r's `series-rebase` skill, which moves a WIP forward onto a newer `main` in place.
  Until it is ported, a forward that needs a newer `main` before its cutover is rebuilt from the start (below).
* `scripts/series-prune.sh`, which lists cutover litter later;
  [`scripts/series-cutover.sh`](/scripts/series-cutover.sh) prints the deletion for whatever it could not delete.

Preview lines, grafts and the alpha strand are duckdb-r's and have no counterpart here:
the one series takes `main`'s version prefix, has never been re-rooted, and cuts no alpha strand.

## Create the forward series

Build locally, push once.
The seed and the replay happen on local branches,
and the four `-fwd` refs go up in one `git push --atomic`:
`main-fwd-build` at the replay's tip, `main-fwd-dev` and `main-fwd-build-base` at the seed tip,
and `main-fwd-green` at the commit the seed sits on, below the flavor commits,
as [`series-open`](/.claude/skills/series-open/SKILL.md) pushes the series' own.
A `-fwd-build` pushed at the seed before the replay is a series the loop can find,
and it would start vendoring onto that ref while the replay is still writing it.

1. **`main-fwd-build`**: rebuild `main-dev`, and the buffer above it, on current `main`.
   The whole of step 1, with the reasoning behind each rule and every stop the replay makes,
   is [`references/create.md`](references/create.md); read it before the first replay and at every stop.
   The procedure:

   * **Regenerate the seed** on current `main`: `scripts/flavor.sh dev` (needs `krlmlr/cpp11`),
     then a separate `chore: Add fifth version component` commit appending the counter's `.0`,
     exactly as [`series-open`](/.claude/skills/series-open/SKILL.md) steps 2 and 3 do;
     a seed on a just-released `main` takes fledge's first dev version first.
   * **Read the whole glue set and what the base learned, and judge it**, before the first pick
     (the commands are in [`references/create.md`](references/create.md)).
   * **Replay `-dev`, then the buffer above it**, on the fresh seed; `scripts/setup-git.sh` first:

     ```sh
     scripts/series-forward-build.sh main-dev <old-base> --buffer main-build
     ```

     Only `vendor:` subjects are replayed, the counter is renumbered, every message is kept,
     and a pick never stops a test the seed runs.
     The range's foot is read from the trees; a buffer that opens on a rewind is rebuilt by the script.
   * **It refuses to start while the buffer carries a change the new base does not have**, naming each:
     read it, find the commit it belongs to, rerun with `--placed <sha>`, fold each change into its commit and replay the tail,
     and verify by tree: `git diff --name-only main-build main-fwd-build -- src/vendor patch/` must be empty.
   * **Where the glue gate stops, adapt minimally** and fold the fix into the commit it stopped on;
     `main`'s glue meeting an older engine at a rewind is stepped back and restored in the commit that brings the API back,
     and a test asking for behaviour the engine lacks is answered as stage 2 answers it, never rewound.
     Everything else the forward learns, it learns from CI once `-fwd-dev` is extended, folded with
     [`scripts/series-fold.sh`](/scripts/series-fold.sh) and mirrored onto `-fwd-build` where it is glue.
   * **Carry the vendor strand:**

     ```sh
     scripts/series-vendor.sh main --forward <seed> --push   # main-fwd-vendor: the strand onto the commit -fwd-build stands on
     ```

     The strand is vendored once and carried by a rebase, a rewind's foot written on the seed whole; nothing is replayed.
     A fix found wanting on the new base is answered with a correction on the forward commit that carries it,
     folded with `series-fold.sh`, so that `-fwd-build` is the better buffer before the loop starts verifying it.

2. **`main-fwd-dev` = `main-fwd-build-base`** = the seed tip,
   and **`main-fwd-green`** = the commit the seed sits on.
   Green never takes the flavor commits at birth
   ([`branches/model/`](/handbook/branches/model/README.md)):
   they have no runs yet, so CI judges them first,
   and the loop's stage 3 carries green over them once they pass.
   The loop's stage 5 extends `-fwd-dev` from the populated buffer.
   Up to the commit the base `-dev` had reached when the forward was built, there is nothing left to carry,
   and the stage recognises a fix the buffer commit already holds;
   above it, where the buffer came from `-build`, it folds the base's fixes in as it always has.

3. Nothing else is special:
   a forward series is a series,
   and the loop discovers and drives it like any other.
   **The base series keeps consuming too**, at full speed,
   vendoring, repairing, porting and extending as if no forward existed;
   `main-green` still serves consumers, unchanged, on the old lineage.
   The two run level until a human swaps them,
   which is what the invariant below needs.

## A WIP forward series is not pinned to its base

Until cutover, a forward series is work in progress:
nothing consumes its refs —
the base `main-green` is still the serving ref —
so the fast-forward-only discipline that protects a serving green
does not yet bind the `-fwd` refs.
A WIP forward series can therefore **always be moved
onto the current mainline**,
and that is how it picks up `main`-side fine-tuning —
CI changes, script fixes, R-side work —
that landed while it was being built or verified.

In duckdb-r that move is a rebase of the series onto itself, its `series-rebase` skill,
which replays all four refs as they stand and rederives nothing.
It is not ported, so here the move is the forward again:
delete the `main-fwd-*` refs and build the forward afresh on today's `main`.
Stage 4 brings `main`'s tooling and ports onto `-fwd-dev` like onto any series meanwhile,
so a rebuild is due only when that is not enough.

A series that has cut over is no longer WIP:
its green serves consumers,
and moving it means a new forward series, not a rebuild.

## What the forward guarantees

> Every commit of `main-fwd-build` replayed from `main-dev` has the tree of its `-dev` twin plus `main`'s delta since the old seed,
> except where the glue gate or the test guard adapted it, and each adaptation is named in the commit.

Work the base series did survives by construction, and the only new work is where `main`'s delta meets the series.
Three limits bound that claim, and each is somebody's work rather than a gap in the claim:

* **The glue gate is a compile check.**
  It does not see behaviour `main`'s delta changes, so per-commit CI still judges every commit of `-fwd-dev`,
  and a red there gets a minimal fix folded into the commit that introduced it (above).
  "Adapt minimally" covers a test failure as much as a build failure.
* **Keeping `-dev` keeps its defects along with its fixes.**
  The forward is no better than its base where `main` did not move;
  improvement over the incumbent comes from `main`'s side alone, and a defect the base carries is fixed on the base, where stage 2 fixes one.
* **`-dev` covers only what the base has consumed.**
  The buffer beyond its tip is replayed from `-build`, compile side only, and the loop's carry serves it as before.

## What a forwarding has to end up with

A forward is the same series rebuilt on a newer `main`,
so its history differs by construction
and its content must not.
That is the invariant:

> At the end of a forwarding,
> `main-dev` and `main-fwd-dev` are **identical**,
> or every difference between them is **explicable**.

Read it as a claim about trees, never about ancestry —
the two share a seed generation and nothing below it,
the version counters are renumbered,
and the ported commits the replay leaves behind
are content the new seed already carries.
Ancestry says nothing here; the working trees say everything.

```sh
scripts/series-converge.sh main
```

prints the difference and sorts it into the two.
What is explicable is a short, evidenced list —
`DESCRIPTION`'s `Version:` line, which the replay renumbers;
`NEWS.md`, the release paperwork stage 4 never ports;
the flavored `README.md`, which [`scripts/flavor.patch`](/scripts/flavor.patch) rewrites per branch;
the Windows export list, `src/*-win.def`, where each side is named for its own package and the two differ by that rename alone;
and the **vendored strand** —
`series_strand` in [`scripts/series-config.sh`](/scripts/series-config.sh):
`src/vendor/cigraph/`, `src/vendor/igraph_version.h`, `patch/`, the `src/sources-*.mk` lists,
and the files vendoring regenerates, the R/C interface Stimulus writes among them —
*only while the two vendor different upstream commits*,
where it is the gap and not a finding.
Every file in that strand is a function of the upstream tree:
`igraph_version.h` carries the engine's own version,
the source lists and the interface are generated from it,
and `patch/` retires entries as upstream absorbs them.
Once both sit on the same upstream SHA the whole strand must agree:
a forward regenerates the vendored tree from its own patch stack,
which is what step 1's tree check verifies at replay time.

Everything else is a finding —
glue, tests, R code, `man/`, the tooling directories —
and it belongs to whichever stage should have moved it:
a carry stage 5 could not make,
a port that reached one branch and not the other,
a fix folded on one and not the other.
A forward replayed from `-dev` starts with none of these up to the commit the base had reached,
so what the read shows afterwards is what the two lineages did since, and a test the replay kept.
The swap does not resolve a finding; it inherits it,
onto the lineage r-universe builds from.

**An explanation can go stale, and then it reads like a clean result.**
So the class list stays short,
and an explained difference is still printed with its line counts
rather than filed away.
A class is earned by evidence that the difference is benign —
not by another script excluding the same path,
which it may do for a reason that has nothing to do with this one.
Stage 5's carry excludes the generated files
so the twin's copy cannot overwrite what the buffer just regenerated;
that says nothing about whether the two branches may differ there.

## Cut over — by hand, always

A line has **one forward at a time**:
the loop serves the series r-universe publishes and the forward being built beside it, and nothing else.
A second forward is not opened while one is in flight;
it is cut over or abandoned first.

When `main-fwd-green` vendors at least the upstream commit
`main-green` vendors —
coverage may never regress —
`scripts/series-check.sh` prints a `CUTOVER` line beside the series' verdict, and a person runs,
with `$U` the igraph/igraph clone ([`series-loop`](/.claude/skills/series-loop/SKILL.md), stage 0):

```sh
scripts/series-cutover.sh main --remote origin --upstream "$U" --prepare --out <dir>
scripts/series-cutover.sh main --remote origin --upstream "$U"
```

`--remote` is the fork, `schochastics/rigraph`, which holds the series refs;
`--canonical` defaults to `upstream`, igraph/rigraph, which holds the copy of `main-green` r-universe builds from.

**A human runs this, never the loop.**
The series loop reports a ready cutover and stops there
([`series-loop/SKILL.md`](/.claude/skills/series-loop/SKILL.md), stage 6),
and the script refuses to swap without a terminal
and a typed confirmation, the series name.
`--prepare` is the half that needs neither:
it prints the gates and the reads below, writes the review, and moves nothing,
so the decision is made on a page that can be read twice.
Pass the upstream clone:
without it the coverage gate degrades to a warning,
and a warning is not what should authorize
retiring the lineage consumers are reading.

**The review comes before the swap.**
The script prints, as a stat, everything `main-fwd-green` changes against current `main` outside the engine,
and writes the full diff to `--out`:
the glue, the R code, the tests and the patch stack.
The forward's seed is a recent `main`, so that diff is the series' own work,
and it is read before consumers are pointed at it,
each part held to the leaf that owns it:
glue to [`architecture/glue/`](/handbook/architecture/glue/README.md),
tests to [`testing/`](/handbook/testing/README.md),
patches to [`operations/vendoring/pipeline/`](/handbook/operations/vendoring/pipeline/README.md).
The convergence read beside it is the other half, what the forward carries against what it replaces;
a finding there is inherited by the swap, never resolved by it.

The report names the package on both sides —
`Package:` once, and `Version:` for each of the swapped refs,
before and after —
so the confirmation is given with the version
consumers will be offered on screen.
A version that would go **backwards**, or stay, is warned about, not refused:
the replay renumbers the fifth component
as a counter of its own chain,
which starts well below the one the base series accumulated,
and the fourth component usually covers it
because the forward is seeded on a newer `main`.
Where it does not, r-universe, which publishes from `main-green`, has no upgrade to offer
until the new chain climbs past the old one's counter —
a cost rather than a corruption,
and whether it is worth paying is the judgement
the typed confirmation already asks for.
The comparison needs GNU `sort -V` (`gsort` on macOS); without it the versions are printed and not compared.

**The replaced history is kept before anything moves.**
The swap takes `main-dev`, `main-build` and `main-vendor` off their lineages in the fork,
and igraph/rigraph's copy of `main-green` off its own,
and a ref nothing points at is history nothing can read.
So, after the confirmation and before the push,
each of those lineages becomes the head of a **draft pull request opened and closed on the spot**,
against the forward ref that takes its place:
`main-dev` against `main-fwd-dev`, `main-build` against `main-fwd-build` and `main-vendor` against `main-fwd-vendor` in the fork,
`main-green` against `main-fwd-green` in igraph/rigraph,
or against `main` there where the loop has not mirrored the forward's green
([`branches/mirrors/`](/handbook/branches/mirrors/README.md)).
GitHub keeps a pull request's head as `refs/pull/<n>/head` for as long as the pull request exists, closed or not,
so the commits stay reachable, and the pull request is where to find them.
Green and `-build-base` are on those lineages already and need none of their own.
Nothing is merged, and the names stay what they were:
r-universe keeps building `main-green`, and no entry anywhere changes.
The pull requests are opened with `gh api`, so the person running the cutover needs `gh` signed in with write access to both repositories.
A remote that is not on GitHub cannot be archived that way;
the script refuses rather than swapping anyway, and `--no-archive` is the explicit override.

It then swaps the four refs and the vendor strand in a single `git push --atomic`
with a per-ref lease,
so consumers never observe a half-replaced series.
A base ref that does not exist yet is **created** rather than swapped,
leased as "must not exist".
The swap is the **one sanctioned non-fast-forward move
of a serving green ref**;
a WIP `-fwd-green` may be reset by a rebuild (above),
but a green that consumers read
moves fast-forward only, before and after the swap.
The canonical copy of `main-green` is forced to the new green afterwards, under a lease,
the one place that copy is ever forced.

**Then it cleans up, and prints what it could not.**
The `-fwd` refs are deleted in the fork,
with the forward's vendor and rc strands and its retry ledger,
and `main-fwd-green`'s copy is deleted in igraph/rigraph:
their tips are the series' refs now, and the rc strand is re-cut from the swapped-in series
([`series-rc`](/.claude/skills/series-rc/SKILL.md)).
If the remote refuses ref deletion (some git proxies do),
what stays is cutover litter:
the loop ignores a forward series
whose green is an ancestor of its base series' green,
and the script prints the `git push --delete` that removes it.
Nothing it leaves is lost by deletion:
the replaced lineages are the archive pull requests' heads, and the rest is recomputed from `main-dev`.

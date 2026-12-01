# Stage 2: repair the oldest `main-dev` failure

*Reference for stage 2 of [`series-loop`](../SKILL.md), read when the stage has work;
the handbook leaf is [`operations/vendoring/series-loop/`](/handbook/operations/vendoring/series-loop/README.md).*

Every commit in `main-green..main-dev` is decided by an `each-rcc` leg,
and **the leg's own run is where its result is read**.
That range is the loop's whole world: nothing at or before `main-green` is ever re-examined.

## Read the results from the runs that produced them

List the `each-rcc` runs on `main-dev` and on `retry-main-dev`, newest first, back to when `main-green` last moved,
and take each run's `each-logs-<shard>-<attempt>` artifacts, one per leg, holding for the commits that leg decided
exactly what the `rcc2` store holds for them, in the same bytes.
Unzipped, an artifact holds:

```
index.ndjson         one line per commit that leg decided
parts/<sha>.ndjson   the record, published as runs2.d/<xx>/<sha>.ndjson
<sha>.log            the log, published as logs2.d/<xx>/<sha>.log
```

[`each-shard.sh`](https://github.com/cynkra/cynkratemplate/blob/main/.github/actions/each-shard/each-shard.sh) writes those files and then copies the last two onto the branch,
so the two sources cannot disagree about a verdict; they differ in reach and in latency, never in content.
Where a commit appears in more than one run, a retry or a re-run of a leg that died,
the **higher run id wins**, the same rule the store applies to its copy.

Fetch through whatever Actions access the firing has:
the GitHub tools (list the workflow's runs, list a run's artifacts, ask for an artifact's download URL, then `curl` and `unzip` it),
or `gh run download` where it works.
Unzip to disk and grep there.
A leg's artifact is mostly build output, and nothing below needs it in context:
what a firing reads is one state per commit, and the tail of the one log it is about to classify.

Artifacts keep for **14 days**, far longer than a commit normally waits between being pushed and being repaired.
Past that the leg's **job log** carries the same content inline:
`::group::<sha>` opens the commit's section, its log is printed inside, and `<sha>: <state> (<n>s, exit <rc>)` closes it.
GitHub keeps job logs far longer than artifacts.
Which shard holds which commit is the run's `each-plan` artifact (7 days), or the group markers themselves.

Two deliberate behaviours mislead a reader who skips them.
A leg **exits 0 even when commits failed**, because a red commit is a result, not a broken leg,
so a run's conclusion says nothing about any commit in it,
and asking a run for its *failed* jobs answers with the jobs that broke, which are the ones a red commit is not in.
Take the shard jobs, all of them.
And a leg that resumed skips what an earlier attempt decided (`already decided, skipping`),
so its artifact covers only what it rebuilt; the older attempt's artifact is still there, named per attempt, and still counts.

## When a run cannot be read, consult the store

That is what it is for: [`scripts/series-check.sh`](/scripts/series-check.sh),
or `git show origin/rcc2:runs2.d/<xx>/<sha>.ndjson` with `logs2.d/<xx>/<sha>.log` beside it.
Three cases reach for it:
the firing has no Actions access to `schochastics/rigraph`,
the deciding run has aged out,
or the run is there and its results are not, a leg that died before it uploaded anything.
Nothing else in this stage changes; the bytes are the same either way.

**The store is an emergency route for a firing, and nobody keeps it warm.**
Its one writer is the leg, which publishes its own verdict seconds after deciding a commit.
That publish is not a copy kept for this stage's benefit:
CI plans and resumes from the store and from nothing else ([`scripts/rcc-decided.sh`](/scripts/rcc-decided.sh)),
and stage 3 promotes green on the store's records,
so the branch is load-bearing even in a firing that never opens it,
and a steady trickle of pushes to `rcc2` is the system working.
The gap is the leg that never published, a run cancelled whole or a push that failed,
and the sweep that filled such gaps from the commit statuses (duckdb-r's `rcc-logs.sh`) is not ported.

**Report it and move on.**
Nothing in the firing is worth blocking on it:
finish the stages that do not depend on the missing record,
say in the report which record is missing and what it was for,
and let a later firing read the result once the gap is closed by hand or by porting the sweep.

`series-check.sh` reads the store and only the store.
Its ref geometry, in flight, buffered, the retry ledger, does not depend on where verdicts come from, so run it every firing;
but where its verdict and a run disagree, the run is right, because the store is the copy.
A store that stopped being written would make the script confidently wrong,
which is a stage 7 pull request, teaching it the run route, never a repair on the series.

## A commit with no verdict

It has not been judged: wait, do not guess.
The run list says which kind of waiting it is:

- a run on the branch is queued or in progress: it is coming, and a long tail behind a large push is normal;
- a completed run planned it, but its leg could not check it out or deferred it at the deadline, unstarted or cut short after others:
  the ordinary rule replans it on the next push;
- no run covers it at all: nothing was ever triggered; push, or dispatch `each-rcc` on the branch.

The store answers this one badly, which is worth the run list even on a firing whose verdicts came from the store:
an absent record can equally mean a queued run, a lost one, or a leg that never published.
The run list separates them; the store's tip cannot.

Only when none of those explains it, and the run that should have decided it finished hours ago saying nothing about it,
presume that run lost.
**12 hours** is the outer bound on being patient, not a licence to skip the question.
Only then self-heal: push `retry-main-dev` at the first commit with missing state ([`retry.md`](retry.md)).
A missing status needs nothing forced, since the commit is planned by the ordinary rule,
and `main-dev` is not touched, so no descendant is re-minted and no verified run is discarded.
Never amend a commit that has a record to get it rerun; that discards a verified result.

## Classify by what the log contains

Before diagnosing anything, check the open pull requests read during setup:
a failure an earlier firing already wrote up is one to work around, not to re-derive.

Classify by positive evidence in `<sha>.log` from the leg's artifact,
that commit's `::group::` section in the job log,
or `logs2.d/<xx>/<sha>.log` on the store; they are the same bytes.
The table in the playbook is ordered the way [`scripts/series-check.sh`](/scripts/series-check.sh) applies it to the store's copy:

- **The budget first.**
  A commit the shard's `timeout` killed (exit 124 in the record) stops mid-run with its stage output still buffered,
  which reads exactly like a cancelled leg;
  [`scripts/rcc-one.sh`](/scripts/rcc-one.sh) also bounds each stage, printing "exceeded its … budget -- presumed stuck".
  Either is a REPAIR: the commit did not finish, and a rerun buys the same kill.
  The shard records the kill only for its leg's first commit, which had the whole budget;
  one cut short after others had only what they left, so it gets no record and is retried like a commit the leg never started.
- **Snapshots, tests, style, check**, in that order, because each names what to fix more precisely than the next.
- **The network**, only after those, so a real test failure that happens to mention a URL is not mistaken for a flake.
- **A failed stage in the record** is definite: the stage ran and failed on its merits, so it is a REPAIR however little the log shows.
  `install` above all, where the compile or the link stopped before any test, leaving a log that reads like a cancelled leg.
  `regen` is the gate that regenerates the R/C interface (Stimulus) and the cpp11 registration from their sources,
  and fails on any difference: a hand edit to a generated file, or a `tools/stimulus/` change committed without its output.
- **Only then the fallback**: no test phase and no failed stage is a cancelled leg or the infrastructure's, and is rerun.

Never classify by the absence of a marker: `"Job is waiting for a hosted runner"` appears in every log and means nothing.

## Fold the fix, and replay

Repair the **oldest** failure first; later reds usually inherit it.
Fold the fix into the offending commit, extending its message with what was adapted, and replay the tail.
[`scripts/series-fold.sh`](/scripts/series-fold.sh) does the folding and the replay:
it keeps the commit's author and message, adds the fix's note above the trailers,
and stops on a conflict where a later commit leaned on what the fix changed;
resolve, `git add`, and `"$M"/scripts/series-fold.sh --continue`.
`$M` is the `main` checkout: run the fold and `--continue` as `main`'s copy from the worktree they rewrite,
because the worktree's own copy is the offending commit's, older or missing.
It leaves the result detached in the current worktree, which must be clean, and moves no ref; the push is yours.
It ends by checking that every fix is in its target, and exits 3 when one is not: push nothing, and fold again.
If other failures have a demonstrably different cause, they may be fixed in the same pass;
otherwise let CI judge the tail again.

A fix the buffer needs to compile, glue or a `tools/stimulus/` change,
is mirrored onto `main-build` in the commit for the same upstream SHA,
and a `patch/` entry onto `main-vendor` as a commit of its own, which stage 1 picks,
because the next tree regenerated there wants it too ([`3-advance.md`](3-advance.md)).

**The fix order** in the playbook is the earlier manual playbook's, unchanged in substance:
the lowest level that resolves a failure is the one that travels best.
A `patch/` entry is retired by the vendor run itself once upstream carries its change;
a Stimulus definition regenerates the interface for every later engine;
R code is read by a reviewer of `main` at a landing;
a snapshot accepted blind is a behaviour change nobody decided;
and a test weakened is a check `main` loses.
`patch/` takes the next free number and never renumbers, and is written as the diff you would send to `igraph/igraph`.

## A test follows its engine, commit by commit

Every commit's tests are written for the engine that commit vendors,
so the suite needs no check of the engine's version and nothing waits for a later commit to lift it
([`adaptation/`](/handbook/operations/vendoring/adaptation/README.md)).

- **A test the vendor commit breaks** is adapted in that commit, folded like any repair, by the fix order above.
- **A test whose function upstream removed** goes in the vendor commit that removes the function,
  its `test_that()` blocks and their entries in `_snaps/` alike.
  Where the blocks stood, at the top level of the file, leave one comment: `# upstream igraph@<short-sha>: <what upstream removed>`.
  Its SHA is the one the commit's subject names, and the `R-side fix` section says what went.
  A file the removal empties keeps the comment and nothing else.
  [`scripts/series-tests.sh`](/scripts/series-tests.sh) reports such a test as `removed`.
  It counts the test as lost when the comment is missing, stands elsewhere in the file, or names another upstream commit.
- **A test that only a later engine supports**, a new function's or a behaviour upstream has not brought yet,
  is added in the vendor commit that brings that engine, never earlier behind a version check.

Never delete a test, or skip one, for any other reason:
the change travels with its vendor commit into every landing, and a later restore made as a commit of its own does not,
because a landing replays vendor commits only.
That is how a test left one of duckdb-r's forwards at a rewind while its base restored it,
and reached the landing review (duckdb/duckdb-r#2899).

`series-check.sh` prints a `TESTS` line for a series whose vendor commit stopped a test `main` runs, other than by a removal.
That is this stage's work as much as a red is.
Restore each in the commit that took it, adapted to that commit's engine.
Where upstream removed the test's function, leave the comment that makes the loss a removal instead.

## A transiently broken upstream commit

**Folded into the next one, when the next one fixes it.**
Squash the adjacent pair, and only that pair.
Keep the newer commit's `vendor: … <owner>/igraph@<sha>` subject,
since the subject is machine-readable state and must name the tree it carries.
Record the folded SHA and subject in the body, marked as not passing on its own.
Keep any `R-side fix` sections from both.
The gap this leaves in the fifth component is fine: the counter orders, it does not count.
Mirror the fold in `main-build` (force-push; it carries no CI).

**A `patch/` entry only when the next commit is red too**:
the build stays red for at least one commit that has to remain, and there is no adjacent green tree to squash into.
Then re-root the fixing diff into a `patch/` entry, fold it into the breaking vendor commit with an `R-side fix` section,
and let it retire itself: every vendor run deletes a patch whose change is already in the regenerated tree,
so the commit reaching upstream's fix drops it as part of itself.

## Build and check locally before force-pushing

[`scripts/rcc-one.sh`](/scripts/rcc-one.sh) is the per-commit gate CI runs, as a script,
so the local verdict is CI's verdict, not an approximation of it.
Install the package, then run the full gate when time allows, or `EACH_GATES` set to the stages the repair touches;
`git clean -fdx -- src/` first either way.
One local pass that catches a bad repair saves a full CI cycle, and a repair that was not run locally is a guess.
The exception is a reviewed snapshot fold whose diff matches the upstream change exactly, which may go straight to CI.

## Snapshot drift

CI has already computed the corrected files and pushed them to `snapshot-<sha>-rcc-smoke-null`,
a commit on top of the failing one carrying the new `tests/testthat/_snaps/*.md`.
Fetch, **review the diff carefully**, and fold.
The diff must read as the engine change the vendor commit describes;
accepting it is accepting new behaviour as correct, so it deserves the same scrutiny as a code review.
A **deleted** snapshot file is a bad sign: a snapshot only disappears when its test stopped running, which is its own failure,
unless the commit removed every test that wrote it, with the function upstream removed.
If the diff is surprising in any way, do not fold blind:
build locally, run the tests, `testthat::snapshot_accept()`, and run them again.
The branches are per run; read the one for the SHA being repaired.

## A red on a flavor commit

The first commits CI judges on a fresh series are the seed's own,
because `main-green` starts below them ([`series.md`](series.md)).
A red there is the rename's: a file that still names `igraph` where the flavor needs `igraph.dev`, or the reverse.
Fix it on `main`, so the next seed is right,
in [`scripts/flavor.sh`](/scripts/flavor.sh), its template or [`scripts/flavor-package-name.R`](/scripts/flavor-package-name.R),
and fold the same change into the flavor commit on `main-dev`.
Keep the two flavor subjects as `flavor.sh` wrote them: [`scripts/series-rc.sh`](/scripts/series-rc.sh) finds the flavor diff by them.

## A gate the harness breaks on every commit

Every commit is judged by the harness it carries:
[`each-shard.sh`](https://github.com/cynkra/cynkratemplate/blob/main/.github/actions/each-shard/each-shard.sh) resets the workspace to each commit and runs that commit's own `scripts/rcc-one.sh`,
against that commit's own `DESCRIPTION`.
So when the job's tooling or environment, not the tree, fails a gate on every commit,
a fix on `main` reaches `main-dev` through stage 4 at the tip alone, and every commit below it stays red for good.
Fix it on `main` first.
Then cherry-pick that commit onto `main-green`, with whatever else from `main` it needs except version bumps (`series-port.sh`'s VERSION),
as a standalone commit in front of every vendor commit, and replay the rest of the window on top of it.
Never fold it into a vendor commit:
a vendor commit carries the vendoring and its R-side adaptations alone, and a landing replays vendor commits only,
so `main`'s own change stays a commit of its own.
`main-green` fast-forwards over it once CI has judged it, and stage 4 later finds the change already there.
On 2026-10-16 the `roxygen` gate failed on every vendor commit:
its external roclet downloaded the C manual's index for the exact engine version, and a replay commit's `0.10.17-1-g16081ce60` has no manual
([igraph/rigraph#2955](https://github.com/igraph/rigraph/pull/2955) vendors the roclet with its link tables committed).
A refusal every commit meets the same way is this case, not the network, and a rerun buys the same refusal.

## Read what the series already learned

Every adaptation sits in an `R-side fix` section of the commit it was folded into, and

```sh
git log --grep='R-side fix' upstream/main..origin/main-dev
```

lists them.
igraph moves the same call site repeatedly, and only the last version of that glue survives the range,
so a fix matched on the failure in front of you alone may be an intermediate one, already superseded further down.

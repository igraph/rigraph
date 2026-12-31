# Creating `main-fwd-build`: the replay, in full

*Reference for step 1 of [`series-forward`](../SKILL.md), read before the first replay and at every stop;
the handbook leaf is [`operations/vendoring/series-loop/`](/handbook/operations/vendoring/series-loop/README.md).*

Ported from duckdb-r ([`.series-source`](/.series-source)); its examples of what went wrong name duckdb-r's series and pull requests,
because that is where each rule was paid for.
`<old-base>` is the `main` commit the series' seed sits on, `main-green`'s foot at the opening,
and `$U` the igraph/igraph clone ([`series-loop`](/.claude/skills/series-loop/SKILL.md), stage 0).

**`main-fwd-build`**: rebuild `main-dev`, and the buffer above it, on current `main`.
Regenerate the seed — `scripts/flavor.sh dev`, plus a separate
`chore: Add fifth version component` commit appending the counter's `.0` to
`Version:`, exactly as [`series-open`](/.claude/skills/series-open/SKILL.md) makes them —
then replay each vendor commit onto it.
`flavor.sh` needs `krlmlr/cpp11` installed, whose `cpp_register()` replaces every dot of the flavored package name,
and refuses the whole run without it.

**A seed on a released `main` takes fledge's first dev version as its fourth component.**
On the day of a release `main` carries the bare `X.Y.Z`,
and appending the counter's `.0` would leave four components where the replay reads five.
The seed takes `X.Y.Z.9000.0`, the version `main`'s own next bump writes,
which also rises past every version the old chain published.

**The forward series takes the whole of the new base.**
The replay is a cherry-pick, not a tree reconstruction:
a vendor commit's diff is already exactly what vendoring changed —
`src/vendor/`, `patch/`, the generated interface and source lists,
the version bookkeeping, and the glue that commit had to adapt —
so replaying the diffs keeps `main`'s state for everything else
by construction.
Files `main` deleted stay deleted,
tooling `main` gained comes along,
tests and snapshots are `main`'s,
and glue born on `main-dev` rides in the commit that needed it.
Nothing is reconstructed from a path list,
which is what used to go wrong in duckdb-r:
every failure was the list failing to see
something `main` had removed.

**Read the whole glue set before the first pick.**
duckdb-r reads it with `scripts/series-glue.sh <old-base>..<old-build>`, which is not ported.
The same reading, by hand:

```sh
# Every vendor commit of the buffer that carries an R-side adaptation, oldest first.
git log --reverse --format='%h %s' --grep='R-side fix' <old-base>..main-build
# The files those adaptations touched, ranked by how often.
git log --format= --name-only --grep='R-side fix' <old-base>..main-build -- . ':!src/vendor' ':!patch' |
  sort | uniq -c | sort -rn | head -20
```

Every R-side adaptation the buffer carries, with the upstream SHA each answered
and the `R-side fix` prose each left behind,
and the files ranked by how often they were adapted.
That ranking is the conflict forecast:
a file adapted five times in the range
is a file upstream keeps moving,
and the pick that stops will be one of those five.
Read them together and the shape is visible —
the same call site migrated to an accessor,
then to a different type, then renamed —
so a conflict is resolved toward
where the range is going, in one move.
Read one at a time and each is resolved on its own evidence,
toward a state a later commit in the same range overwrites:
the work is done twice, and the intermediate resolution
is the one that has to be undone.
Findings recorded by stage 3 of the loop
— what r-universe made of the base series' green,
on the platforms the gate never covered —
travel in those same messages, and are read in the same pass.

**Read what the base learned, and judge it, in the same pass.**
duckdb-r reads it with `scripts/series-learned.sh <S>`, which is not ported either.
Per vendor commit, what `main-dev` carries beyond its `main-build` twin, the two found by the `<owner>/igraph@<sha>` in their subjects:

```sh
for sha in $(git log --reverse --format=%s <old-base>..main-dev | sed -En 's|^vendor: .*/igraph@([0-9a-f]+).*$|\1|p'); do
  d=$(git log -n 1 --format=%H --fixed-strings --grep="/igraph@$sha" <old-base>..main-dev)
  b=$(git log -n 1 --format=%H --fixed-strings --grep="/igraph@$sha" <old-base>..main-build)
  [ -n "$b" ] || continue
  git diff --quiet "$b" "$d" -- . ':!DESCRIPTION' || { echo "== $sha"; git diff --stat "$b" "$d" -- . ':!DESCRIPTION'; }
done
```

`-build` is what pure vendoring produces plus the glue each engine needed to compile;
`-dev` is the same commits with what CI demanded afterwards folded in,
and the replay below takes `-dev`, so every one of those fixes travels, the sound ones and the expedient ones alike.
Read each by its merits.
A fix that should not travel as it is gets a correction *after* the replay,
written as a commit on the forward commit that carries it and folded there with
[`scripts/series-fold.sh`](/scripts/series-fold.sh), which replays everything above and surfaces where later commits leaned on it.
Nothing is edited on the replay by hand, and nothing is dropped from it:
a `-dev` commit dropped in favour of its buffer twin leaves every later commit's diff standing on a fix that is no longer there.

**The forward keeps `main-dev`'s commits as they are, wherever it can.**
The replay's source is `main-dev`, not `main-build`:
a `-dev` vendor commit carries the R-side fix CI demanded for it, folded in by stage 2 of the loop,
while its `-build` twin carries only what the glue gate demanded.
Replaying `-build` rebuilt the compile side and left everything the series had learned afterwards
to be rediscovered on the forward, one red commit at a time, or to be lost where the loop's carry did not reach:
one of duckdb-r's forwards took 2160 commits that way, 63 of them with a carry,
and ended with a test file deleted and seven more tests changed or skipped against its base
([duckdb/duckdb-r#2900](https://github.com/duckdb/duckdb-r/pull/2900)),
and with glue conflicts resolved differently from how the base had resolved the same ones.
Replaying `-dev` makes every forward commit's tree the old, verified tree plus `main`'s delta since the old seed,
so the work the base did survives by construction,
and the only new work is where that delta meets the series.
That is what a landing already does with the rc strand ([`series-land`](/.claude/skills/series-land/SKILL.md)),
and the two share one replay.

Only `vendor:` subjects are replayed —
a `-dev` branch's non-vendor commits belong to `main`
and are already in the seed.
That includes the commits stage 4 of the loop
ported onto `-dev`, and its tooling sync commits
([`series-loop/SKILL.md`](/.claude/skills/series-loop/SKILL.md)):
the seed carries their content,
the replay leaves them behind,
and that is where a port's life ends.
The script places a port by the `main` commit its `-x` trailer names, and a sync by its subject;
what is neither is named, below.
The fifth version component is renumbered as a true counter,
one per replayed commit,
so it counts this chain rather than carrying the old one's numbering.
Keep every commit message;
the original author survives the replay, only the committer changes.

```sh
scripts/series-forward-build.sh main-dev <old-base> --buffer main-build
```

does exactly this, run on the fresh seed —
`<old-base>` only delimits the range, and the old seed's base is always right.
`--buffer` names the base's buffer, whose vendor commits above the newest upstream commit `main-dev` vendors
are replayed after `-dev`'s:
`-dev` covers only what the base has consumed, and the buffer beyond its tip still comes from `-build`,
compile side only, for the loop's stage 5 to carry into as the base consumes it.
The script refuses a `-dev` whose newest vendor commit has no twin on the buffer,
which is a fold made in a repair and not mirrored (`series-loop/SKILL.md`, stage 2).

**A pick never stops a test the seed runs.**
The seed carries `main`'s tests, and a `-dev` commit folded at a rewind may have deleted one or skipped it for good,
where its engine could not pass it;
the base's later restore is a commit of its own, which no replay of vendor commits takes
([`series-loop/references/2-repair.md`](/.claude/skills/series-loop/references/2-repair.md)).
So the script keeps the seed's copy of such a path, names it on stdout and in the commit's message,
and lets through a removal of a test whose function upstream removed, noted where it stood with
`# upstream igraph@<sha>:`, which [`scripts/series-tests.sh`](/scripts/series-tests.sh) reads as no loss.
CI then judges the commit, and a red there is repaired in stage 2 as any red is.

**Where the replay starts is read from the trees, not chosen.**
A range starting above the old base is legitimate
where the new base already vendors the commit the range starts at,
and nowhere else:
a range that starts higher lands its first commit on whatever the base
happens to vendor, walking the engine backwards where that is older.
So the script reads the engine the seed vendors
(`series_engine_of` in [`scripts/series-config.sh`](/scripts/series-config.sh),
from the newest `<owner>/igraph@<sha>` subject, since igraph's version stamp names no commit at a tag)
and starts above the vendor commit naming it, if the range has one.
After a landing that is the rule rather than the exception:
`main` then vendors what `main-green` vendored, under other SHAs,
and the forward replays only what the series has vendored since.

**A buffer that opens on a rewind is rebuilt by the script.**
Where the old parent of the first pick vendors another engine than the seed,
that commit's diff is taken against the engine the *old* seed vendored,
and picked onto the new one it would lay one engine's delta over another's tree.
So the script takes that commit's vendored strand whole
(`series_strand`: `src/vendor/cigraph/`, the version and threading headers, `src/vendor/io/`, `patch/` and the `src/sources-*.mk` lists)
and replays only the rest of its diff, the glue the rewind adapted.
The R/C interface, the cpp11 registration and the glue's source lists (`series_makevars`) stay a diff,
because they are generated from `main`'s `tools/stimulus/` and glue as much as from the tree.
The seed's patches go with the seed's strand,
so the strand stays equal to the base buffer's at every commit, which is what the tree check reads,
and the script lists every `patch/` commit of the buffer in such a range rather than judging one carried
because `main` holds the same entry.

**`main`'s glue may meet an older engine there.**
R-side work written against a newer engine calls what that engine has.
Nothing conflicts, so the script gates the glue as `vendor-one.sh` does
(after the rewind, after every pick whose old commit adapted glue, and at the end)
and stops with HEAD on the commit to amend.
Step each call back to what the older engine offers,
and restore it in the vendor commit that brings the API back:

```sh
git log --reverse --format='%h %s' -S<api> <rewind>..main-build -- src/vendor/cigraph/include | head -1
```

Replay to that commit (the script's `<old-build>` may be any commit of the range), amend the restore,
and carry on, naming both ends in `R-side fix` sections.
The pair then travels:
the next forward replays the rewind's glue diff and the restore's like any others,
and only glue `main` gained since needs a new pair.
A gate that fails between two gated commits names the last commit that passed;
the break is in that range, often an upstream change the old glue never touched.

**`main`'s tests meet that engine too, and are answered as stage 2 answers them.**
A test the engine breaks is adapted in the vendor commit, a test whose function upstream removed goes with its note,
and a test only a later engine supports is added in the vendor commit that brings that engine
([`series-loop/references/2-repair.md`](/.claude/skills/series-loop/references/2-repair.md)).
Never a deletion or a skip for any other reason:
a later restore made as a commit of its own does not travel with the replay.

**It refuses to start while the buffer carries a change
the new base does not have.**
`-build` takes no ports, so a non-vendor commit above its first
vendor commit is the buffer's own —
the `patch/` entries stage 3 commits onto it —
and the replay has nowhere to put it.
The script names each one and stops before writing anything.
Work through them in this order:

1. **Read it.** The refusal rests on three cheap tests,
   so a change the new base carries in a shape none of them recognises
   is listed too; confirm by reading the base for its effect.
   If it is there, the commit is done.
   A tooling sync that `main` has moved past since is the common case,
   and so is one that synced `scripts/flavor.patch`, which the seed rewrites.
   `git diff --quiet main-build main -- $(git show --name-only --format= <sha>)`
   settles both: every file the commit touched is `main`'s today, and the seed carries `main`.
2. **Find the commit it belongs to** —
   the first whose tree carries the code it answers, never the commit
   it was written at
   ([`vendoring/troubleshooting/`](/handbook/operations/vendoring/troubleshooting/README.md)).
   Name it by its upstream SHA:
   the replayed commit does not exist yet.
3. **Rerun with `--placed <sha>` for each** — the script prints the
   whole command — and let the replay finish.
   The acknowledgement is remembered, so a conflict stop resumes
   without it.
4. **Fold each change into its commit, then replay the tail.**
   Detach at the commit, apply the change, `git commit --amend`,
   and `git rebase --onto HEAD <that commit> main-fwd-build`.
   Amending rather than inserting is what keeps the counter equal to
   the number of commits the script wrote,
   which is how it finds its place on a later resume.
5. **Verify by tree.**
   `git diff --name-only main-build main-fwd-build -- src/vendor patch/`
   must be empty, save for the patches `main` added after the old seed.
   Those arrive with the new seed and belong there:
   each shows up as its `patch/` file and the vendored files it changes,
   and the diff over those files must be the diff of the `main` commit that added it.
   This is the check that catches everything above going wrong,
   including a fold that landed in the wrong place.

`DESCRIPTION` merges on every commit,
so register the merge driver first (`scripts/setup-git.sh`);
on a conflict the script stops with the tree in place,
and rerunning it after `git add` continues where it stopped.
Generated files conflict on picks like on ports, and are regenerated rather than merged
([`series-loop/references/traps.md`](/.claude/skills/series-loop/references/traps.md)).
A pick resumed after a conflict is gated whatever it touched, because its resolution is new glue;
a glue conflict usually resolves to what the base `main-dev` carries in that place,
since it met the same code through a port.

**Adapt where the new base asks, and minimally.**
The glue gate stops where `main`'s glue and the series' engine disagree, and that fix is folded into the commit it stopped on, as above.
Everything else the forward learns, it learns from per-commit CI once `-fwd-dev` is extended:
a red there gets the smallest fix that answers it, folded into the commit that introduced the defect with
[`scripts/series-fold.sh`](/scripts/series-fold.sh), the rule a landing follows too ([`series-land`](/.claude/skills/series-land/SKILL.md)),
and mirrored onto `-fwd-build` where it is glue (`series-loop/SKILL.md`, stage 2).
Do not put a snapshot or a test fix onto `-fwd-build` by hand ahead of a verdict.

**Carry the vendor strand.**
The series' vendor strand is vendored once and carried, never replayed
([`branches/model/`](/handbook/branches/model/README.md)):

```sh
scripts/series-vendor.sh main --forward <seed> --push   # main-fwd-vendor: the strand onto the commit -fwd-build stands on
```

Where the seed vendors an engine the strand has, the commits above it are rebased onto the seed,
each a `git apply` of a pure vendoring diff;
where it does not, a rewind, the strand's first commit is written on the seed whole and the rest cherry-picked above it.
A conflict is patch drift between the strand and the seed's tree, and the script stops with the worktree kept.
Its vendored strand equals `-fwd-build`'s at every twin;
what differs is what `-dev` taught, and the glue the gate demanded, commit by commit, with the `R-side fix` prose each repair left.
Read each by its merits, as above (duckdb-r's `series-learned.sh <S>-fwd --vendor` does that reading, and is not ported):
a fix that still holds stays;
one `main`'s delta has made redundant, or one that was expedient,
is answered with a correction committed on the forward commit that carries it and folded there with
[`scripts/series-fold.sh`](/scripts/series-fold.sh),
so that `-fwd-build` is the better buffer before the loop starts verifying it.
The strand is pushed beside the four `-fwd` refs, force-pushed like any WIP ref,
extended by stage 1 like the series' own,
and swapped with the four at the cutover, the replaced one archived like the rest ([`../SKILL.md`](../SKILL.md), the cutover).

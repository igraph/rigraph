# Mirrors

The branches the fork carries that are not its own, and the one copy that travels the other way.

**The fork's `main` is a mirror of `igraph/rigraph`'s `main`.**
The series is seeded from it, and the per-commit CI that runs in the fork compares against branches of the fork.
A mirror has one motion, it takes the canonical tip, and nothing is ever committed onto it in the fork,
so the sync is always a fast-forward; it is never a branch to work on.
The forward-port stage reads `main` from the canonical repository rather than from the mirror, because a mirror is behind for most of its cycle.

**The mechanism is GitHub's own fork sync.**
Every firing of the series loop starts by asking GitHub to bring the fork's `main` level with the canonical one
(`gh api -X POST repos/<fork>/merge-upstream -f branch=main`, stage 0 of [`series-loop`](/.claude/skills/series-loop/SKILL.md)),
and the same call syncs it by hand at any time.
It acts only on a fork object of the repository it follows, which is why the series fork, `schochastics/rigraph`, is one.
Until December 2026 the [Pull app](https://github.com/wei/pull) did this every six hours, configured by a `.github/pull.yml`;
the app no longer accepts installations, and a mirror that is behind between firings costs nothing,
because nothing that runs between firings reads it.

**`<S>-green` travels the other way.**
r-universe reads ownership from the repository of the branch it builds,
so [`scripts/series-advance.sh`](/scripts/series-advance.sh) pushes every new `<S>-green` into `igraph/rigraph` beside the fork's,
as a plain push that git refuses unless it is a fast-forward; a refusal stops the firing rather than being forced.

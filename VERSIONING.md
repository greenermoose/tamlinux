# Tamlinux versioning

Tamlinux uses [Semantic Versioning](https://semver.org/spec/v2.0.0.html).
The cultivar version is [`VERSION`](VERSION) in this repository, and its
name is [`CULTIVAR`](CULTIVAR). [`components.lock`](components.lock) pins
the exact revision of every component in that version.

## What the numbers mean

**A minor version is a list of goals; the patch counts candidates toward
it.** Each minor version, such as 0.7, has a list of goals: what that
version will include. A candidate is one pinned set of component revisions
that Fred can test. The first candidate of 0.7 is 0.7.0, the next 0.7.1,
and so on. Fred decides when a minor version starts and when a candidate is
prepared.

- A candidate's number is fixed when it is pinned and is never reused. A fix
  to a pinned candidate is a new candidate with the next number; the earlier
  candidate's record stays as it was.
- Any candidate may be run day to day on Fred's word. "The 0.7 Run" is the
  Run of a candidate that meets every 0.7 goal; only such a candidate is
  released, and "Tamlinux 0.7" means that release.
- Not every number is released, so release tags have gaps. Development work
  and documentation that do not change a candidate do not raise the version.
- A minor version stays open for fixes until Fred starts the next one. After
  that, fixes arrive in the next minor version's candidates; a fix that
  cannot wait can still be released as the next patch of the released
  version.

Released so far: **0.4.8** (Gate A, Omarchy removed), **0.5.12** (Blue
Sparkler) and **0.6.42** (KBN WB, the last Hyprland release and the current
rollback floor). Northern Torch **0.7** released at **0.7.27**, and Bear
Swamp **0.8** is underway (**0.8.0** done). The goals for each minor version are
in [ROADMAP.md](ROADMAP.md). Versions before 0.4.5 used other numbering
schemes; [`CHANGELOG.md`](CHANGELOG.md) and Git keep that history.

Tamlinux is an independent, continuing project. These versions do not define
an end date or a final 1.x release.

## Cultivar names

Each minor version has a cultivar name, shown with its version:
`tam --version` prints `Tamlinux cultivar Northern Torch 0.7.25`. The names
come from cultivars of the tamarack (*Larix laricina*), the tree behind the
*Tam* in Tamlinux, written as registered.

## Other version numbers

Every component (`tam-pane`, `tam-atom`, `libtam`, the `tam` command and so
on) keeps its own version in its own repository. `components.lock` records
which revision of each one a Tamlinux version uses. A component version is
never a Tamlinux version.

## Candidates and lifecycle branches

| Branch | Meaning | Promotion |
| --- | --- | --- |
| feature branches | Experiments and work not ready for integration | Merge into dev when ready |
| `dev` | Work toward the next version; it may be broken | Selected on Fred's Test instruction |
| `test` | The exact candidate Fred is testing | Promoted on Fred's Run instruction |
| `main` | Code Fred runs; the default branch | Tagged only on Fred's Release or Ship instruction |

This model applies to `tamlinux` and to every component repository.
Promotion is fast-forward only and moves the same selected commits, without
a merge commit. Fixes found in Test go back through Develop and Test; they
are not implicit Run acceptance. Keep unfinished work on feature branches so
the dev candidate can be promoted whole. The one exception is a fix to a
released version that cannot wait for the next minor version: on Fred's word
it is prepared on a short branch from `main`, goes through Test and Run, and
`main` is then merged into `dev` once.

A Test installs an exact recorded delivery from [`deliveries/`](deliveries/).
Test and Run build and install the same pinned revisions the same way;
changed sources make a new candidate that needs Test.
[arch/cultivar-pinning-and-delivery.md](arch/cultivar-pinning-and-delivery.md)
describes how a candidate is pinned, built, installed and rolled back.

A release is a candidate Fred has tested and run that meets every goal of
its minor version. On Fred's Release instruction the same accepted commits
already on `main` are tagged `X.Y.Z` and `vX.Y.Z`, plus floating `X.Y` and
`vX.Y`, with release notes covering everything since the previous release.
There is no final version bump or rebuild: the released version is the one
that ran. Automated checks and version numbers do not replace Fred's
physical acceptance.

## Where the installed version lives

```bash
cat /usr/lib/tamlinux/current/share/tamlinux/version    # e.g. 0.7.25
cat /usr/lib/tamlinux/current/share/tamlinux/cultivar   # e.g. Northern Torch
cat /var/lib/tamlinux/active.json                      # current and previous manifests
tam --version
```

`/usr/lib/tamlinux/current` links to the installed version's directory under
`/usr/lib/tamlinux/versions/`, named by its manifest digest. The previous
version stays installed beside it for rollback.

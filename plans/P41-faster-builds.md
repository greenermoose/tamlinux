# P41. Faster, smaller Tamlinux builds

Approved by Fred. Its first part was built 2026-12-27; the slices below are
the rest. The baseline is Tamlinux 0.9.1.
Fresh Grow builds met their aim. Everyday edits met theirs only in some
components. The [record](../work/W145-faster-builds) has the measurements.

## Goal

Make a fresh Grow build and the everyday edit, build and test cycle faster.
Reduce duplicated source and Make rules. Track installed size separately.
Keep static linking, the existing compiler protections, the Make timers and
independent component builds. No new runtime dependencies or stage changes.

## Measure first

Use the 23 component pins with an isolated home and prefix. Measure tam-glot,
tam-taos and the tam-zest browser demo separately. Separate the Guide from
the command build and downloading from compilation. Use the same toolchain
and job limit for three runs and report medians. Record elapsed and CPU
time, peak memory, compiler calls, source lines and installed bytes.

Compare a new Grow cache, a full cache and one changed component. For each
Makefile measure a clean build, a repeat, a source edit, a header edit, a
version change and test compilation where applicable. Include failures and
skips in the comparison.

## Work in order

1. Extend the fresh-clone tools to make the comparison repeatable.
2. Give libtam accurate compiler dependencies for normal, sanitizer and
   coverage objects. Build independent archives together. Reuse compatible
   test objects and make archive changes cause consumers to relink. Retain
   optional archives and existing public interfaces.
3. Replace the dock's JSON copy with tam_jtree. Compile common dock test
   sources once per flag set. Use libtam-wire's six matching tables in
   tam-pane and retain independent protocol checks.
4. Narrow header and version dependencies in the other components, starting
   with tam-grid, tam-edit, tam-hide and tam-moon. Keep shared behavior in
   libtam and application policy in each application. Extend the Make
   standard where a common rule helps independent builds.
5. Measure Grow's preparation, builds and staging. Trial two independent
   components at a time only where the measurements justify it. Divide one
   job budget between them, retain serial and low-memory behavior, and
   preserve cache identity, staging order and recovery on failure. Measure
   the cross-build and image steps in tam-zest separately.

## Slices

"Do the next work slice of P41" means the first slice here whose Status is
`todo`. One prompt means one slice. An agent proposed this order on
2026-12-27 from the counts below; Fred can change it.

Each slice keeps the installed files the same, or explains the difference.
Compare the output of the old and new Makefile, run every test group, and
time old and new in turn.

### FB01 — libtam: one description per library

- **Status:** done 2026-12-27, libtam 0.51.3
- **Result:** The Makefile went from 1,261 lines to 681. After one source
  edit the tests build in about 1 s instead of 6 to 11 s, and after a new
  version in about 1 s instead of 14 to 20 s. libtam
  `work/W94-one-description-per-library` has the details.

### FB02 — tam-pane: the same for the largest Makefile

- **Status:** done 2026-12-28, tam-pane 0.9.15
- **Result:** The Makefile went from 1,295 lines to 343. Building the tests
  after a new version takes 1.1 s instead of 2.2 s, and after editing one
  source file 0.9 to 1.1 s instead of 1.1 to 2.5 s. tam-pane
  `work/W201-describe-tests-once` has the details.

### FB03 — tam-twig: the same, and one failing test

- **Status:** todo
- **Goal:** As FB02, for 399 lines and about 19 such commands. Also let the
  test that expects no tam-lets hide the installed one (W145).

### FB04 — The smaller Makefiles

- **Status:** todo
- **Goal:** Compile tests apart from linking where a repository still does
  both at once: one to four commands each in tam-atom, tam-balm, tam-bud,
  tam-clam, tam-clif, tam-dump, tam-edit, tam-file, tam-keys, tam-knox,
  tam-last, tam-lets, tam-math, tam-moon, tam-ring, tam-taos and tam-view.
  Use `-Og` for their sanitizer builds. Measure first and leave a
  repository alone where it gains nothing. Split this slice if it is long.

### FB05 — One copy of the shared Make lines

- **Status:** todo
- **Goal:** 24 Makefiles repeat the same lines that set up the timer. Keep
  them in one file in tam-idol and copy it to each repository, as with
  `tools/make-timer.lua`. Each repository still builds alone.

### FB06 — Measure again

- **Status:** todo
- **Needs:** FB02 to FB05
- **Goal:** Repeat the W145 comparison with `tools/fresh-clone.lua
  --profile`, and record what is still slow.

A scan of `src/` in the `tam-*` repositories found one identical C function
of six lines or more in two repositories: `set_err`, in tam-clif, tam-file
and tam-ring. Any more code to share is similar rather than identical, so
look for it while working in a repository.

## Acceptance

Aim for 20% less time on fresh Grow and 50% less on representative edits.
An unchanged native build should do no compiling or linking. Explain any
growth in installed size. Keep changes that improve measured performance,
remove verified duplication or fix a demonstrated correctness problem.

Run component and sanitizer tests, check header and archive invalidation,
compare JSON behavior and protocol tables, and verify Grow's cache and
failure paths. Compare serial and parallel payloads for identical inputs.
Repeat the fresh-clone suite and publish the per-component comparison,
including any remaining regressions. Record component versions as work
lands. A delivery is separate.

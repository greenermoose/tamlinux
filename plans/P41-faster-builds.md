# P41. Faster, smaller Tamlinux builds

Approved by Fred and built 2026-12-27. The baseline is Tamlinux 0.9.1.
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

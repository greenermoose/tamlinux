# P37 — Centralize keyboard composition

**Status** — Migration not started, 2026-12-19. Supporting plan for
Bear Swamp. No product version assigned. The proposed home is
`libtam-keymap` in libtam.

## Goal

Maintain one set of rules for Compose and dead keys. A person typing
Compose, apostrophe, e should get one é in a terminal, a Ta entry or
Chromium. A pending accent must never follow the person to another field.

## Starting point and ownership

The two `layouts/compose` files in tam-atom and tam-last are identical.
Their callers still need separate tests. The native tam-twig 0.4.28
engine reuses Ta's matcher. It can already run the [P38](P38-native-arch-desktop.md)
trial while this migration is pending.

Share immutable rules and a small state machine. Give each input context
its own state. Follow the [keystroke path](../arch/keyboard-input.md)
when deciding which caller may consume a sequence.

| Owner | Responsibility after migration |
| --- | --- |
| libtam | Translate symbols, match sequences and report the result. |
| tam-pane | Route keys, enforce focus, shortcuts, grabs and lock boundaries. |
| tam-twig | Run the selected engine and commit text or return unused keys. |
| tam-atom | Handle local input in widgets, selection and editing. |
| tam-last | Handle local input, terminal modes and bytes sent to the PTY. |
| tam-stem | Expose configuration and diagnostics if needed. |
| tam-bud | Build the library first and verify compatible consumers. |

## Versions and work order

Assign component versions when each change is ready. Start from libtam
0.30.3. Record the tested pins together before removing old code.

1. **Capture behavior first.** Compare both tables and run both existing
   matchers against every sequence and proper prefix. Save fixtures for
   literal apostrophes, dead accents, spacing accents, case, repeated
   Compose, invalid continuations, cancellation and reset. Document any
   differences in how the final key is consumed before choosing behavior.
2. **Add the library API.** Generate one constant table with the existing
   Lua tools. Put the matcher in its own archive member. Provide init,
   reset, active and feed operations on caller-owned state. Feed a symbol
   and report idle, pending, completed or cancelled. Return a Unicode
   scalar on success. Keep key repeat, release, encoding and insertion
   with the caller. Test two interleaved contexts without a display.
3. **Migrate one caller at a time.** Pin the new library first. Preserve
   Ta's API through an adapter, move tam-input to the library directly,
   then adapt tam-last. Run the same fixtures after each change. Check
   that tam-input can link without Ta and that terminal escape decoding
   and application shortcuts still work.
4. **Retire duplicates.** Build all three from clean clones. Remove old
   tables and generators only after parity. Update build prerequisites
   and the component architecture notes together. Rebuild again to catch
   accidental use of generated files left by a previous build.

## Acceptance

- Every supported sequence and prefix agrees with the recorded baseline
  or has an explicitly reviewed change. A cancelled sequence cannot
  swallow the next unrelated key.
- With native input enabled, the Wayland fixture receives one é and one
  ordinary arrow press and release. Check the same character in Chromium,
  a Ta entry and tam-last. With the engine off, verify local composition
  in Ta and tam-last. A committed character bypasses local composition.
- Change fields, windows and engines halfway through a sequence. Lock
  and unlock. No pending text crosses a boundary. Check sensitive fields,
  held modifiers, repeat, AltGr and terminal control sequences.
- One source table remains. No display server, language library or
  widget dependency is needed by the matcher or its tests.

## Dependencies and risks

P37 adds no ecosystem package. Keep the old adapters available through
the transition so an incompatible caller can return to its last working
pin. If focus tests fail, isolate routing from matching with the same
symbol fixture before changing the table. An input method must never
feed its own returned keys back into the grab.

## Open points

Fred has requested a plan. The library move and its release slot remain
open. Resolve any observed behavior differences before retiring either
implementation. Dictionary engines and candidate UI are outside P37.

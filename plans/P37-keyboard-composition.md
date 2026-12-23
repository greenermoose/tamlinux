# P37 — Centralize keyboard composition

**Status** — Code done on `dev`, 2026-12-19; 0.8.10 pins already include
newer revisions of every affected component. Fred's physical keyboard
checks remain (also covered by [P40](P40-keyboard-actions.md) KT1).
Minimum matching versions: libtam 0.31.1, tam-atom 0.6.3, tam-last 0.3.18,
tam-twig 0.4.29, tam-keys 0.2.9, tam-math 0.1.3, tam-ring 0.4.2.

## Goal

Maintain one set of rules for Compose and dead keys. A person typing
Compose, apostrophe, e should get one é in a terminal, a Ta entry or
Chromium. A pending accent must never follow the person to another field.

## Starting point and ownership

tam-atom and tam-last had identical `layouts/compose` files and matchers.
The native tam-twig 0.4.28 engine, used by the [P38](P38-native-arch-desktop.md)
trial, reused Ta's matcher. libtam's `layouts/compose` is now the only
table. tam-keys, tam-math, tam-ring and tam-twig link Ta, so they link
`libtam-keymap.a` too.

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
  in tam-last. [P39](P39-session-keyboard-layout.md) covers Ta. A committed character bypasses local composition.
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

## Results

- The old matchers agreed on every rule, prefix, invalid key, repeated
  Compose and reset. The library and both adapters match that record,
  which libtam keeps in `tests/data/compose-sequences.txt`.
- All affected programs build twice from clean clones. The tam-pane
  input-method test receives one é and one arrow press and release.
- Enter now ends a pending sequence in Ta entries and tam-last. Before,
  the next letter could come out accented.

## Decisions

- 2026-12-19, Fred: each caller keeps its handling of an invalid final
  key during the move. Ta and tam-last drop it; `tam-input` passes it on.
- 2026-12-19, Fred: clear a pending accent on Enter.
- 2026-12-20, Fred: after the move, type an invalid final key everywhere.
  Any key that types no character ends a pending sequence. Backspace only
  cancels it. Done in tam-atom 0.6.3 and tam-last 0.3.18.
- 2026-12-20, Fred: plan Ta's keyboard layout separately, in P39.
- 2026-12-20, Fred: use `tam-input` for all Latin-based alphabets, and
  type their letters from Caps Lock. Rules are in libtam 0.31.2 and the
  Caps Lock sequences in tam-pane 0.8.45.
- 2026-12-20, Fred: retire Right Alt as the Compose key. Use
  `compose:menu`, which leaves Right Alt free as AltGr.

## Open points

- The matcher is shared. The session and bare `tam-input` still use
  `compose:caps`, conflicting with the chord key. [P40](P40-keyboard-actions.md)
  tracks applying the 2026-12-20 Menu decision and testing matching builds.
  Its later string work is independent of these outstanding checks.
- Fred's checks: é in Chromium, a Ta entry and tam-last with the engine
  on, and in tam-last with it off. Then focus change, lock, password field, AltGr and repeat.
  With the engine on, use tam-pane 0.8.44 or later, which forwards
  ordinary keys.
- The release slot is open. Dictionary engines and candidate UI are
  outside P37.

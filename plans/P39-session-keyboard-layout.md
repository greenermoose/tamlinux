# P39 — Follow the session's keyboard layout in Ta

**Status** — Built on `dev`: KB16 (libtam 0.34.0), KB18 (tam-atom 0.6.11) and
KB19 (tam-last 0.3.26) in [P40](P40-keyboard-actions.md#slice-order). Fred's
layout-switching trial (KT5) passed on Tamlinux 0.8.11 (2026-12-25). No product version assigned.

## Goal

A key types the same letter in a Ta entry as everywhere else in the
session. With the input engine off, a person on a German layout gets
German letters, and Compose, apostrophe, e gives one é.

## Starting point

- Ta windows always use the US layout. `atom_kbd_set_layout` exists, but
  no window calls it.
- The compositor sends its keymap to every client as XKB text in
  `wl_keyboard.keymap`. Ta does not use it.
- Ta needs the session's actual Compose trigger. The current default
  is `compose:caps`. KB01 in [P40](P40-keyboard-actions.md) switches it to
  `compose:menu` so the composer can synthesize Compose from a Caps mark.
  Share the bounded keymap reader below with the native input method.
- tam-last takes its layout from `--layout` or its configuration file,
  with US as the default. It treats Caps Lock as a lock, not Compose.
- The seven layout files are identical in libtam, tam-atom and tam-last.
- libtam-keymap compiles layouts and writes XKB text. It cannot read it.

## Versions and work order

Assign component versions when each change is ready.

1. **Read the keymap in libtam.** Recognize the text that
   `tam_keymap_to_xkb_v1` writes and recover its layouts and options.
   Compile them, write the text again and accept only an exact match.
   `tam-input` already checks its keymap that way. Bound the size and
   treat the text as untrusted.
2. **Use it in Ta.** Take the keymap when it arrives and again when it
   changes. Follow the active layout group and Caps Lock. Get symbols
   from libtam-keymap, including the Compose key. Clear any pending
   sequence when the layout changes. Keep US for an unknown keymap and
   log that once.
3. **Use it in tam-last.** Follow the session by default. An explicit
   `--layout` or configuration setting still wins.
4. **Retire duplicates.** Remove the layout files and `gen-layouts` from
   tam-atom and tam-last once both match the old tables.

## Acceptance

- For every built-in layout, each key and level gives the same symbol in
  Ta and tam-last as in libtam-keymap.
- With the engine off, Menu, apostrophe, e types one é in a Ta entry
  and in tam-last. This check moved here from [P37](P37-keyboard-composition.md).
- Switching between two layouts changes the next key typed. No pending
  accent survives the switch.
- With the engine on, each character still arrives once.
- Shortcuts keep their current keys on every layout.
- A missing, oversized, truncated or foreign keymap leaves Ta usable.

## Dependencies and risks

No ecosystem package. Ta already links libtam-keymap. Ta programs would
need rebuilding against the new library.

Shortcuts are the main risk: Ta matches key positions today, so a layout
change must not move them by accident. Record current behavior first.

Another compositor sends different XKB text, and Ta falls back to US
there, as it does now. Reading any XKB keymap is a much larger job.

## Open points

- Should shortcuts follow the letter on the layout or the key position?
- Is the US fallback enough on other compositors?
- Which release should carry this?

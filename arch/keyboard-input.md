# Who handles a keystroke?

Design proposal, 2026-12-19. The native input method is in Develop.
Moving the shared rules to libtam-keymap remains a proposal.

A person types Compose, apostrophe, E. How does the focused editor get é?

1. tam-pane routes the physical keys. It resolves desktop shortcuts and
   decides which surface and input method may receive the remaining keys.
2. When an editor enables Wayland text input, the selected input method
   can grab those keys. The native tam-twig process recognizes the sequence,
   commits one character and returns ordinary keys to the editor.
3. An application that handles its own keyboard input can compose locally.
   Ta inserts the result into an entry. tam-last encodes terminal input
   for the program on the other side of the pseudoterminal.

Exactly one path should consume each sequence. A committed character must
never be fed through Compose again. Each context owns its pending sequence.
Changing focus, locking the session or switching engines must clear it.

## Recommended ownership

| Component | Responsibility |
| --- | --- |
| libtam-keymap | Keyboard layout and modifier interpretation. Proposed home for the shared Compose table and matcher. |
| tam-pane | Seat, focus, shortcut policy, input grabs, lock and delivery. |
| tam-twig | Session selection and lifetime of a standalone input method, plus any candidate UI. |
| tam-atom | Widget focus, editing, selection and local composition when needed. |
| tam-last | Terminal key encoding, modes, shortcuts and local composition when needed. |
| tam-stem | Commands and configuration interfaces. |
| tam-bud | Build order, profile prerequisites and verification. |

## Why centralize

The Compose files in tam-last and tam-atom matched byte for byte on
2026-12-19. The native tam-twig client reuses Ta's matcher. A rule change
should have one source, test suite and release dependency. Move only the
pure matcher and its data first. Keep the engine replaceable so users can
select Fcitx5 or IBus for dictionary and candidate support.

## Acceptance

Use the same sequences in a terminal, a Ta entry and Chromium. Expect one
é in each, no text after cancellation and no pending accent after focus
changes. Check shortcuts, ordinary press and release, password fields and
lock transitions with the input method enabled and disabled. Test this on
a clean desktop before changing any installed default.

# Macro reliability takeover

- **Date**: 2026-10-31
- **CLI Tool**: Codex CLI 0.166.0
- **Model**: `gpt-6-astra`
- **Transcript**: Retained privately by the author.
- **Base**: `a7952c9c8e3e6c8758c3f822058a6be84667f1d7`, including Antigravity's macro editor and punctuation mapping.

## Guiding prompts

> Take over from agy to get the macro stuff working.

> continue

> Do you want me to do a key combo keypress so you can see how key presses and releases actually work?

## Implementation

Validated canonical XKB key identities, escaped generated Lua/command arguments,
atomic backend saves with stale-editor checks and rollback, cleanup of retired
bindings, a compositor-inhibited key recorder, modifier-release waiting with
focus cancellation, serialized paste dispatch and balanced key cleanup. The
existing native Hyprland clipboard path remains the delivery mechanism.

The development trial checks both the model and macro runner, regenerates
bindings using its exact installed command, and records both installed commands.
The packaged session entry loads user macros after personal bindings.

The clipboard remains the macro text. There is no unverified claim of universal
paste acceptance; layer-shell targets, physical key behavior and application
compatibility require live acceptance. See `commands/tam-macro/README.md`.

## Verification

- 20 macro tests passed, including generated Lua execution, punctuation,
  Backspace, aliases, held modifiers, focus changes, save failure recovery,
  stale writers and injection error cleanup.
- 49 keybinding model/explorer tests passed.
- Invisible Wayland QML proof saved a Backspace macro through the real backend
  into temporary configuration; no reload or keyboard input.
- 5 packaged session-default tests passed.
- Physical key sequencing and text insertion confirmed below.

## Development-trial observations

A build with the same source as `1a1030cdcc2320390c0dcc2248cdfba7a11fe06e` was installed through the existing explorer trial before the Develop history rewrite. Hyprland configuration
errors were empty. Live Meta+Alt+slash had one macro binding and no monitor
scaling binding. Fred supplied physical Backspace and slash chords to wev:
Backspace was released 656 ms before the modifiers; the slash macro emitted
one Ctrl+V down/up pair only after both Meta and Alt were released. No Meta or
Alt modifier leaked into that pair. Fred subsequently confirmed: “Text insertion works”.

A follow-up carries the triggering window address into the runner, closing the
focus-change gap between compositor dispatch and process startup. Save rollback
also removes partially installed new bindings before reloading the prior file.

The installed development trial used the source represented after the rewrite by `139b060a717573fb2740c0f5e3b5deb599a6aeff`; it was built from the original commit, not that replacement. Its live bindings included one
BackSpace macro and one slash macro, both on Meta+Alt with release handling;
Hyprland reports no configuration errors. No packaged Test/Run stage moved.
The confirmation establishes the exercised text field, not every application
or layer-shell surface.

## Completion handoff

Fred requested: “Write this up as a plan and handoff that another agent can complete.”
The [completion plan](https://github.com/greenermoose/tamlinux/blob/00d7492be6fc97129413afa601d88c5d4f8cebff/docs/plans/text-macros-and-meta.md) specifies remaining
surface/timing compatibility, prefix migration, Meta naming, package lifecycle
and acceptance. It marks earlier Meta+Alt default assignments superseded and
keeps physical evidence separate from unverified application classes. This
follow-up changes documentation only.

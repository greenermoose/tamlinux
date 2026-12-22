# P40 — Define a keyboard action once and find it several ways

**Status** — Planned, 2026-12-21. No release assigned. The first
step fixes the current session independently of the proposed format and UI.

## Goal

Change a signature once. Get the same text by holding `Meta+Alt+m`, building
that chord one key at a time, searching for “Signature”, choosing a short
sequence or typing `:sig` followed by Space in an editor. Find out why a
shortcut is unavailable without inspecting generated Lua.

A **chord** means simultaneous keys, even when the **composer** builds it
one key at a time. A **sequence** uses ordered steps. **Compose** converts
symbols or dead keys to text. A **macro** inserts named text. A chord can
invoke a macro, a desktop action or an application command.

## One definition, several views

Today the composer lists Lua bindings, including generated macro bindings.
The explorer also reads `macros.json`. The [Compose table](P37-keyboard-composition.md)
is already shared. Keep that table and the applications' command definitions
at their owners. Give them a common representation in libtam so a single
validator can produce matching dispatch tables and a searchable catalog.

Example after migration, shown as data rather than a proposed file syntax.

| Field | Example |
| --- | --- |
| Stable ID and title | `signature`, Signature |
| Scope | Non-sensitive editor |
| Triggers | `Meta+Alt+m`, Sequences → m → s, whole token `:sig` + Space |
| Action | Insert the literal UTF-8 text “Best wishes, Sam” |

Search uses the title, ID and triggers. Renaming the title keeps the ID.
One entry has one action and zero or more triggers. Distinguish physical
key positions from layout symbols and typed text. Compose resolves symbols.
An application binding resolves a command in that application's context.
Do not turn application records into global grabs.

| Owner | What it receives and does |
| --- | --- |
| tam-idol P05 and libtam P03 | Specify the vocabulary and shared fixtures. Normalize keys, check conflicts and compile deterministic views without a display. |
| tam-pane P09 | Match desktop chords and explicit sequences, show next keys and route one request by ID. Keep ordinary forwarding, grabs, lock, emergency and VT handling independent of the input method. |
| tam-twig P13 | Manage saves, migration and session reload. The native input method owns Compose, abbreviations, template fields, preedit and commit for an active editor. |
| tam-keys P02/P03 | Show the same actions, scope, conflicts and reachability as the composer. Edit through the same writer as the CLI. |
| tam-atom P09 and tam-last P08 | Consume a commit once. Keep local Compose with the engine off and follow [P39](P39-session-keyboard-layout.md) for layout changes. |
| tam-clam P07 and tam-clif P06 | Resolve actions locally at the prompt or in an application context. Preserve console keys and application guards. |
| Tam Guide, tam-alot P15 | Teach the gestures from tested defaults. Point to the local explorer for personal entries. |

## Dispatch and failure rules

- Resolve one owner per trigger and context. Check reserved keys, aliases,
  active desktop bindings, overlapping scopes, duplicates and ambiguous
  prefixes before activation. Name both sources and a possible fix.
  Expose existing overrides during migration. Never silently drop one.
- Send a text request with the active table generation and original focus
  identity to the selected native engine. Verify the same editor activation
  and input serial before commit. Reject stale requests, including a field
  change in the same window. Deliver a string once, without the clipboard.
  Discard pending state on focus, lock, layout, engine or generation change.
- No abbreviation watcher outside an eligible editor. Locked or sensitive
  contexts allow no expansion or fallback. With no text protocol, keep
  explicit legacy paste only for eligible focused targets, visibly marked
  as replacing the clipboard. A missing target, refusal, timeout or uncertain
  delivery cancels. Never retry a commit as a paste.
- Stage complete views under one generation. Validate and prepare active
  consumers before switching. Reject mixed generations during the switch.
  If a consumer fails, restore the last working set on disk and in memory.
  On restart load only a complete generation. With IBus, Fcitx5 or input
  disabled, desktop actions still work and unsupported text actions say why.
- Keep text literal. Templates allow only listed variables. Commands have a
  distinct label and a named handler or explicit argument vector. Imported
  commands stay disabled pending review. Never evaluate a user file as code
  or expose text bodies in desktop events, logs or published help.

## Work order and acceptance

Each step needs its own evidence. Keep the preceding path available until
the replacement passes. Assign versions at implementation.

1. **Repair the baseline.** Follow tam-twig P13 step 0 and tam-pane P09.
   Pair `compose:menu` with matching builds. Remove the Hyprland macro
   backend. Prove startup without a socket, live rollback, identical
   generated bindings and the P37 physical checks. Leave Escape and the
   clipboard behavior unchanged.
2. **Compare without dispatching.** Agree on the data contract. Import
   existing macros into a preview, compare normalized keys and effective
   actions, including release bindings and `code:N`. Reject bad inputs with
   no live changes. Compare the explorer, CLI and compositor on one fixture.
3. **Switch the writer and catalog together.** Preserve the CLI and
   stale-edit checks. Keep a read-only original and a tested reverse export
   for representable edits. Report any loss before rollback. Test failure
   at each reload boundary and rebuild identical views from source.
4. **Add discovery.** Offer a visible Sequences choice in the composer.
   Try unmodified Enter only at the untouched opener, currently inert.
   Keep `Caps, m` for regular Caps Lock, the mark shortcuts, menu filtering
   and `Ctrl+Esc`. No timeout. Show continuations, Backspace and a clear
   exit. Test every letter and both openers before choosing a default.
5. **Deliver strings.** Prove a multi-code-point emoji and a longer Compose
   sequence in Chromium, GTK, a Ta entry, a layer surface and tam-last with
   an editor running. Check clipboard preservation, engine switching and
   cancellation at every boundary. Retain the mark adapter until native,
   external and engine-off paths agree or have documented limits.
6. **Expand text.** Prove the signature example by every route. A typed
   abbreviation needs fresh surrounding text and safe deletion. Test
   word boundaries, Unicode, stale state and password fields. Complete a
   template with defaults, mirrored fields, choices and final cursor by
   keyboard. Verify prompt insertion on a VT and over SSH without Meta.
7. **Extend only after parity.** Consider visible one-shot layers, user
   Compose import/export, optional QuickPhrase or Espanso imports and shared
   packs separately. Require round trips and disable unsupported actions.
   Keep foreign formats out of the runtime.

## Dependencies and risks

Use the existing keymap, Compose, data and Wayland facilities. No new
daemon, global keystroke capture, input device access, mandatory external
engine or parser package. Replace the macro CLI's dynamic libxkbcommon
lookup after alias parity. Verify with the library unavailable, including
the Lua path. Track actual package savings under [P35](P35-dependency-shrink.md)
only after checking other consumers.

For every new trigger, add a positive fixture, a conflict and a cancellation
case, then compare catalog and dispatch. A new text entry should need only
data. Keep test evidence in the owning plan and record integrated pins and
remaining physical checks here.

## Open points

Review the first step independently. Before changing defaults, settle the
file syntax, sequence entry gesture, Escape behavior and UI name. Before
widening paste or enabling clipboard and selection variables, agree on how
to handle destinations whose sensitivity cannot be established.

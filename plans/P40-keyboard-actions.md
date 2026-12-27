# P40 — Define a keyboard action once and find it several ways

**Status** — In progress. KB01 to KB25 and KB28 are done on `dev` (2026-12-25).
KB26, KB27 and KB29 remain. Fred’s trials KT3, KT4 and KT5
passed (2026-12-25); KT1 is partial (composer menu deferred); KT6 is partial
(Ta passed; Chromium did not expand and Fred does not need it); KT2 passed
(2026-12-26).
Side work: no Tamlinux release waits for it.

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
is already shared. Actions move to one line-based file that every program
reads through libtam. There are no generated copies (D329).

Example after migration. tam-idol P05 owns the file syntax.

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
| tam-idol P05 | Specify the terms, file format, gestures and shared fixtures. |
| libtam P10 | Parse, check, write and look up actions without a display. Read our own keymaps. |
| tam-pane P09 | Match desktop chords and sequences, show next keys, run one action by ID and insert the text of a chosen macro. Keep grabs, lock, emergency and VT keys independent of actions and of the input method. |
| tam-twig P13 | Provide `tam-macro`, import and the session. `tam-input` owns Compose, abbreviations, template fields and preedit. |
| tam-keys P03 | Show the same actions, contexts, conflicts and reasons. Save through the libtam writer. |
| tam-atom P09 and tam-last P08 | Consume a commit once. Keep local Compose with the engine off and follow [P39](P39-session-keyboard-layout.md) for layout changes. |
| tam-clam P07 and tam-clif P06 | Resolve actions locally at the prompt or in an application context. Preserve console keys and guards. |
| tam-stem P02 and tam-bud P04 | Retire unused helpers and check the build order. |
| tam-alot P15 | Teach the gestures from tested defaults. Point to tam-keys for personal entries. |

## Dispatch and failure rules

- Resolve one owner per trigger and context. Check reserved keys, aliases,
  active desktop bindings, overlapping scopes, duplicates and ambiguous
  prefixes before activation. Name both sources and a possible fix.
  Expose existing overrides during migration. Never silently drop one.
- tam-pane inserts the text of a chosen macro into the focused editor
  (D329). It checks the window, editor, sensitivity and pending Compose
  state in the same step, so no focus token has to travel between programs.
  It never reads typed text. Deliver a string once, without the clipboard.
- Multiline text in a terminal is a paste, bracketed when the program asks.
- No abbreviation watcher outside an eligible editor. Locked or sensitive
  contexts allow no expansion or fallback. With no text protocol, keep
  explicit legacy paste only for eligible focused targets, visibly marked
  as replacing the clipboard. A missing target, refusal, timeout or uncertain
  delivery cancels. Never retry a commit as a paste.
- Each program keeps its last good file and reports a content hash, so a
  program running an older file is visible. A bad edit changes nothing. With
  IBus, Fcitx5 or input disabled, desktop actions and direct text still work,
  and unsupported actions say why.
- Keep text literal. Templates allow only listed variables. Commands have a
  distinct label and a named handler or explicit argument vector. Imported
  commands stay disabled pending review. Never evaluate a user file as code
  or expose text bodies in desktop events, logs or published help.

## Slice order

This is the only cross-repository list. It has no status column on purpose:
each slice's status is in its own plan, under the same KB number. KT rows
are Fred's trials, and their status is kept here.

### Milestone 1 — Repair today's keys

| Slice | Repository and plan | Version | Work | Needs |
| --- | --- | --- | --- | --- |
| KB01 | tam-twig `plans/P13-keyboard-input.md` | 0.4.44 | Use Menu as Compose everywhere | none |
| KB02 | tam-twig `plans/P13-keyboard-input.md` | 0.4.45 | Remove Hyprland from tam-macro | none |
| KB03 | tam-pane `plans/P09-composer.md` | 0.8.55 | Run the same macro by held, built and menu chord | none |

- **KT1**, Fred, partial 2026-12-25 on Tamlinux 0.8.11, after KB01, KB02,
  KB03. Typing é from Caps worked in Chromium, a Ta entry and tam-last;
  running a macro worked by held chord and built chord. Running a macro
  from the composer menu was hard to figure out and is deferred for now.

### Milestone 2 — Macros without the clipboard

| Slice | Repository and plan | Version | Work | Needs |
| --- | --- | --- | --- | --- |
| KB04 | tam-pane `plans/P09-composer.md` | 0.9.0 | Insert text into the focused editor | KB03 |
| KB05 | tam-last `plans/P08-keyboard-input.md` | 0.3.24 | Treat inserted multiline text as a paste | none |
| KB06 | tam-twig `plans/P13-keyboard-input.md` | 0.4.46 | Deliver macros without the clipboard | KB02, KB04, KB05 |

- **KT2**, Fred, done 2026-12-26 with `tam-pane` 0.9.3, after KB06. A macro
  typed into `tam-edit` and the clipboard kept its old text. A two-line macro
  at the `tam-clam` prompt inserted both lines and ran nothing.

### Milestone 3 — One definition

| Slice | Repository and plan | Version | Work | Needs |
| --- | --- | --- | --- | --- |
| KB07 | tam-idol `plans/P05-keyboard-actions.md` | 1.9.0 | Specify actions and their file format | none |
| KB08 | libtam `plans/P10-keyboard-actions.md` | 0.35.0 | Parse, check and write action files | KB07 |
| KB09 | tam-pane `plans/P09-composer.md` | 0.9.1 | Load action files and run by ID | KB04, KB08 |
| KB10 | tam-twig `plans/P13-keyboard-input.md` | 0.4.47 | Rewrite tam-macro in C and add import | KB06, KB08, KB09 |
| KB11 | tam-keys `plans/P03-app-keymaps-and-rebinding.md` | 0.3.0 | Search and edit actions in one place | KB08, KB10 |

- **KT3**, Fred, done 2026-12-25 with tam-keys 0.3.3, tam-atom 0.6.16,
  tam-pane 0.9.2 and tam-twig 0.4.50. Preview the import of your macros,
  accept it, and edit one signature in tam-keys.

### Milestone 4 — Discovery

| Slice | Repository and plan | Version | Work | Needs |
| --- | --- | --- | --- | --- |
| KB12 | tam-idol `plans/P05-keyboard-actions.md` | 1.10.0 | Specify sequences and cancelling | KB07 |
| KB13 | tam-pane `plans/P09-composer.md` | 0.9.2 | Show and run sequences in the composer | KB09, KB12 |
| KB14 | tam-keys `plans/P03-app-keymaps-and-rebinding.md` | 0.3.1 | Preview the composer live | KB11, KB13 |
| KB15 | tam-clam `plans/P07-prompt-actions.md` | 0.5.0 | Search and insert actions at the prompt | KB08, KB12 |

- **KT4**, Fred, done 2026-12-25, after KB13, KB14, KB15. A sequence
  worked in tam-pane 0.9.2. Fred kept Enter and Escape, which "feel
  right", and the name tam-keys (tam-idol 1.10.1). Use sequences one-handed.
  Decide Enter to open, Escape to cancel, and the name tam-keys. An agent
  then records your choice as tam-idol 1.10.1.

### Milestone 5 — Layouts and longer Compose results

| Slice | Repository and plan | Version | Work | Needs |
| --- | --- | --- | --- | --- |
| KB16 | libtam `plans/P10-keyboard-actions.md` | 0.34.0 | Read back the keymaps we write | none |
| KB17 | libtam `plans/P10-keyboard-actions.md` | 0.38.0 | Let Compose produce whole strings | KB08 |
| KB18 | tam-atom `plans/P09-one-stack.md` | 0.6.11 | Follow the session keyboard layout | KB16 |
| KB19 | tam-last `plans/P08-keyboard-input.md` | 0.3.26 | Follow the session keyboard layout | KB16 |
| KB20 | tam-twig `plans/P13-keyboard-input.md` | 0.4.48 | Follow layout changes and show pending keys | KB01, KB16, KB17 |

- **KT5**, Fred, done 2026-12-25 on Tamlinux 0.8.11 (`libtam` 0.43.4,
  `tam-atom` 0.6.20, `tam-last` 0.3.27, `tam-twig` 0.4.50, `tam-pane` 0.9.2),
  after KB18, KB19, KB20. Switched between `us` and `de` while typing in
  `tam-last`, a Ta window and Chromium; `tam-input` stayed running across
  live keymap reloads. Alt+Shift closes the Caps composer, which Fred accepted.

### Milestone 6 — Typed text

| Slice | Repository and plan | Version | Work | Needs |
| --- | --- | --- | --- | --- |
| KB21 | libtam `plans/P10-keyboard-actions.md` | 0.39.0 | Match typed tokens and expand templates | KB08 |
| KB22 | tam-twig `plans/P13-keyboard-input.md` | 0.4.49 | Expand typed abbreviations | KB10, KB20, KB21 |
| KB23 | tam-twig `plans/P13-keyboard-input.md` | 0.4.50 | Fill in template fields | KB22 |

- **KT6**, Fred, partial 2026-12-25 on Tamlinux 0.8.11 (`libtam` 0.43.4,
  `tam-twig` 0.4.50, `tam-atom` 0.6.20), after KB22, KB23. Expanding `:sig`
  and filling in a `:note` template (defaults, mirror, Tab, choice cycling,
  Enter and Escape) passed in a Ta text entry. Neither expanded in Chromium
  (even with `--enable-wayland-ime --wayland-text-input-version=3`), which
  Fred deferred as unneeded while macro keybindings work.

### Milestone 7 — Applications and teaching

| Slice | Repository and plan | Version | Work | Needs |
| --- | --- | --- | --- | --- |
| KB24 | tam-keys `plans/P03-app-keymaps-and-rebinding.md` | 0.3.2 | Browse application keys | KB14 |
| KB25 | tam-keys `plans/P03-app-keymaps-and-rebinding.md` | 0.3.3 | Change key bindings | KB24 |
| KB26 | tam-clif `plans/P06-async-and-commands.md` | 0.6.1 | Use the shared binding format | KB08, and this repo's own 0.6.0 |
| KB27 | tam-stem `plans/P02-keyboard-helpers.md` | 0.3.27 | Retire or keep the XCompose helper | KB20 |
| KB28 | tam-bud `plans/P04-keyboard-builds.md` | 0.109.4 | Check the keyboard libraries in builds | KB10, KB20 |
| KB29 | tam-alot `plans/P15-accessibility-input-locale.md` | set when it lands | Teach the keyboard lesson | KB13, KB15, KB22, KT4 |
| KB30 | tam-balm `plans/P05-macros.md` | 0.4.4 | Type text macros on the text console | KB08 |

KB27 and KB29 can start at once. KB26 waits for tam-clif's own 0.6.0. A trial
does not hold back later agent slices, except that KB29 waits for KT4.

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

## Decisions

- 2026-12-21, Fred (D329): tam-pane inserts the text of a chosen macro, all
  programs read one line-based file, and the slices follow the order above.
- 2026-12-25, Fred (KT4): Enter opens sequences, Escape cancels one, and
  `tam-keys` keeps its name.

## Open points

- Before templates read the clipboard or selection, agree on destinations
  whose sensitivity cannot be known.

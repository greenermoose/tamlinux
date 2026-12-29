# P42 — The workshop: try designs before choosing one

**Status** — In progress, for Tamlinux 0.9.2. WS01, WS02 and WS07
are done, and WS03, which completes the part for 0.9.2. WS11, three dock
designs, is done too. Next: WS06, Fred's trial, now with those designs. WS08 can be done by an agent meanwhile. WS08 to WS10 go in a later version.

**The workshop itself comes first** (Fred, 2026-12-27): "first let's get the
mechanics of the workshop itself ironed out, then I'll use the workshop to
explore design ideas for the dock bar." On 2026-12-28 he asked for three
dock designs (WS11). Do not add others until he asks.

## Goal

An agent shows Fred several designs of the same thing. Fred uses each one,
with the mouse and the keyboard, and chooses before anyone builds the final
one. There are graphical workshops for the desktop and text workshops for
`tam-balm`.

## Do the next work slice

"Do the next work slice of the workshop project" means the first slice
below that is ready. One prompt, one slice.

1. A slice is ready when its Status is `todo`, its Who is `agent`, and every
   slice in its Needs is `done`. Skip one whose repositories another session
   has claimed (`tam-work status`), and say so.
2. Read the whole slice, Decided, and Facts that save time. Read the
   component plan it names. Check `git log` and `VERSION` there first: this
   file can lag.
3. Claim only the paths you will change, in each repository, with
   `tam-work begin`. Claim this file only while you edit it.
4. Bump `VERSION` in each repository whose code you change. Take the next
   free number; the numbers below are only what happened.
5. Every Check must pass and every Done when must be true. Otherwise leave
   the status `todo`, add a line that says what is missing, and report it.
6. Record: here, Status `done YYYY-MM-DD, <repository> <version>` and the
   Next line at the top. In each repository, its plan's status line, ROADMAP,
   one `work/W<n>` record and `work/WHATNOW`. Commit on `dev` and push only
   `dev`.
7. Install the result for Fred's trial (see Trying it), clean up, and stop.
   Tell Fred what changed, what to try, and which slice is next.

When the next slice is Fred's, do not do it for him. Say what to try, and do
a later slice only if it is ready.

If a slice is too big for one session, split it here (WS04a, WS04b), finish
the first part, and stop.

## Decided

Fred decided these on 2026-12-27.

- The code is public, in `tam-stem` and `tam-twig`. Text workshops need only
  `tam-stem`. No workshop code goes in a private repository.
- Each display has a role, and Fred can change it. By default the control
  panel is on the left, the showcase in the middle, prompting on the right.
- The first designs are about the graphical dock. Today and the three of
  WS11 exist. Islands and Named are ideas until he asks.
- The dock Fred uses every day is never touched. A design that needs new
  code uses a second build.
- Workshops written for one question stay in
  `~/.local/share/tamlinux/workshops`. Only finished examples ship.
- Choosing a design saves the choice and the notes. Building it for real is
  separate work that Fred asks for.

## Where things are

    this file                       the order of work, and what is done
    tam-stem plans/P06-workshop.md  the panel, the format, text showcases
    tam-twig plans/P17-workshop.md  the graphical showcase and dock designs
    tam-stem src/commands/tam-workshop/          the control panel (C)
    tam-stem src/share/workshops/README          how to write a workshop
    tam-stem src/share/workshops/README-text     what a text design may hold,
                                                 beside the status-line sample
    tam-twig src/commands/tam-workshop-showcase/ the showcase (Lua)
    tam-twig workshops/                          the dock workshop, and
                                                 README-graphical
    tam-twig src/designs, src/dock-designs.h     designs that need code

## Slices

### WS01 — The control panel, display roles and the format

- **Status:** done 2026-12-27, tam-stem 0.3.28
- **Who:** agent
- **Needs:** nothing

### WS02 — The graphical showcase, with Today and Quiet

- **Status:** done 2026-12-27, tam-twig 0.4.68
- **Who:** agent
- **Needs:** WS01

Fred opened it the same day: "Good first work slice." He has given no
opinion yet on the two designs.

### WS03 — `Meta` keys and `Meta`+drag in the showcase

- **Status:** done 2026-12-28, tam-pane 0.9.20 and tam-twig 0.4.72
- **Who:** agent
- **Needs:** WS02
- **Repositories:** tam-pane, then tam-twig

**Goal.** In the showcase, `Meta` does what it does on the real desktop.
Now the real `tam-pane` takes those keys first, so `Meta+Q` closes the whole
showcase, and `Alt` stands in for `Meta`.

**Design.** The second `tam-pane` asks the first for the keys with
`zwp_keyboard_shortcuts_inhibit_manager_v1`, for its own window, while it
runs nested. The first already honors that for keys: see
`tp_native_shortcuts_inhibited()` in `src/native_scene.c`, used by
`src/input/keyboard.c`. Two things are missing.

- The asking side, in `src/backend/nested_wire.c` and `nested_seat.c`. The
  protocol table is `tam_wire_shortcuts_inhibit_protocol.h` in libtam-wire.
  Without that protocol in the outer desktop, carry on as today.
- Mouse bindings. `src/input/pointer.c` calls `tp_bindings_handle_mouse()`
  for buttons and for the wheel without asking whether shortcuts are
  inhibited. Skip it only when the pointer is over the window that asked.
  `Meta`+drag on any other window must still work.

The way out must always work: `Ctrl+Alt+F1` to `F12`, the emergency quit, and
moving the pointer to another display. Test that focus leaves with the
pointer, and that a lock is never affected.

In tam-twig, then remove the `Alt` stand-in from
`workshops/support/pane.lua`, and `Alt` from `workshops/README-graphical`,
`workshops/dock/workshop.json` and the `try` lines.

**Checks.** `make test` in both. New tests in tam-pane: a nested window gets
`Meta+Q` and `Meta`+drag while focused, and the outer one gets them when
another window is focused.

**Done when.** In a tam-pane inside a tam-pane, `Meta+2` and `Meta`+drag act
on the inner one, by automated test.

**Fred.** Mouse drags need the new `tam-pane` as his real desktop, so he
installs it and restarts the desktop. Say so in the report.

### WS04 — The Islands design

- **Status:** idea, waits for Fred to ask for it
- **Who:** agent, on Fred's request
- **Needs:** WS06
- **Repositories:** tam-twig

**Goal.** The dock as three separate rounded groups, with the backdrop
showing between them: Go and workspaces, the clock, and status items.

**Design.** Add it to `src/designs` as `TAM_DOCK_DESIGN=islands`.
Follow Essentials there, and keep the hooks in `src/main.c` as small as they are.
The bar's window becomes transparent and each group gets a background of its
own. The showcase draws no backdrop yet, so Islands would show black gaps.
Find out how the real desktop draws the backdrop, and give the showcase
one.

**Checks.** `make test`. `tests/workshop-headless.lua` also shows this
design. Look at a picture of it at 2048x1152 and at 1280x720.

**Done when.** `tam-workshop` lists Islands, its panels open
from the right group, and `build/tam-dock` contains no `TAM_DOCK_DESIGN`.

### WS05 — The Named design

- **Status:** idea, waits for Fred to ask for it
- **Who:** agent, on Fred's request
- **Needs:** WS06
- **Repositories:** tam-twig

**Goal.** Fewer dock items, each with a short word beside its icon, such as
the network's name or the volume.

**Design.** As WS04, `TAM_DOCK_DESIGN=named`. Everything without a place on
the dock is still in one list, as in Essentials. The dock (WS11) already
shows words. Words must not make the items
move about when they change: give each one a steady width.

**Checks and Done when.** As WS04, whose notes on the code apply to any
design that Fred asks for.

### WS06 — Fred tries how the workshop works

- **Status:** todo
- **Who:** Fred
- **Needs:** WS03

Fred runs `tam-workshop` and judges the workshop, not the designs. He can say
what bothers him at any time before this too. Worth trying:

- starting it, and quitting it with `q` and by closing the panel
- Next, Back, Reset, Choose and Note, by mouse and by keyboard
- giving the displays other roles on the Displays page
- `Meta` keys and `Meta`+drag in the showcase, and getting out of it
- pointing at and clicking the System item in each design, and the arrow
  keys and Enter inside it, which no agent can test

Write what he reports here. Add each problem as a WS slice of its own, or
fix it in this one if it is small. When he is content, he asks for the dock
designs he wants.

### WS07 — The text showcase

- **Status:** done 2026-12-27, tam-stem 0.3.29
- **Who:** agent
- **Needs:** WS01
- **Repositories:** tam-stem

**Goal.** A workshop with `"kind": "text"` shows a full-screen text design
with real programs inside. It works with `tam-twig` absent.

**Design.** A program in tam-stem that draws a dock line, menus and panes
with libtam-tui, and runs programs in the panes with libtam-vte. A design is
data: where the lines and panes are, what the lines hold, which programs
run. Like the graphical showcase it has a private home and sample files, and
commands that would change the computer only say so. Share that code only if
tam-stem can own it.

Until WS08, the panel and the showcase cannot have a display each on a text
console. The panel shows the design in its own terminal, and one key brings
the panel back. Say on the screen which key. Now the panel answers "This
tam-workshop cannot show text designs yet" (`panel.c`).

Ship one sample workshop in tam-stem, with two designs of the `tam-balm`
status line. Write down in tam-stem P06 what a text design may hold.

**Checks.** `make test`. New tests in a pseudo-terminal at 80x25 and larger,
with `tam-workshop-showcase` absent from `PATH`.

**Done when.** On a plain text terminal, both sample designs can be shown,
used, compared and chosen.

**What it became.** `tam-workshop show FOLDER` shows a design in the terminal
it runs in, until F12, and the control panel runs that. It is tested in
pseudo-terminals. Fred has not tried it, and no real console has been used.

### WS08 — Displays for the text workshop in `tam-balm`

- **Status:** todo
- **Who:** agent
- **Needs:** WS07
- **Repositories:** tam-balm, then tam-stem

**Goal.** On the text console the panel and the showcase each get their own
display, as on the desktop.

**Design.** `tam-balm` listens on a private socket, `TAM_BALM_SOCKET`
(`src/handoff.c`). Add requests to list the displays from left to right,
start a program on a named display, move it, and stop it. While the showcase
runs, its display gives up the status line, and most `Meta` keys go to the
showcase. `Meta+,`, `Meta+.` and VT switches always stay with `tam-balm`,
so there is always a way out. When the program ends, however it ends, the
display goes back to what it showed. `tam-workshop` then uses these where it
now uses `tam-workshop-showcase`. The program to start is `tam-workshop show
FOLDER`, which ends with F12 or SIGTERM and then leaves nothing running. The
private home is the panel's: it passes it on in `TAM_WORKSHOP_HOME`.

**Checks.** `make test` in both, and `tests/vm.lua` in tam-balm with more
than one display.

**Done when.** In the virtual machine, the panel changes the design on
another display, and killing the showcase gives that display back.

### WS09 — Fred tries a text workshop

- **Status:** todo
- **Who:** Fred
- **Needs:** WS08

Once, on the text console of a computer with three displays. He types only
`tam-workshop`.

### WS10 — Finish the workshop

- **Status:** todo
- **Who:** agent
- **Needs:** WS06, WS09
- **Repositories:** tam-stem, tam-twig, tamlinux

This does not wait for more dock designs. Fix what Fred reported. Read both guides as an agent that has never seen a
workshop: write a small one by following them, and correct what was missing.
Check that every changed repository is recorded, at the revision that has
the work, for the Tamlinux version that takes it. Close P06, P17 and this plan. Packaging, Test and Run
wait for Fred's word.

### WS11 — Three dock designs

- **Status:** done 2026-12-28, tam-twig 0.4.86
- **Who:** agent, on Fred's request
- **Needs:** WS02
- **Repositories:** tam-twig

Essentials, Glance and Windows. Each always shows Go, the workspaces, the
date and time, the Tamlinux version and one System item, which opens the
network, Bluetooth, sound, keyboard and display controls. What differs is in
tam-twig `plans/P17-workshop.md`. They replace Quiet. Fred tries them in
`tam-workshop` and chooses one. Building it into the real dock is separate
work.

Fred likes Glance best (2026-12-28). At his request it now ends with the
version, which opens the components and their release notes, and a gear for
the controls (tam-twig 0.4.89). On his word it is the dock itself since
tam-twig 0.4.93, so the workshop shows Today, Essentials and Windows. He
has not tried that yet.

## Trying it

`tam-workshop` starts it. On `bosgame` a development copy is in `~/.local`.

- tam-stem: `make -C src/commands/tam-workshop install PREFIX=$HOME/.local`
- tam-twig: `make _all`, then `make _install-workshops PREFIX=$HOME/.local`,
  then `make -C src/commands/tam-workshop-showcase install
  PREFIX=$HOME/.local`. Do not run tam-twig's `make install` for this: it
  replaces the dock.

Never open the panel or the showcase on Fred's real desktop yourself. They
take the keyboard. He does that. Test with invisible displays.

Do not replace the copy in `~/.local` while a workshop is running
(`pgrep -f tam-workshop`).

## Facts that save time

- **Libraries.** Both repositories need libtam 0.51.0 or newer. On `bosgame`
  0.51.1 is in `~/.local`.
- **A known failure.** On a computer with Tamlinux 0.9.1 installed,
  tam-twig's `make test` fails "without tam-lets the bar has no item" and
  stops there. Run `make test-session` as well for the rest.
- **Tests in tam-stem** are in `src/commands/tam-workshop/tests`; `make -C
  src/commands/tam-workshop check` runs only them.
- **What `make test` covers.** In tam-stem it tests the last commit, not the
  files in the folder. Commit first, then trust it.
- **Testing without a display.** `D.headless()` in tam-twig
  `tests/dock-test.lua` starts a tam-pane with invisible displays.
  `tests/workshop-headless.lua` shows the showcase inside it. These need to
  run outside an agent's sandbox.
- **Pictures.** Only programs that tam-pane itself starts may take one. Run
  `tam-pane msg -S SOCKET dispatch capture grim FILE` on the socket of the
  desktop inside the showcase (the second line of its `session` file). A
  picture of the outer desktop is sometimes black.
- **Clicks and keys.** Nothing can click or type inside a headless tam-pane.
  Open panels with `tam-dock shell toggle ID`, choose in a design's System
  panel with `tam-dock shell designPick NAME`, and leave the rest to Fred.
- **`tam-pane msg subscribe`** does not say when it is ready. Read the
  socket, as `window_events()` in the showcase does.
- **While it runs**, `$XDG_RUNTIME_DIR/tam-workshop` holds `pane.log`,
  `dock.log` and everything the showcase was started with.

## Limits

- The graphical showcase copies each picture through memory, so do not judge
  smoothness in it.
- It is one display. Set and Mirror modes cannot be tried in it.
- 0.9.2 waits for WS03 and not for WS08 to WS10. Mail is in 0.9.3.

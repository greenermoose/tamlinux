# Repo map: where the code lives and what it builds on

The 25 repositories pinned in `components.lock`, grouped by layer, with the build-time links between them. Every pinned component is developed
in its own same-named repository at `github.com/greenermoose/<name>`,
so a node name is both the component and the repo. Drawn on 2026-12-21
from each clone's `Makefile` and `README`, with tam-balm and tam-lets
added on 2026-12-27; the link arrows are only the
ones those Makefiles state. For which processes start and talk to each
other, see [runtime-map.md](runtime-map.md).

Arrows read "builds on". Dashed arrows are optional: the build uses the
target when it is installed and works without it.

```mermaid
flowchart BT
    classDef future stroke-dasharray: 5 5;

    lock["tamlinux: components.lock<br/>25 pinned commits"]

    subgraph foundation["Foundation libraries"]
        libtam["libtam<br/>C foundation: D-Bus, keymap,<br/>KMS, session, Wayland wire"]
        atom["tam-atom<br/>widget toolkit"]
        moon["tam-moon<br/>JIT and FFI for Lua 5.5"]
    end

    subgraph desktop["Desktop and session"]
        pane["tam-pane<br/>compositor"]
        twig["tam-twig<br/>graphical session, tam-dock"]
        stem["tam-stem<br/>workstation commands, tam-desktop"]
        hide["tam-hide<br/>locker and tam-hided"]
        ring["tam-ring<br/>tam-ring, tam-ring-polkit"]
        keys["tam-keys<br/>keybinding explorer"]
        balm["tam-balm<br/>text console"]
        lets["tam-lets<br/>dock applets"]
        glot["tam-glot<br/>document converter"]
        taos["tam-taos<br/>PDF viewer"]
    end

    subgraph gui["Graphical programs"]
        last["tam-last<br/>terminal"]
        math["tam-math<br/>calculator"]
    end

    subgraph tui["Terminal programs"]
        clam["tam-clam<br/>shell"]
        edit["tam-edit<br/>editor"]
        view["tam-view<br/>viewer"]
        file["tam-file<br/>directory browser"]
        grid["tam-grid<br/>spreadsheet"]
        knox["tam-knox<br/>Git workbench"]
        clif["tam-clif<br/>mail client"]
        dump["tam-dump<br/>ELF and core inspector"]
    end

    subgraph delivery["Delivery and Guide"]
        bud["tam-bud<br/>tam command, Guide Vol. 0, Grow"]
        alot["tam-alot<br/>Guide Vol. 1, tldr pages"]
    end

    atom -->|builds on| libtam
    pane -->|builds on| libtam
    twig -->|builds on| libtam
    twig -->|builds on| atom
    stem -->|builds on| libtam
    hide -->|builds on| libtam
    ring -->|builds on| libtam
    ring -->|tam-ring-polkit builds on| atom
    keys -->|builds on| libtam
    keys -->|builds on| atom
    balm -->|builds on| libtam
    lets -->|builds on| libtam
    lets -->|builds on| atom
    glot -->|builds on| libtam
    taos -->|builds on| libtam
    taos -->|builds on| atom
    last -->|builds on| libtam
    math -->|builds on| libtam
    math -->|builds on| atom
    tui -->|each builds on| libtam
    bud -.->|full build links| libtam
    bud -.->|corpus build runs faster on| moon
    alot -->|corpus built by| bud
    lock -->|pins every repo in| foundation
    lock -->|pins every repo in| desktop
    lock -->|pins every repo in| gui
    lock -->|pins every repo in| tui
    lock -->|pins every repo in| delivery
```

Outside dependencies that shape the picture, from the same Makefiles:
tam-pane links EGL, GLES2, libinput and wayland-server and carries its
own vendored Lua 5.5 for its configuration; libtam links dbus-1 and,
when present, libsystemd and wayland; tam-twig adds GIO for the
desktop-app catalog; tam-hide adds libargon2, PAM and libsystemd. The
full per-rootstock list is `dependencies.json`.

## Component record

| # | Repo | Layer | What it is | Installs | Builds on (Tamlinux) |
|---|---|---|---|---|---|
| 1 | libtam | foundation | C foundation library for packages, daemons and utilities | libtam plus libtam-actions, -dbus, -display, -display-session, -keymap, -kms, -portal, -render, -session, -vte, -wire; Lua modules | none |
| 2 | tam-moon | foundation | x86-64 JIT and FFI for Lua 5.5.1; runs the same scripts as `lua` | tam-moon | none |
| 3 | tam-bud | delivery | tam command, Guide Volume 0, Grow scion engine | tam, Guide | libtam (static bootstrap without it); tam-moon optional |
| 4 | tam-alot | delivery | Guide Volume 1 and curated tldr pages | corpus, built through tam-bud | tam-bud; tam-moon optional |
| 5 | tam-stem | desktop | workstation commands, themes, text-console entry | tam-desktop, tam-* commands | libtam |
| 6 | tam-edit | terminal | text editor in C11 | tam-edit | libtam |
| 7 | tam-grid | terminal | spreadsheet with formulas and recalculation | tam-grid | libtam |
| 8 | tam-last | graphical | Wayland terminal emulator, own rasterizer | tam-last | libtam |
| 9 | tam-clam | terminal | interactive POSIX shell | tam-clam | libtam |
| 10 | tam-pane | desktop | Wayland compositor and window manager, no wlroots | tam-pane | libtam |
| 11 | tam-view | terminal | file viewer | tam-view | libtam |
| 12 | tam-knox | terminal | multi-repository Git workbench | tam-knox | libtam |
| 13 | tam-hide | desktop | session locker and privileged lock daemon | tam-hide, tam-hided, tam-hidectl | libtam |
| 14 | tam-keys | desktop | keybinding explorer and text macros (Meta+K) | tam-keys | libtam, tam-atom |
| 15 | tam-atom | foundation | widget toolkit in C17, EFL-like | libatom | libtam |
| 16 | tam-clif | terminal | mail client (MUA) in C17 | tam-clif | libtam |
| 17 | tam-twig | desktop | graphical session (D303): launcher, dock, menus, portal, user units | tam-pane-session, tam-dock, xdg-desktop-portal-tamlinux, tam-input | libtam, tam-atom |
| 18 | tam-dump | terminal | binary, ELF and core dump inspector | tam-dump | libtam |
| 19 | tam-file | terminal | directory browser | tam-file | libtam |
| 20 | tam-ring | desktop | authorization: OAuth token CLI and polkit agent | tam-ring, tam-ring-polkit | libtam, tam-atom |
| 21 | tam-math | graphical | calculator (Meta+M) | tam-math | libtam, tam-atom |
| 22 | tam-balm | desktop | full-screen text console that draws on the display itself, without a graphical desktop | tam-balm | libtam |
| 23 | tam-lets | desktop | the applets in the dock's bar, each in a process of its own | tam-lets | libtam, tam-atom |
| 24 | tam-glot | desktop | converts documents to text, Markdown, HTML, CSS or PDF | tam-glot | libtam |
| 25 | tam-taos | graphical | PDF viewer and editor | tam-taos | libtam, tam-atom |

## Related repositories that are not pinned

- **tam-idol**: the repository standard every README cites ("Follows
  the tam-idol 1.8.1 standard"). No program in it.
- **tam-zest**: runs Tamlinux in a web browser, from a web server on the
  visitor's own computer, so people can try it on Windows and macOS
  (D347); not pinned in `components.lock`.
- **tam-dock** is a program, not a repository. It is built from
  tam-twig, which took the graphical session from tam-stem in D303.

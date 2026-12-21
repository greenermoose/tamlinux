# Tamlinux repo map

Draft for `arch/repo-map.md`, 2026-12-21. Source: public
`greenermoose/tamlinux` branch `main` (`components.lock`, README,
ROADMAP.md, `arch/*.md`, `dependencies.json`, `rootstocks.json`), the
public `greenermoose` repository list (55 repos, checked 2026-12-21),
and roles Fred stated in conversation.

Reading the diagram:

- Every locked component is developed in its own same-named repository.
  All 21 were verified public at `github.com/greenermoose/<name>` on
  2026-12-21 (default branch `dev`, except libtam and tam-clam on
  `main`). The node label is therefore both component and repo.
- Solid = exists today. Dashed = planned/future. Grey dotted =
  superseded.
- Every arrow is labelled with the relationship. Grouping boxes are
  layers, not repos, in this diagram; the table below is the
  component-to-repo record.

```mermaid
flowchart LR
    classDef future stroke-dasharray: 5 5;
    classDef dead stroke-dasharray: 2 4, color: #888;

    subgraph explainer["repo: tamlinux (explainer, pins only)"]
        lock["components.lock<br/>21 pinned commits"]
    end

    subgraph foundation["Foundation"]
        libtam["libtam<br/>shared library, native D-Bus"]
        tam_atom["tam-atom<br/>Ta framework"]
        tam_moon["tam-moon<br/>JIT and FFI for Lua 5.5"]
    end

    subgraph desktop["Desktop and session"]
        tam_pane["tam-pane<br/>Wayland compositor"]
        tam_twig["tam-twig<br/>dock, clipboard, session"]
        tam_stem["tam-stem<br/>commands, console entry"]
        tam_hide["tam-hide<br/>lock and idle"]
        tam_keys["tam-keys<br/>keybinding explorer"]
        tam_ring["tam-ring<br/>polkit auth agent"]
    end

    subgraph apps["Daily programs"]
        tam_last["tam-last<br/>terminal"]
        tam_clam["tam-clam<br/>shell"]
        tam_edit["tam-edit<br/>text editor"]
        tam_view["tam-view<br/>text viewer"]
        tam_file["tam-file<br/>directory browser"]
        tam_grid["tam-grid<br/>text spreadsheet"]
        tam_math["tam-math<br/>calculator"]
        tam_knox["tam-knox<br/>multi-repo Git workbench"]
        tam_clif["tam-clif<br/>terminal email client"]
        tam_dump["tam-dump<br/>binary/ELF/core inspector"]
    end

    subgraph delivery["Delivery and knowledge"]
        tam_bud["tam-bud<br/>Grow assembler/installer"]
        tam_alot["tam-alot<br/>knowledge corpus"]
    end

    tam_dock["tam-dock<br/>superseded, not locked"]:::dead
    cultivar["installed cultivar<br/>Bear Swamp 0.8 on Arch"]

    lock -->|pins| foundation
    lock -->|pins| desktop
    lock -->|pins| apps
    lock -->|pins| delivery

    tam_bud -->|assembles pinned sources| cultivar
    tam_stem -->|commands and session assets| tam_twig
    tam_twig -->|graphical session starts| tam_pane
    tam_hide -->|lock/idle wired onto| tam_pane
    tam_pane -->|runs on| libtam
    libtam -->|supplies native D-Bus| tam_ring
    tam_atom -->|secret input for| tam_ring
    tam_twig -.->|replaces| tam_dock
```

## Existing and future around the locked 21

```mermaid
flowchart LR
    classDef future stroke-dasharray: 5 5;

    arch["Arch rootstock<br/>arch-systemd, supported"]
    cultivar["Tamlinux cultivar"]
    zest["tam-zest<br/>try-it apps, trial, not locked"]
    gitlab["GitLab<br/>all repos move, PH06 planned"]:::future
    void["Void rootstock<br/>void-runit, planned"]:::future
    alpine["Alpine rootstock<br/>alpine-openrc, planned"]:::future
    aur["AUR distribution<br/>1.0 planned"]:::future
    site["tamlinux.org<br/>GitLab Pages, planned"]:::future

    arch -->|rootstock for| cultivar
    zest -->|Windows/macOS trial of| cultivar
    cultivar -.->|repos move to| gitlab
    gitlab -.->|publishes| site
    void -.->|future rootstock for| cultivar
    alpine -.->|future rootstock for| cultivar
    cultivar -.->|distributed via| aur
```

## Component to repo record

| # | Component | Repository | Role | Status / note | Source |
|---|---|---|---|---|---|
| 1 | libtam | libtam (verified public) | Shared library; native D-Bus, wrapped tables | Locked; tam-pane runs on it | Repo docs |
| 2 | tam-moon | tam-moon (verified public, dev) | JIT and FFI for Lua 5.5, for Tamlinux scripts | Locked; in Test 0.8.6 | Repo description/README |
| 3 | tam-bud | tam-bud (verified public) | Grow engine: assembles/installs pinned sources, stages components, installs Guide corpus | Locked; active | Repo docs |
| 4 | tam-alot | tam-alot (verified public) | Knowledge corpus / Tam Guide content | Locked; corpus v0.169.4 seen 2026-12-21 | Fred + repo |
| 5 | tam-stem | tam-stem (verified public) | Workstation commands, console entry, session assets, desktop test battery | Locked; active | Repo docs |
| 6 | tam-edit | tam-edit (verified public) | Text editor | Locked | README |
| 7 | tam-grid | tam-grid (verified public) | Text spreadsheet: true grid, formulas, recalculation | Locked | Fred |
| 8 | tam-last | tam-last (verified public) | Terminal emulator | Locked; shipped 0.7.x | README |
| 9 | tam-clam | tam-clam (verified public) | Interactive command shell | Locked; shipped 0.7.x | README |
| 10 | tam-pane | tam-pane (verified public) | Wayland compositor/window manager, own KMS/EGL/GLES2 backend, no wlroots | Locked; running | Repo docs |
| 11 | tam-view | tam-view (verified public) | Richer text file viewer, structured/hex in scope | Locked | Fred |
| 12 | tam-knox | tam-knox (verified public, dev) | Multi-repository Git workbench, commit graph, explorer, file viewer | Locked; shipped 0.7.x | Repo description/README |
| 13 | tam-hide | tam-hide (verified public) | Lock/idle helpers wired onto tam-pane; session locking to prove in PH05 | Locked | Repo docs |
| 14 | tam-keys | tam-keys (verified public) | Keybinding and macro explorer (Meta+K), later Ta-only | Locked | Repo docs |
| 15 | tam-atom | tam-atom (verified public) | Ta graphical framework; also secret input for tam-ring-polkit | Locked | Fred + repo docs |
| 16 | tam-clif | tam-clif (verified public, dev) | Terminal email client (MUA) in C17 | Locked; shipped 0.7.x | Repo README |
| 17 | tam-twig | tam-twig (verified public) | Dock, clipboard commands/history, graphical session; replaces tam-dock | Locked; active | Repo docs |
| 18 | tam-dump | tam-dump (verified public, dev) | Binary, ELF, and core dump inspector | Locked; shipped 0.7.x | Repo description/README |
| 19 | tam-file | tam-file (verified public) | Directory browser / file manager | Locked; shipped 0.7.x | Repo docs |
| 20 | tam-ring | tam-ring (verified public) | Authorization: tam-ring-polkit authentication agent | Locked | Repo docs + Fred |
| 21 | tam-math | tam-math (verified public) | Calculator (Meta+M) | Locked; shipped 0.7.x | Repo docs |

Not locked, for completeness: **tam-zest** (verified public, dev;
Windows/macOS try-it apps, full trial moved to 0.8.9), **tam-dock**
(shipped in 0.7.x, superseded by tam-twig), **tamlinux-grow**
(boot-stage name for Grow, whose engine is tam-bud; no separate repo
stated), **tam-desktop / tam-desktop-test** (session entry and test
battery, the latter in tam-stem).

Other public `tam*` repos seen 2026-12-21, not in `components.lock`:
**tam-glot** (description says EFL-style widget library in C++17 —
note this conflicts with tam-glot as the file-conversion component
named 2026-12-19; Fred to reconcile), **tam-taos** (pure-Lua helper
library), **tam-idol** (compositor host for the tam-pane session,
description mentions Hyprland/Aquamarine stack), **tamlinux-tools**
(helper scripts: install pinned components, test, release snapshots),
**tamlinux-packages** (Arch package recipes), **tam** (scriptable
single-binary command shell), **tam-with** (archived Qt/GTK/EFL
comparison), **tam-edit-micro-fork** (archived old tam-edit history).

Future, dashed above: GitLab migration and tamlinux.org (PH06,
`plans/P02-0.10-gitlab-cutover.md`), Void/runit and Alpine/OpenRC
rootstocks (`rootstocks.json` planned; prove in 0.8.9/0.8.8), AUR
distribution at 1.0, session locking and voice in PH05.

## What this draft proves and what it does not

- It proves the format holds all 21 components plus future items in
  two readable diagrams, with the table carrying the exact record.
- All 21 same-named repos were verified public on 2026-12-21, as was
  tam-zest. Default branch is `dev` except libtam and tam-clam
  (`main`); tam-pane/tam-alot branch not rechecked in that pass.
- The four roles missing from the tamlinux repo (tam-moon, tam-knox,
  tam-clif, tam-dump) were filled from their own repo descriptions
  and READMEs. That they were missing from the explainer repo is
  itself the argument for `arch/components.json`.
- Relationships shown are only those stated in the sources read.
  Real dependency edges (who links libtam, who talks Wayland to
  tam-pane) belong in the runtime map, generated from the data file
  once Fred fills it in.

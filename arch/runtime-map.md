# Runtime map: what runs on what

How a Tamlinux Bear Swamp 0.8 desktop starts and which processes talk
to each other once it is running. Drawn on 2026-12-21 from the session
files in the pinned clones (tam-stem `src/desktop/session/console.lua`,
tam-twig `src/desktop/session/` and `src/desktop/systemd/user/`,
tam-hide and tam-ring `systemd/`). The repo map ([repo-map.md](repo-map.md))
shows where the code lives; this map shows processes only.

Conventions for every map in `arch/`:

- Every arrow is labelled with one relationship. An unlabelled arrow
  is a bug.
- Solid means it exists today. Dashed (`-.->`) means planned.
- Node names are real program, script or unit names.
- The table under each diagram holds the same facts for text readers.

## Overview

```text
┌────────────────────────────────────────────────────────────┐
│ ROOTSTOCK  Arch (systemd), Alpine/Gentoo (OpenRC) or       │
│            Void (runit)                                    │
│   kernel VT text login, logind or elogind, D-Bus, polkitd   │
│   tam-hided (root, tam-hide): lock VT and passcode store    │
└─────────────────────────────┬──────────────────────────────┘
                              │ user types tam-desktop
┌─────────────────────────────▼──────────────────────────────┐
│ CONSOLE ENTRY  tam-desktop (tam-stem)                       │
└─────────────────────────────┬──────────────────────────────┘
                              │ execs
┌─────────────────────────────▼──────────────────────────────┐
│ SESSION  tam-pane-session -> session-owner.lua (tam-twig)   │
└─────────────────────────────┬──────────────────────────────┘
                              │ runs and supervises
┌─────────────────────────────▼──────────────────────────────┐
│ COMPOSITOR  tam-pane: KMS/EGL/GLES2, libinput, Lua config   │
└─────────────────────────────┬──────────────────────────────┘
                              │ Wayland + TAM_PANE_SOCKET
┌─────────────────────────────▼──────────────────────────────┐
│ SESSION CLIENTS  tam-dock, tam-ring-polkit, tam-hide,       │
│   tam-last -> tam-clam -> terminal programs, tam-math,      │
│   tam-keys, portal, input method                            │
└────────────────────────────────────────────────────────────┘
```

## Start-up and talk

```mermaid
flowchart TD
    classDef future stroke-dasharray: 5 5;

    subgraph sys["Rootstock system services (root)"]
        login["login manager<br/>logind or elogind"]
        polkitd["polkitd"]
        hided["tam-hided<br/>lock VT, passcodes"]
    end

    subgraph entry["Console entry"]
        desktop["tam-desktop"]
        pss["tam-pane-session"]
        owner["session-owner.lua"]
    end

    pane["tam-pane<br/>compositor"]

    subgraph svc["Session services"]
        target["tam-pane-session.target<br/>graphical-session.target"]
        dockstart["dock_start.lua"]
        dock["tam-dock<br/>bar, menu, panels"]
        lets["tam-lets<br/>applets, from 0.9.1"]
        polkit["tam-ring-polkit"]
        sleepw["tam-sleep-watch"]
        crashw["tam-crash-watch"]
    end

    subgraph started["Started by tam-pane"]
        portal["xdg-desktop-portal-tamlinux"]
        input["tam-input<br/>native input method"]
        locker["tam-hide<br/>session locker"]
    end

    subgraph apps["Programs Fred opens"]
        last["tam-last<br/>terminal"]
        clam["tam-clam<br/>shell"]
        tui["tam-edit, tam-view, tam-file,<br/>tam-grid, tam-knox, tam-clif, tam-dump"]
        math["tam-math"]
        keys["tam-keys"]
        ring["tam-ring CLI<br/>OAuth tokens"]
    end

    desktop -->|execs| pss
    pss -->|execs| owner
    owner -->|runs and supervises| pane
    pane -->|takes seat and DRM from| login
    pane -->|startup hook spawns| portal
    pane -->|startup hook spawns| input
    pane -->|startup hook signals ready| owner
    owner -->|starts| target
    target -->|wants| dockstart
    dockstart -->|execs| dock
    target -->|wants| polkit
    target -->|wants| sleepw
    target -->|wants| crashw
    crashw -->|notifications over D-Bus to| dock
    dock -->|tam-pane msg over| pane
    dock -->|starts, one per applet| lets
    lets -->|panel| pane
    polkit -->|D-Bus agent for| polkitd
    pane -->|on idle runs| locker
    sleepw -->|before sleep locks with| locker
    locker -->|ext-session-lock-v1| pane
    locker -->|auth.sock| hided
    pane -->|Meta+Return launches| last
    last -->|runs| clam
    clam -->|runs| tui
    pane -->|Meta+M launches| math
    pane -->|Meta+K launches| keys
    keys -->|binds query over TAM_PANE_SOCKET| pane
    tui -->|tam-clif asks for tokens| ring
```

On OpenRC and runit there is no systemd user manager.
`tam-pane-session` then runs `session-owner.lua` under
`dbus-run-session`, and the owner supervises the session services
itself on a private bus. The picture is otherwise the same.

## Process record

| Process | From repo | Started by | Talks to | How |
|---|---|---|---|---|
| tam-desktop | tam-stem | Fred, on a kernel VT | tam-pane-session | exec |
| tam-pane-session | tam-twig | tam-desktop | session-owner.lua | exec, sets session environment |
| session-owner.lua | tam-twig | tam-pane-session | tam-pane, session target | runs compositor; starts and stops units |
| tam-pane | tam-pane | session-owner.lua | login manager, every client | logind D-Bus; Wayland; TAM_PANE_SOCKET |
| xdg-desktop-portal-tamlinux | tam-twig | tam-pane startup hook | tam-pane, D-Bus | Wayland; portal D-Bus API |
| tam-input | tam-twig | tam-pane startup hook | tam-pane | Wayland input-method protocol |
| tam-dock | tam-twig | tamlinux-dock.service via dock_start.lua | tam-pane | Wayland layer surfaces; `tam-pane msg` |
| tam-lets, shown as tam-tides | tam-lets | tam-dock, one for each applet in its layout; from 0.9.1 | tam-dock, tam-pane | socket pair on standard input; Wayland layer surface for the panel |
| tam-ring-polkit | tam-ring | tam-ring-polkit.service | polkitd, tam-pane | system D-Bus; Wayland overlay |
| tam-sleep-watch | tam-twig | tam-sleep-watch.service | tam-hide | runs the locker before sleep |
| tam-crash-watch | tam-twig | tam-crash-watch.service | tam-dock | session D-Bus org.freedesktop.Notifications (tam-dock owns it from tam-twig 0.4.33 on dev) |
| tam-hide | tam-hide | tam-pane on idle; tam-sleep-watch | tam-pane, tam-hided | ext-session-lock-v1; `/run/tam-hide/auth.sock` |
| tam-hided | tam-hide | tam-hided.service (root) | tam-hide, login manager | auth.sock with SO_PEERCRED; sd-login |
| tam-last | tam-last | Meta+Return | tam-pane, tam-clam | Wayland; pty |
| tam-clam | tam-clam | tam-last | terminal programs | fork and exec |
| tam-edit, tam-view, tam-file, tam-grid, tam-knox, tam-clif, tam-dump | own repos | tam-clam | terminal | pty |
| tam-ring | tam-ring | tam-clif and other mail tools, on demand | token store | runs only when called |
| tam-math | tam-math | Meta+M | tam-pane | Wayland |
| tam-keys | tam-keys | Meta+K via tam-menu-keybindings | tam-pane | Wayland; `binds` query on TAM_PANE_SOCKET |

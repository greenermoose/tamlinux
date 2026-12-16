# P33: Northern Torch — tam-pane everywhere and complete Hyprland removal

- **Phase:** PH03
- **Status:** Complete. [Northern Torch 0.7.27](https://github.com/greenermoose/tamlinux/releases/tag/v0.7.27) was released on 2026-12-13.
- **Versions:** 0.7.0 to 0.7.x

## Goal

Move the workstation and fleet laptops onto `tam-pane` (alongside
`tam-last`, `tam-clam`, `tam-edit`, `tam-view`, `tam-grid`, `tam-knox`,
and `tam-hide`), replace every Hyprland helper and ecosystem tool, delete
all Hyprland code and configuration from `tamlinux`, and remove the
Hyprland package tree and every superseded dependency. Northern Torch is
done when we count on `tam-pane` as our only compositor and Hyprland is
completely gone.

## Versions and milestones

### Stage 1 — Desktop bring-up and C17 suite (0.7.0–0.7.2, Done 2026-11-26)

M1–M8 landed across `0.7.0–0.7.2` with automated and headless proofs
passing and Hyprland kept as an independent recovery session.

1. **Account for every app (W26, Done):** Built a checklist of all apps,
   launchers, bindings, shell services, and plugin manifests with
   `tam-pane` recovery paths.
2. **Deliver a reproducible session (W31, Done):** Pinned `tam-pane`,
   `tam-hide`, `tam-last`, `tam-clam`, `tam-edit`, `tam-view`, `tam-grid`,
   `tam-knox`, and `libtam` for the [locked source install](P21-source-install.md)
   with `XWAYLAND=0`.
3. **Provide guarded console launches (W33, Done):** Added
   `tam-desktop pane` and `tam-desktop hyprland` with local VT,
   duplicate-session, and clean shutdown checks.
4. **Bring up the complete session (W34, Done):** Wired the UWSM session
   target, systemd/D-Bus env export, Quickshell, `xdg-desktop-portal-wlr`,
   polkit, file chooser, and PipeWire screen sharing.
5. **Connect the shell to `tam-pane` (W36, Done):** Built `TamPaneAdapter`
   and `ProtocolState` ([protocol layer](https://github.com/greenermoose/tamlinux/blob/3ef0f6ea3bed0df93b7113580058299203994512/plans/P06-compositor-protocol-layer.md))
   supporting multi-tag per-output views and automatic reconnect.
6. **Port daily-use controls and ergonomics (W37, Done):** Translated
   monitor geometry/scale, focus-follows-mouse, focus border, window
   rules, shortcuts, mouse bindings, autostart, and macros into
   `tam-pane.lua`.
7. **Prove the shell, plugins, and C17 apps (W38, Done):** Exercised the
   bar, menus, notifications, themes, all nine `fred.*` plugins, and
   `tam-last`/`tam-clam`/`tam-edit`/`tam-view` with Hyprland stopped.
8. **Automate repeatable checks and benchmarks (W39, Done):** Migrated
   the [desktop test battery](P10-desktop-test-battery.md) onto headless
   `tam-pane` and added `tam-session-bench` for startup and resource
   comparison.

### Stage 2 — Helper-replacement wiring and dogfood polish (0.7.3–0.7.5, Done 2026-11-27)

Replacement workflows were wired in `0.7.3` ahead of the default switch,
followed by cultivar metadata hardening in `0.7.4` and `tam-pane 0.4.1`
dogfood ergonomics and optional visuals in `0.7.5`. Physical fleet proof
of these workflows runs in Stage 3 before Hyprland fallback is retired.

- **0.7.3 (Done 2026-11-27, W45) — M11–M14 development wiring on `tam-pane 0.3.0` and `tam-hide 0.3.1`:**
  11. **Locking, idle, and sleep/wake to `tam-hide` + `tam-pane`:**
      Wired `tam-system-sleep-lock` to `tam-pane msg lock_state` and
      updated `tam-hide` (`0.3.1`) toward retiring `hyprlock` and `hypridle`.
  12. **Replace `hyprsunset` and `hyprpicker`:** Wired `tam-toggle-nightlight`
      to native `tam-pane` gamma IPC and capture/color-picking tools to
      native `freeze`/`capture`/`pixel` IPC.
  13. **Port laptop display, clamshell, input, and window commands off `hyprctl`:**
      Wired ten laptop, display, input, and window commands to `tam-pane` IPC
      (and updated `tam-last` for Right Alt synthetic modifiers).
  14. **Decouple themes, menus, and Tensaku from Hyprland:** Styled
      `tam-pane` directly via `tam-pane.lua.tpl` and live-reloaded borders
      on theme switches; `hyprland.lua.tpl` and `hypr_gradient` removal
      follows in Stage 4.
- **0.7.4 (Done 2026-11-27) — Cultivar identity fix and guard:**
  Updated `CULTIVAR` to `Northern Torch` so the pre-login console banner
  and installed cultivar metadata match, and added a build-time
  `VERSION`/`CULTIVAR` consistency guard in `src/desktop/install-product.py`.
- **0.7.5 (Done 2026-11-27, Test accepted, W47) — `tam-pane 0.4.1` dogfood polish and visuals:**
  Packaged `tam-pane 0.4.1`, preserving focus-follows-mouse, preventing
  release-bound macro keys from repeating in clients, opening default
  Dwindle windows to the right or below within 8 logical pixels of the
  split midpoint, and including optional Mesa GLES2 rounded corners and
  drop shadows (off by default).

### Stage 3 — Physical and fleet acceptance and default switch (0.7.8–0.7.27, complete)

9. **Prove hardware, recovery, and M12–M14 workflows on the fleet (Done — 0.7.27):**
   Record physical checks on `bosgame` and a fleet laptop (`slowhp` or
   `toughbook`): VT switch, multi-monitor drag and unplug/replug (plus
   Set/Mirror/Omarchy desktop modes and window previews), display blank/wake
   and suspend/hibernate, nightlight and screenshot/color capture (M12),
   Chromium bookmark and tab drag and Cursor tab drag, laptop display scaling
   and lid/clamshell handling (M13), and live theme
   reloads (M14). `tam-hide` session locking moved to `0.9` Newport Beauty.
10. **Accept daily use and make `tam-pane` the default (Done — `0.7.8` default switch, `0.7.15` fleet Run):**
    Bare `tam-desktop` and `start` defaulted to `tam-pane` in `0.7.8`, the
    native `tam-dock` session and systemd user target landed in `0.7.11`–`0.7.14`,
    and `0.7.15` completed Run across `bosgame`, `slowhp`, and `toughbook`.

### Stage 4 — Complete Hyprland removal and Northern Torch closure (0.7.11–0.7.27, complete)

Full native dock parity is required for closure. `tam-twig` owns dock
widgets, layout and dock-only helpers; shared commands stay with their
owning components. Preserve widget IDs, settings, saved profiles and command
interfaces. Monitors retains the `fred.monitor` contract; Display retains
the independent `tamlinux.display` quick controls. Prove workspaces,
indicators, version, clock, weather, tides, keyboard, agents, sysinfo,
Monitors and Display in development and on the final installed delivery.
Extra tray and power work follows the dock roadmap. Arch is the release
rootstock; Alpine and Void moved into Bear Swamp at 0.8.8/0.8.9 (D309) and
session locking stays in 0.9.

15. **Delete Hyprland, Foot, Quickshell, and UWSM desktop dependencies
    (Done — 0.7.27):**
    Retired Hyprland session/hooks/service removed in `0.7.15`; remaining dead
    commands, `hyprland.lua.tpl`, `foot.ini.tpl`, `hyprlock.conf`, `uwsm-env`,
    `TAMLINUX_HYPRLAND_VERSION`, and legacy `arch-hyprland` Grow contracts
    removed and the 12 active `tam-pane` wrappers renamed across
    `tam-stem`, `tam-twig`, `tam-bud`, and `tam-keys`. The installed native
    battery passed on the final delivery.
16. **Remove Hyprland, Aquamarine, and superseded dependencies across
    the fleet (Done — 0.7.27):** Post-cleanup verification passed on three
    hosts. The clean Arch build ran without FFmpeg. Hosts retained FFmpeg
    where installed applications require it.
17. **Verify clean builds, fleet-wide operation, and Northern Torch
    closure (Done — 0.7.27):** The pinned suites passed. The installed
    delivery passed Grow verification and all seven desktop battery phases
    on three hosts. Fred accepted the delivery after daily use and separately
    authorized its release.

## Acceptance

- Headless and physical desktop suites pass on `tam-pane` alone.
- The native dock preserves the listed widget contracts and their existing
  settings, profile data and commands, with installed and physical proof.
- Zero `hypr*` or `aquamarine` packages remain on the fleet.
- Fred accepts daily use on `tam-pane` and separately authorizes Release.

## Dependencies

`tam-pane`, `tam-atom`, `tam-twig` (`tam-dock`, `tam-copy`, `tam-paste`),
`tam-stem` (systemd user target and native Tamlinux capture portal),
`tam-bud`, `tam-alot`, `tam-keys` (Ta-only), `tam-last`, `tam-clam`,
`tam-edit`, `tam-view`, `tam-grid`, `tam-knox`, `tam-hide`, `tam-clif`,
`tam-dump`, `tam-file`, `tam-ring`, `tam-math`, and `libtam` on Arch rootstock.

## Risks

- Hardware display/resume regressions on physical GPUs; mitigated by
  Snapper rollback points before login or package-removal steps and the
  `0.7.27` Northern Torch recovery anchor.

## Deferred to Newport Beauty

Session locking, Mirror mode and live theme improvements, and the remaining
laptop-specific workflows are tracked for 0.9.

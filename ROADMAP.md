# tamlinux roadmap

`tamlinux` is the Tamlinux workstation environment and desktop product
repository, developed in public on branch `dev`.

- **Current version:** Bear Swamp `0.8.12` in Run · latest release [Northern Torch `0.7.27`](https://github.com/greenermoose/tamlinux/releases/tag/v0.7.27)
- **Progress:** [Newport Beauty 0.9.1](notes/tamlinux-0.9.1.txt) is in Test. The [delivery](deliveries/tamlinux-0.9.1.json) includes dock dragging and tides, the first applet in its own process. Alpine remains the recommended rootstock.
- **Versioning:** Cultivars name minor workstation releases. Phase IDs
  follow milestone order and plan IDs are independent. See [VERSIONING.md](VERSIONING.md).

## Phase summary

| Phase | Versions | Goal | Plan | Status |
| --- | --- | --- | --- | --- |
| **PH01** | 0.4.8–0.5.12 | Standalone Tamlinux and the Blue Sparkler input and appearance baseline | [P32-early-releases.md](https://github.com/greenermoose/tamlinux/blob/3ef0f6ea3bed0df93b7113580058299203994512/plans/P32-early-releases.md) | Done (2026-11-01) |
| **PH02** | 0.6.42 | KBN WB dependable Arch/Hyprland baseline and locked source installs across the fleet | [P01-kbn-wb-baseline.md](https://github.com/greenermoose/tamlinux/blob/3ef0f6ea3bed0df93b7113580058299203994512/plans/P01-kbn-wb-baseline.md) | Done (2026-11-27) |
| **PH03** | 0.7.x | Northern Torch: native desktop, Arch dependency closure, fleet acceptance and Release | [P33-northern-torch.md](https://github.com/greenermoose/tamlinux/blob/a9c6b1ce314ebaf456d32790a0b221876cac638f/plans/P33-northern-torch.md) | Done (Released at 0.7.27, 2026-12-13) |
| **PH04** | 0.8.0–0.8.12 | Bear Swamp: guided installation across computers, a desktop demo for Windows, then macOS, Arch/Alpine/Void/Gentoo rootstocks, and a measured choice of the preferred Linux rootstock | [P34-bear-swamp.md](plans/P34-bear-swamp.md) | 0.8.12 in Run on Arch |
| **PH05** | 0.9 | Newport Beauty: one consistent set of programs and repositories, ready for beta testers | [0.9 One system, ready for beta testers](#09--full-program-set-locking-and-voice) | In progress (0.9.1 in Test) |
| **PH06** | 0.10 | Nash Pendula: GitLab migration, website and public beta announcement | [0.10 Migration, website and beta](#010--migration-website-and-beta) | Planned |
| **PH07** | 1.0.0 | Craftsbury Flats: bug squash and public distribution | [1.0 Distribution](#10--distribution) | Planned |
| **PH08** | 1.1–1.3 | Postus (TBD), native Void packaging pilot, and minimal-base proofs | [P03-base-operating-system.md](plans/P03-base-operating-system.md) | Planned |

## Phases and milestones

### Phase PH01: Gate A and Blue Sparkler (0.4.8–0.5.12) — [P32-early-releases.md](https://github.com/greenermoose/tamlinux/blob/3ef0f6ea3bed0df93b7113580058299203994512/plans/P32-early-releases.md)

| Version | Milestone | Status |
| --- | --- | --- |
| **0.4.8** | Gate A removes Omarchy packages and paths. Tamlinux stands alone on Arch, Hyprland, and Quickshell. | Done (2026-10-22) |
| **0.5.12** | Blue Sparkler delivers console-first startup, improved input, start menu, monitor control, and Tokyo Night defaults. | Done (2026-11-01) |

### Phase PH02: KBN WB dependable baseline (0.6.42) — [P01-kbn-wb-baseline.md](https://github.com/greenermoose/tamlinux/blob/3ef0f6ea3bed0df93b7113580058299203994512/plans/P01-kbn-wb-baseline.md)

| Version | Milestone | Status |
| --- | --- | --- |
| **0.6.39** | Prove reliability mitigations, retained workflows, and locked source installs and rollback across the fleet. Whole-checklist Test accepted on 0.6.39. | Done (2026-11-25) |
| **0.6.42** | Complete daily-use acceptance of the baseline and release it. Final KBN WB release tagged and published on 0.6.42. | Done (2026-11-27) |

### Phase PH03: Northern Torch compositor transition (0.7.x) — [P33-northern-torch.md](https://github.com/greenermoose/tamlinux/blob/a9c6b1ce314ebaf456d32790a0b221876cac638f/plans/P33-northern-torch.md)

| Version | Milestone | Status |
| --- | --- | --- |
| **0.7.0** | Begin Northern Torch: stage the `tam-pane` 0.2.10 source build, Wayland/UWSM session entry, guarded `tam-desktop pane`/`hyprland` launches, the `TamPaneAdapter` shell facade, all nine `fred.*` plugins, and the headless `tam-pane` battery, with Hyprland kept as recovery (M1–M8). | Done (2026-11-26) |
| **0.7.1** | Add the console compositor choice and `tam-session-bench`, pointer focus and green border, saved-macro startup, and native per-display tags in `fred.workspaces`. | Superseded by 0.7.2 (never shipped) |
| **0.7.2** | Retire the dead `tam-bundle` backend and carry forward all 0.7.1 desktop and `tam-pane` changes (M1–M8). | Done (2026-11-26) |
| **0.7.3** | Wire M11–M14 helper replacements onto `tam-pane` 0.3.0 and `tam-hide` 0.3.1: lock/idle polling, native gamma/freeze/pixel capture, ten laptop/display/input/window commands, live-reloaded theme borders, and Right Alt synthetic modifiers in `tam-last`. | Done (2026-11-27) |
| **0.7.4** | Fix Northern Torch cultivar metadata and console banner with a build-time `VERSION`/`CULTIVAR` consistency guard. | Done (2026-11-27) |
| **0.7.5** | Package `tam-pane` 0.4.1: pointer focus, release-bound macro-key repeat fix, centered Dwindle placement, and optional Mesa GLES2 rounded corners and drop shadows. | Done (2026-11-27, Test accepted) |
| **0.7.6** | Package `tam-keys` 0.1.9 (EFL keybinding and macro explorer) on `Meta+K`, `tam-pane` 0.4.3 (keyboard-shortcuts-inhibit, optional Dual-Kawase blur, exclusive OVERLAY focus), and `tam-knox` 1.1.5. | Done (2026-11-28) |
| **0.7.7** | Upgrade `tam-pane` 0.4.5 (frame-clock animations, drag-to-split, `tp.focused_window()`), `tam-clam` system-clipboard paste, `tam-knox` 1.1.6 diff word-wrap, and `tam` corpus 0.141.0. | Done (2026-11-28) |
| **0.7.8** | Default bare `tam-desktop`/`start` to `tam-pane` with Hyprland kept for recovery (M10), plus `libtam` 0.15.2 wrapped tables, `tam-knox` 1.1.7, `tam-last` 0.3.2 header bar, `tam-clam` 0.4.1, and `tam` corpus 0.141.1. | Done (2026-11-28) |
| **0.7.9** | Build and ship `tam-atom` 0.4.10, `tam-clif` 0.1.4, `tam-dock` 0.2.5, `tam-dump` 0.4.0, `tam-file` 0.1.1, and `tam-ring` 0.2.1 from locked sources; update `libtam` 0.20.7 and `tam` 0.72.3. | Done (2026-11-30) |
| **0.7.10** | Ship `tam-math` 0.1.0 (calculator) on `Meta+M`, `libtam` 0.20.8, `tam` 0.73.0, and refresh the C17 component pins. | Done (2026-12-01) |
| **0.7.11** | Start the native `tam-dock` session by default, drop Hyprland/hyprbars/hypridle from prerequisites, make `tamlinux` cultivar-pinning only, and split commands and session assets into `tam-stem` 0.2.0 and the grow engine into `tam-bud` 0.75.0 (begins M15). | Failed Test (2026-12-02); fixed in 0.7.12 |
| **0.7.12** | Add native D-Bus via `libtam` 0.21.0, port `tam-dock` 0.4.4 tray/Bluetooth/network/power to D-Bus, and install the Guide corpus under `/usr/share/doc/tamlinux/knowledge` (`tam-bud` 0.76.3). | Done (2026-12-02) |
| **0.7.13** | Fix `tam-dock` 0.4.5 bar-row overflow on hover and declare and verify `wl-clipboard` in `tam-bud` 0.76.4 so screenshot paste works out of the box. | Done (2026-12-02) |
| **0.7.14** | Own the graphical session via `tamlinux-session.target` and the native Tamlinux capture portal in `tam-stem` 0.2.3, add `tam-twig` 0.4.6 clipboard commands (replacing `tam-dock`), and stage them in `tam-bud` 0.76.4. | Done (2026-12-02) |
| **0.7.15** | Update `libtam` 0.24.1 and `tam` 0.78.0, retire Hyprland commands, session files, hooks, and service from `tam-stem` (LuaJIT tests), and refresh `tam-twig` 0.4.8, `tam-atom` 0.4.17, `tam-clif` 0.5.1, `tam-ring` 0.3.2, `tam-dump` 0.5.0, `tam-math` 0.1.2, and more. | Done (2026-12-03; Run until 0.7.22) |
| **0.7.16** | Update `tam-twig`, `tam-atom`, and `tam-pane` (Go on the bar and empty desktop, elastic Start and Quick Launch, steady tooltips, dock panel lifetime fixes), finish the Foot cutover in `tam-bud` 0.79.1 and `tam-stem`, and add `tam chop` for bare-Arch rootstock stump cuts. | Tested (2026-12-03); superseded |
| **0.7.17** | Prune `efl`, `ffmpeg`, `xdg-terminal-exec` and `gum` from Grow's prerequisites, remove the last Hyprland, Foot, Quickshell and UWSM code from `tam-stem`, and build `tam-keys` Ta-only. | Tested (2026-12-04); superseded |
| **0.7.18** | Add the native `tam-ring-polkit` authentication agent with secret input in `tam-atom` and D-Bus export in `libtam`. | Superseded by 0.7.19 |
| **0.7.19** | Add native clipboard history in `tam-twig`, publish `rootstocks.json` and `dependencies.json` for Grow, and port build and test harnesses to LuaJIT. | Tested (2026-12-04); superseded |
| **0.7.20** | Start `tam-ring-polkit` from the installed path and place component user units under `/usr/lib/systemd/user`. | Tested (2026-12-05); superseded |
| **0.7.21** | Wayland pointer data drags in `tam-pane` and the native desktop acceptance battery in `tam-stem`. | Blocked before Test; carried into 0.7.22 |
| **0.7.22** | Port `tam grow` and `tam chop` to LuaJIT and fix the installed data path in `tam-desktop-test`, carrying forward 0.7.21. | Done (2026-12-05; Run until 0.7.25) |
| **0.7.23** | Slow-frame and present diagnostics in `tam-pane` and `tam-last`, native dock widget parity in `tam-twig` 0.4.12, and LuaJIT compositor helpers in `tam-stem` 0.2.7. | Tested (2026-12-06); four M9 defects found |
| **0.7.24** | Fix the four M9 defects from 0.7.23: night light, the Capture menu screenshot, Style Font and Style Theme/Background. | Tested (2026-12-07); superseded by 0.7.25 |
| **0.7.25** | Drive displays via `tam-pane` 0.7.59's own KMS/EGL/GLES2 backend on `libtam` 0.29.0, switch to plain JetBrains Mono plus Symbols Nerd Font Mono, move the graphical session into `tam-twig`, and finish the LuaJIT port of `tam-stem` and Grow. | Done (2026-12-09, Run baseline) |
| **0.7.26** | Run `tam-pane` 0.8.30's native Wayland server without wlroots, with `libtam` 0.29.1, the `tam-file` directory browser, faster theme switching and working single-app menu rows. | Tested (2026-12-12); superseded by 0.7.27 |
| **0.7.27** | Isolate the font and essential corpus tests, and fix the desktop test's terminal close command. | Released (2026-12-13) |
| **0.7.x** | Close Northern Torch on Arch. Complete native dock parity and installed acceptance (M15), prove hardware and application drag behavior on the final Test candidate (M9), remove retired packages with rollback points (M16), and verify fleet operation before Release (M17). | Done (2026-12-13, released as 0.7.27) |

<a id="08--install-breadth"></a>

### Phase PH04: Bear Swamp install breadth (0.8.0–0.8.12) — [P34-bear-swamp.md](plans/P34-bear-swamp.md)

Grow from Arch with a minimal bud. Support independent Internet installs
and install fests with a local connection or removable media. Verify on
PCs and Intel Macs, and prove Alpine with OpenRC at 0.8.8, Void with
runit at 0.8.9 and Gentoo with OpenRC at 0.8.10. At 0.8.11 install the four
Linux rootstocks on one drive in each of `slowhp` and `macpeggy`, the two
weakest machines, measure them and choose the preferred one (D317, D340). Windows and macOS, where
`tam-zest` runs Tamlinux in a web browser, are the other two rootstocks. Document every blocker offline from the first trial. An
accepted hardware stop leaves that computer unsupported.

| Version | Milestone | Status |
| --- | --- | --- |
| **0.8.0** | M1: Bear Swamp baseline (D294 cultivar metadata, `rootstocks.json`/`dependencies.json`, idol-host build) and four-Mac hardware inventory. | Done (2026-12-13, Run) |
| **0.8.1** | M2 — Source access. Verify Internet downloads, local Ethernet SSH networking, and fully disconnected removable media (USB networking deferred to 0.8.4 / M5). | Proved on `dev` (2026-12-14) |
| **0.8.2** | M3 — Guided installation. Prove the confirmed Make workflow on the MacBookPro9,2 pilot and verify graphics, input, power, sound and suspend. | Proved on `dev` (2026-12-14) |
| **0.8.3** | M4 — Repeatable installation. Protect connectivity during stump cuts. Measure manual steps and time across clean, bare-rootstock and in-place installs. | Proved on `dev` (2026-12-14) |
| **0.8.4** | M5 — Pin refresh & hardware breadth. Refresh `components.lock` to the post-P35/D308 bug-fixed `dev` heads (`libtam 0.30.2`, `tam-stem 0.3.5`, `tam-twig 0.4.21`, `tam-pane 0.8.40`, `tam-bud` `e7b845d`, `tam-hide 0.3.6`, `tam-last 0.3.13`), verify `tam-pane 0.8.40` on real displays (B51/B52), and exercise existing PCs, `MacBookAir6,1`, and `MacBookPro11,3` independently. | Proved (2026-12-15, six hosts, previously in Run, USB-Ethernet dongle pending) |
| **0.8.5** | M6 — Diagnostics and offline help. Match probes to hardware and cover every blocker in Volume 0 and plain text, including those found in the 0.8.4 installs ([list](plans/P34-bear-swamp.md#blockers-to-cover-in-085)). Teach `tam-pane` to pick the GPU with the connected display on computers with two. | Done (was in Run 2026-12-18 to 12-19, [delivery](deliveries/tamlinux-0.8.5.json)) |
| **0.8.6** | M7 — Try Tamlinux apps. Inside WSL on Windows, clone [tam-zest](https://github.com/greenermoose/tam-zest), run `make` and `make install`, open the app and see the desktop. The Mac app follows. Written Podman instructions cover the command-line programs. | Done (Windows feasibility accepted 2026-12-17; WSLg retested and accepted in 0.8.9, D320; M1 accepted at 0.8.7, remaining Mac carries past 0.8, D344; tested 2026-12-18, superseded) |
| **0.8.7** | M8 — Arch and Try Tamlinux integration candidate; final acceptance moved to 0.8.11 (D309, D317). | Done (was in Run 2026-12-19 to 12-26, [delivery](deliveries/tamlinux-0.8.7.json); K89 closed 2026-12-23, D344) |
| **0.8.8** | M9 — Prove an Alpine Linux rootstock with OpenRC (D309). | Done (accepted 2026-12-19, [W106](work/W106-alpine-accepted); [delivery](deliveries/tamlinux-0.8.8.json) tested 2026-12-19, superseded) |
| **0.8.9** | M10 — Prove a Void Linux rootstock with runit, and review the existing Windows WSLg trial. | Done (Void accepted 2026-12-21, Windows WSLg accepted 2026-12-20, D320; [delivery](deliveries/tamlinux-0.8.9.json) tested 2026-12-21) |
| **0.8.10** | M11 — Prove a Gentoo Linux rootstock with OpenRC and binary packages, installed from a USB drive written with Gentoo's minimal installation CD (D317). | Done (Gentoo accepted 2026-12-24; [delivery](deliveries/tamlinux-0.8.10.json) tested on Arch, superseded) |
| **0.8.11** | M12 — Compare Arch, Alpine, Void and Gentoo on both machines, choose the preferred rootstock, then complete fleet acceptance and Release. | Done (Gentoo, Arch, Alpine and Void images built, joined and tried on the older MacBook; [delivery](deliveries/tamlinux-0.8.11.json) tested on Arch 2026-12-25, superseded; rest of M12 moved to 0.8.12, D351) |
| **0.8.12** | M12 — Fix the faults found in 0.8.11. Last Bear Swamp version. | [In Run](deliveries/tamlinux-0.8.12.json) on Arch since 2026-12-26. The Arch install trials and fleet check moved to 0.9. |

<a id="09--full-program-set-locking-and-voice"></a>

### Phase PH05: Newport Beauty, one system ready for beta testers (0.9)

Goals approved on 2026-12-26.

- **One look and feel.** The terminal programs share one interface library,
  and graphical programs use `tam-atom`. Both support keyboard and mouse.
  Programs share key files that reload on request. Use `g` for guidance,
  `Ctrl+G` when typing and `Meta+G` on the desktop or in `tam-balm`.
- **Craft, delight and Easter eggs.** Beta testers are delighted using
  Tamlinux. Every UI/UX element is well crafted and best in class, with
  playful touches, small animations and Easter eggs where they fit naturally.
- **Files.** `tam-file`, `tam-view`, `tam-dump` and `tam-open` work together
  to browse and open any file.
- **Email, as a preview.** `tam-clif` and `tam-ring` start with download only,
  then marks and moves, then sending. Each step requires daily use and
  acceptance before the next begins.
- **The console after login.** `tam-balm` starts at login on every rootstock.
- **A simpler `tam`.** Separate programs for installing and updating, starting
  programs and reading help, with contextual help everywhere.
- **`tam-lets`.** [Tides](https://github.com/greenermoose/tam-lets/blob/dev/plans/P01-applets.md)
  gets a desktop trial before weather moves. Agents, system information,
  calendar and monitor follow. Check saved placement on every display,
  fault isolation and idle cost against 0.8.12, then accept all six in daily use.
- **Locking and desktop faults.** `tam-hide` locks when idle and before sleep.
  Notifications, Mirror mode and live theme switching work.
- **Repositories ready to move.** Each one is reviewed, and builds and passes
  its tests from a fresh clone on all four rootstocks.

Reading PDFs is enough for 0.9. PDF editing and fleet voice transcription wait
for a later version.

A milestone can span several candidates. The first two numbers identify
recorded deliveries. Later numbers are targets and can move. Keep the
milestone IDs and the history of tested candidates when targets change.

| Version | Milestone | Outcome |
| --- | --- | --- |
| 0.9.0 | M13 | Shared terminal interface tried in `tam-file` and a fresh-clone check. |
| 0.9.1 | M19 | Dock dragging and tides. In Run since 2026-12-27. The other applets follow in 0.9.2 and by 0.9.8. |
| 0.9.2 | M22 | Weather and agents run in processes of their own, and the [workshop](plans/P42-workshop.md) lets you try designs before choosing one. |
| 0.9.3 | M14, M17 | Accept download-only mail on Alpine and a systemd system. Start `tam-balm` with `tam-clam` at console login, with a tested way back to the login shell. |
| 0.9.4 | M15 | Open, copy, move, rename, delete and restore files. |
| 0.9.5 | M16 | Prove idle and sleep locking separately from desktop and laptop fixes. |
| 0.9.6 | M23 | One command works as text and as a window. `tam-view` and `tam-file` do it first, from both Go menus. |
| 0.9.7 | M18 | Simplify `tam`, preserve old commands and provide offline contextual help. |
| 0.9.8 | M20 | Finish the last three applets and accept all six. Mail stays download only. |
| 0.9.9 | M24 | The other programs work as text and as windows. Accept each one, independently of mail. |
| 0.9.10 | M25 | Ready for beta testers: everyday files and printing, the first ten minutes, a way back, bug reports, a security review and an install by someone else. |
| 0.9.11 | M21 | Finish repository reviews, prove one delivery on all four rootstocks and the fleet, then Run and Release. |

Review each repository as it changes. Check portability early, starting with
Alpine. Repeat the fresh-clone checks at the final pins on Alpine, Arch,
Gentoo and Void. The last row sets no limit on the number of candidates.

Prove the
Arch installs by Internet, direct Ethernet and removable media, and check
every supported host, on the final 0.9 delivery (moved from 0.8.12, D353).

<a id="010--migration-website-and-beta"></a>

### Phase PH06: Nash Pendula migration, website and beta (0.10)

Move the repositories from GitHub to GitLab, offer x86_64 binaries with each
release, bring `tamlinux.org` online, and make the Tamlinux-only public beta announcement. The Alpine,
Void and Gentoo rootstocks joined Arch in Bear Swamp 0.8.8 to 0.8.10, and
Alpine is the preferred one (D309, D317, D350).

In 0.10 `tamlinux` becomes the installer and the only repository people clone,
`tam-bud` holds the `tam` command, `tam-alot` holds the whole Guide, and a new
`tam-site` holds the website (D373). See
[P02-0.10-gitlab-cutover.md](plans/P02-0.10-gitlab-cutover.md).

<a id="10--distribution"></a>

### Phase PH07: Craftsbury Flats distribution (1.0.0)

| Version | Milestone | Status |
| --- | --- | --- |
| **1.0.0** | Squash bugs and polish rough edges reported by beta testers; distribute Tamlinux through AUR and the project website; open a swag store. | Planned |

### Phase PH08: Other distributions and minimal base (1.1–1.3) — [P03-base-operating-system.md](plans/P03-base-operating-system.md)

| Version | Milestone | Status |
| --- | --- | --- |
| **1.1** | Postus: goals to be determined at a later date. | Planned |
| **1.2** | Deborah Waxman pilots Void with runit, seatd, Btrfs, native `xbps-src` packages, and tested recovery. Compare glibc and musl. | Planned |
| **1.3** | Stubby proves repeatable live-media installation, one-command activation, and a terminal-only profile for constrained hardware. | Planned |

## Keyboard work · [P40](plans/P40-keyboard-actions.md)

Side work with component versions in seven milestones. P40 holds the order
and each component plan holds its slices. No Tamlinux release waits for it.
Say "Do the next work slice for <repo>" to continue.

## How a milestone is done

A milestone is done when its plan's acceptance checks pass and Fred has
accepted the result at the required stage for the exact candidate. Test, Run,
and Release each require their own instruction. Update the plan and
roadmap together, and update `VERSION` when preparing a new candidate.

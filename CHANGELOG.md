# Changelog

All notable changes to Tamlinux are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html)
as defined in [`VERSIONING.md`](VERSIONING.md).

## [0.9.5]

- Every component now uses `lua5.5` in its Makefiles, shebangs and scripts across Alpine, Arch, Gentoo and Void.
- tam-atom 0.6.38: standard window header and close X, document, list and character-grid widgets, sticky hover and click-locked scrollbars, modal dialogs, and live theme reload via inotify.
- tam-edit 1.7.1: shared terminal interface and windowed mode on the character grid; `--tui` and `--gui` choose explicitly.
- tam-file 0.4.3: collapsible explorer redesign and windowed mode with the standard header.
- tam-view 0.5.2, tam-keys 0.3.11, tam-math 0.1.7 and tam-taos 0.2.3: windowed startup with the standard header; `tam-view` installs a `.desktop` entry and prompts for a file from a menu.
- tam-balm 0.7.0 and tam-pane 0.9.36: `Meta+Grave` switching over `TAM_BALM_LINK_FD`, login password display covers, sleep/idle locking and power commands in Go, `tam-last` swallowing for tiled GUI launches, workspace tags on launch notices, and clipboard rejection fix.
- tam-hide 0.5.0: idle and sleep locking across all four rootstocks plus `tam-hide --tui`.
- tam-twig 0.4.112: `Meta+Grave` text mode, offline User Guide browser, Quick Launch modal editor, Settings Find filter and grouped rail, consistent dock pin/toggle clicks, cross-output empty-bar dismissal, live theme reload, and `tam-workshop-showcase` launching `tam-file --gui` directly.
- tam-last 0.3.31: standard close X, active theme palette, and live `SIGUSR1` theme reload.
- tam-lets 0.4.4: standard close X, dock pin handling, and column-aligned agents rail.
- tam-knox 1.4.0: reloads shared key files in the running workbench.
- tam-stem 0.3.47: windowed `tam-open`, `TAM_BALM_LINK_FD` handoff, atom and `tam-last` theme templates with live reload, and zombie-safe `tam-workshop` process checks.
- libtam 0.63.0: text-or-window selection, shared keys, unwrapped Markdown and source readers, and `tam_sv_list_contains`.
- tam 0.124.8: Grow builds windowed programs with `tam-atom`, fixes B8 desktop checks and running-version prune protection, describes `tam-pane` as a tiling Wayland compositor, and accepts `tam-alot` `f95a1347aaf7`.
- tam-moon 0.9.1: restores `recommend = "lua"` in `tools/compare-script`.
- Delivery: `deliveries/tamlinux-0.9.5.json`. `tam-alot`, `tam-clam`, `tam-clif`, `tam-dump`, `tam-glot`, `tam-grid` and `tam-ring` changed only for `lua5.5`.

## [0.9.4]

- tam-twig 0.4.100: the dock is now Glance. Workspaces are at the left, the clock, weather and tides in the middle, and a gear at the right in place of Overflow. The gear's page has every control. The Go menu opens its sections on hover, grows to the full display and has a System section. The version opens a list of the components and their notes.
- tam-pane 0.9.35: a program's window frame opens as soon as you launch it, with a loading message if the program is slow. The Set desktop mode is now called Tuple and the Omarchy mode Wend.
- tam-balm 0.4.12: a Go menu at the far left of the status line (click Go or press Meta+Space) runs programs, starts the desktop or quits to the shell. The status line also has a clock with a calendar, each display's tags, the version and a close button. Meta+Left and Meta+Right move between displays.
- tam-file 0.3.16: copy, move, paste and rename files, with progress and a Stop button. Delete moves a file to Compost, and you can restore it from there.
- tam-view 0.4.24: shows the text of PDF and Word files on the console.
- tam-clif 0.6.5: Gmail can sign in with a token instead of an app password.
- tam-lets 0.4.3: weather, tides and agents show words beside their icons, and no longer keep a processor core busy.
- tam-ring 0.4.11 and libtam 0.57.0: copies of passwords and keys no longer stay in freed memory.
- tam-stem 0.3.40: terminals draw emoji on every rootstock. The new tam-launch-times lists how long programs take to open. Fixes tam-open, tam-meter, tam-monitor and tam-boot.
- A program in ~/.local/bin now comes before the packaged one everywhere, also in the desktop's services. Remove it to return to the packaged one.
- tam-last 0.3.29 shows the Tamlinux tree behind its text. tam-clam 0.5.4 shows the frame of a program you type at once.
- tam-atom 0.6.30, tam-dump 0.5.5 and tam-keys 0.3.9: small fixes to closing windows, the shared terminal interface and the name of the terminal key binding.
- tam 0.124.2: Grow installs the emoji font and the component list that the dock shows, and new installs put ~/.local/bin first.
- tam knowledge 0.191.3: the Guide names all four rootstocks, with Alpine preferred, and compares them.
- Delivery: `deliveries/tamlinux-0.9.4.json`. The components not named here changed only in how they build.

## [0.9.3]

- Logging in on a text console now starts tam-balm with a tam-clam prompt. Closing the last terminal returns to the login shell. To turn it off, create the file ~/.config/tam-balm/no-autostart.
- Backdrops show the Tamlinux tree. Theme background and preview images are gone, with the commands and menu rows that set them, so the install is much smaller. Your own background files are kept but no longer read.
- tam-twig 0.4.83: a new Go menu with Quick Launch, search and power actions. Screenshots use our own tam-shot and tam-pick instead of grim and slurp.
- tam-pane 0.9.24 and tam-balm 0.4.5: the tree wallpaper, and an easy way out if tam-balm hangs on the console.
- tam-stem 0.3.34: About shows the cultivar, version and rootstock, and works from any path.
- tam 0.121.2: Grow sets up the console login, measures what it installs, checks feature prerequisites, trims Arch programs and no longer asks for grim or slurp.
- tam-glot 0.1.3: fixes reading some DOCX files and inline content.
- tam-lets 0.3.4: the agent usage collectors share one helper.
- tam knowledge 0.191.2: the Guide no longer describes theme backgrounds or previews.
- Delivery: `deliveries/tamlinux-0.9.3.json`. Components not named here keep their 0.9.2 pins.

## [0.9.2]

- Weather, agents, system information, the calendar and Monitors now run in processes of their own, as tides does. One that stops or hangs does not take the dock with it.
- tam-lets 0.3.3: the five new applets, and cheaper scans of agent usage.
- tam-twig 0.4.79: the dock hands those panels to tam-lets, saves applet settings, and marks a display focused only when it is. The workshop shows the dock designs Today and Quiet, with Meta keys.
- tam-pane 0.9.22: a window dragged with Meta and the left button lands where the outline shows, also on another display. A panel that changes size keeps the control under the pointer. A nested desktop gets the Meta keys.
- tam-atom 0.6.29: panels stay open while a drop-down list has the keyboard, keep their old picture until the new size arrives, and update tooltips in place.
- tam-stem 0.3.30: tam-workshop (new) tries designs on the desktop or as text in a terminal.
- tam-glot 0.1.2 (new): converts DOCX, PDF, PPT and PPTX to text, Markdown, HTML, CSS or PDF. It is an early preview.
- tam-taos 0.2.2 (new): a graphical PDF viewer. Start it from a terminal.
- tam-file 0.3.13: Name, Size, Created and Updated columns; click a heading to sort.
- tam-knox 1.3.0: with the keys in Changes, the repositories fold away and one tab shows the whole chosen file.
- tam-clif 0.6.4: reads the shared key file, and --binds lists its keys.
- libtam 0.54.0: resizing panels, sortable column headings, power profiles.
- tam 0.119.1: Grow builds components together, so a fresh build is faster, and it builds tam-glot and tam-taos.
- tam knowledge 0.191.1: a Guide lesson on keyboard actions, and which bar widgets are now applets.
- tam-dump, tam-edit, tam-grid, tam-hide, tam-keys, tam-moon and tam-ring: faster rebuilds; they behave as before.
- Delivery: `deliveries/tamlinux-0.9.2.json`. Arch, Alpine, Void and Gentoo ask for Poppler, for tam-taos. Components not named here keep their 0.9.1 pins.

## [0.9.1]

- The dock can move: hold Meta and drag it with the left button to the top or bottom edge. An outline shows where it will rest, and your windows make room once.
- tam-lets 0.1.0 (new): the dock's applets, each in a process of its own, so one that stops or hangs does not take the dock with it. Tides is the first. The others are still part of the dock.
- tam-pane 0.9.11: the Caps Lock composer stays open when the mouse moves, PrtSc photographs it, and its text uses a real font at the display's own size.
- tam-twig 0.4.66: moves the dock and starts the applets.
- tam-atom 0.6.24: panels open at their final size on a scaled display.
- tam-knox 1.2.7: plain 1 to 0 pick a tab. R opens repositories and changes, E the explorer and C the commit graph. It builds on Alpine and Void with musl again, which stopped 0.9.0 there.
- libtam 0.51.0: the messages that the dock and its applets share.
- tam 0.117.0: tam-image-update works on a computer with one system, and a system started from USB can undo a failed update there. Grow builds tam-lets.
- Delivery: `deliveries/tamlinux-0.9.1.json`, first tested on Alpine. Components not named here keep their 0.9.0 pins.

## [0.9.0]

- Package Newport Beauty `0.9.0` (`deliveries/tamlinux-0.9.0.json`) for Test on Arch, the first 0.9 candidate, with the current `dev` heads of the components. `tam-grid`, `tam-last`, `tam-atom` and `tam-math` are unchanged. The [version notes](notes/tamlinux-0.9.0.txt) say what changes.
- `CULTIVAR` is Newport Beauty, and `dependencies.json` and `rootstocks.json` name it. Arch also asks for `isync`.
- `tools/fresh-clone.lua` checks every component from a fresh clone.

## [0.8.12]

- Package Bear Swamp `0.8.12` (`deliveries/tamlinux-0.8.12.json`) for Test on Arch, with fixes for the faults found in 0.8.11 and `tam-balm` `0.4.0`, the text console. `tam-moon` keeps its 0.8.11 pin; its newer commit changes only tests. The [version notes](notes/tamlinux-0.8.12.txt) say what changes.
- `dependencies.json` asks for `fzf` on Arch, `tzdata` on Alpine and `chrony` on Void and Gentoo.

## [0.8.11]

- Package Bear Swamp `0.8.11` (`deliveries/tamlinux-0.8.11.json`) for Test on Arch, with the current `dev` heads of the components. `tam-alot` keeps `962ec07`, which `tam-bud/source-build.json` names, and `tam-dump` is unchanged. The [version notes](notes/tamlinux-0.8.11.txt) say what changes.
- Gentoo with OpenRC is a supported rootstock for Bear Swamp in `rootstocks.json`.
- Alpine and Void no longer ask for the GTK portal. Tamlinux's own file picker serves file choosing there.
- Void needs fewer packages: `libgbm-devel` replaces `MesaLib-devel`, `binutils`, `gcc`, `make`, `patch`, `xz` and `groff` replace `base-devel`, and `linux-headers` and `dejavu-fonts-ttf` are gone. Text in fixed-width type uses Noto Sans Mono there.
- `packaging/alpine/chromium.lua` builds Alpine Chromium without the GTK requirement.
- On Alpine and Void, Chromium's graphics process no longer crashes under its sandbox: `packaging/alpine/pwrite.c` is preloaded by the Alpine repack and by the new Void package `chromium-tamlinux-pwrite`.
- The Arch Chromium recipe no longer requires `oo7`, which nothing started. Chromium still uses a password store if one is running. Without one, disk encryption is what protects saved logins.

## [0.8.10]

- The Gentoo base is glibc and declares Chromium from the temporary overlay again.

- Package Bear Swamp `0.8.10` (`deliveries/tamlinux-0.8.10.json`) for Test on Arch. Gentoo Linux with OpenRC is still in development.
- `tam-twig` `0.4.37` serves desktop notifications with history and Do Not Disturb, draws the volume and brightness display, uses Menu as Compose and sends file dialogs to the Tamlinux portal. `tam-clam` `0.4.14` fixes Tab completion and shows key hints, which `tam-last` `0.3.22` draws in a footer row. `tam-edit` `1.3.4` fails a save that would substitute letters.
- Find the icon font in Gentoo's folder, so bar and terminal icons are drawn, and report the font if it is missing.
- Drop `xdg-desktop-portal-gtk` from the Gentoo dependency groups; Tamlinux's own portal serves file selection.
- Declare Gentoo Portage dependency groups in `dependencies.json`, keep `gentoo-openrc` at `planned` in `rootstocks.json`, and drop `mirror` from `tamlinux-chromium-bin` `RESTRICT` so Portage fetches from local `GENTOO_MIRRORS`.
- Advance Gentoo-ready and 0.8.10-included component pins in `components.lock` (`libtam` `fc9adb1` / `0.32.3`, `tam-bud` `e7c50b8` / `0.98.5`, `tam-alot` `962ec07` / corpus `0.188.0`, `tam-edit` `f8f802a` / `1.3.4`, `tam-stem` `d147e90` / `0.3.15`, `tam-last` `4dd50b1` / `0.3.22`, `tam-atom` `7cd6960` / `0.6.6`, `tam-clam` `56c5835` / `0.4.14`, `tam-knox` `046c72b`, `tam-hide` `c102b02` / `0.3.7`, `tam-twig` `dba7c67` / `0.4.37`, `tam-ring` `cb0f839`). `tam-bud/source-build.json` names the same `tam-alot` revision.
- Other components, including `tam-pane` (`0.8.47`), remain at their `0.8.9` pins.

## [0.8.9]

- Support Void Linux with runit in `rootstocks.json` for Bear Swamp, using the exact 21 component pins accepted on `slowhp` (`rehearsal/0.8.9-void`, `138cfaf`).
- Update `tam-bud` (`0.94.4 / 0.166.8`, `a6b6379`): guided Grow for Void XBPS and runit, offline Void installation help (including network/Wi-Fi notes), nullable hardware identity handling, clean Void login prompt lines, exact Void network link undo, and restart guidance before the first Void desktop.
- Update `libtam` (`0.31.2`, `0574771`) with the shared Compose and dead-key matcher in `libtam-keymap` (38 Latin alphabets, installed by `make install`), and move Compose matching to `libtam-keymap` in `tam-atom` (`0.6.4`, `eaf35c2`), `tam-last` (`0.3.20`, `941bca5`), `tam-twig` (`0.4.30`, `6ed85f1`), `tam-keys` (`0.2.9`, `e06a891`), `tam-math` (`0.1.3`, `77d997a`), and `tam-ring` (`0.4.4`, `48b4834`).
- Update `tam-stem` (`0.3.13`, `3d9fc01`) and `tam-twig` (`0.4.30`, `6ed85f1`) to run desktop sessions and command routing under runit, with native Compose input and desktop file/settings portals in `tam-twig`.
- Update `tam-pane` (`0.8.47`, `b032a48`) to keep GTK file choosers open on sidebar tooltip edges, forward ordinary keys from an active input method, type accented letters with Caps Lock, allow copy while an input method is running (B54), and guard optional DRM formats for older libdrm.
- Update `tam-atom` (`0.6.4`, `eaf35c2`) and `tam-last` (`0.3.20`, `941bca5`) to find Void's Nerd Font symbols folder, end pending Compose/dead-key sequences on Enter, and type letters that cannot take a pending accent; `tam-last` keeps the program's exit status when its window ends.
- Update `tam-ring` (`0.4.4`, `48b4834`) to exit cleanly when the compositor closes at logout, and recognize musl libc and check `readelf` exit status in CLI/polkit tests across `tam-clif` (`0.5.5`, `bf7e79c`), `tam-file` (`0.2.4`, `d4462b5`), and `tam-ring`.
- Other components remain at their `0.8.8` pins (`tam-alot` stays at `a244186` to match `tam-bud/source-build.json`).

## [0.8.8]

- Update `tam-bud` (`0.91.10 / 0.166.4`, `ff7642c`): install, verify, roll back and uninstall on Alpine Linux with OpenRC, with a guided `make install` from the Internet source and the Tamlinux welcome at the login prompt. On every rootstock, `tam grow rollback` undoes an interrupted installation, `tam grow resume` finishes one, an undone first installation can be repeated, copies left by killed installations are removed, and an update finds a newer cultivar when source clones already exist. `tam grow help` reads the installation help without a network. `hi`, `hello` and `start` work in every login shell. A greeting after console and SSH logins remembers the last one, and replaces an unedited Alpine `/etc/motd`.
- Update `tam-twig` (`0.4.27`, `615752b`) to start the desktop after a session service failed at logout, and to run the session, menu, logout, suspend and sleep lock without systemd. Update `tam-stem` (`0.3.12`, `1ecc6c2`) to start from an OpenRC console and to launch the browser, restart and shut down without systemd.
- Update `tam-atom` (`0.5.3`, `21f2a20`) to report a closed compositor connection and find fonts in Alpine folders, `tam-last` (`0.3.14`, `4d8fa24`) for the same folders, and `tam-pane` (`0.8.42`, `81cfea8`) and `tam-clif` (`0.5.3`, `926c8b5`) to build on musl.
- Declare Alpine packages for Bear Swamp in `dependencies.json`, including NetworkManager for the network menu and Wi-Fi. List Alpine as a supported rootstock for Bear Swamp in `rootstocks.json`.
- Other components remain at their `0.8.7` pins.

## [0.8.7]

- Update `tam-bud` (`0.90.4 / 0.166.4`, `c8b783c`): fix B9 so `tam look` and `tam grow preflight` warn about `nouveau.atomic=1` even when `/sys/module/nouveau/parameters/atomic` is unreadable without root (`0.90.3`), and update the Internet, local Ethernet link, and offline removable media installation instructions and `README-OFFLINE.txt` template for Lua 5.5 + `tam-moon` bootstrap and `repos/*.bundle` paths (`0.90.4 / 0.166.4`).
- Package Bear Swamp `0.8.7` (`deliveries/tamlinux-0.8.7.json`); other bespoke components remain at their verified `0.8.6` pins (`libtam` `80e9fd0` and `tam-alot` `a244186` match `tam-bud/source-build.json`).

## [0.8.6]

- Retire LuaJIT across Tamlinux (Plan 73, D310): every component's commands, desktop helpers, Grow and tests run on Lua 5.5 (`libtam` `0.30.3` `80e9fd0`, `tam-alot` `0.166.4` `a244186`, `tam-stem` `0.3.7` `71b9d89`, `tam-twig` `0.4.22` `029317e`, and build and test tooling in the other components), and all components adopt the tam-idol 1.8.1 standard.
- Add `tam-moon` (`0.8.0`, `393361e`) to `components.lock` right after `libtam`; it installs `tam-moon` and `/usr/lib/lua/5.5/{ffi,bit}.so` (Plan 74).
- Update `tam-bud` (`0.90.2 / 0.166.3`, `c5962e2`): Grow builds and stages `tam-moon` with optional handling for older cultivars, `tam grow apply` verbosity levels (`0.88.0`), container-aware guided installs with `--build-user` (`0.89.x`), Void detection, Guide pages for the Podman trial, and the revised Welcome page.
- Package Bear Swamp `0.8.6` for M7.

## [0.8.5]

- Update `tam-pane` (`0.8.41`, `0092f4f`) to select the GPU with connected display(s) on multi-GPU hosts (`tp_session_select_gpu_at`, plus optional `TAM_PANE_DRM_DEVICE` override) instead of refusing secondary GPUs (fixes `MacBookPro11,3` without `modprobe.blacklist=i915`).
- Update `tam-bud` (`0.87.0 / 0.165.0`, `5d53c9b`) with searchable Go launcher, task help, guided Welcome, interactive tour (`0.86.0 / 0.164.0`), plus K80 hardware diagnostics in `tam look` and `tam grow preflight`/`guide` and synchronized Volume 0 / `docs/install-help.txt` offline help for all 11 observed Bear Swamp blockers.
- Update `tam-clam` (`0.4.9`, `9face65`) with Welcome, Go, and prompt help, and `tam-stem` (`769b5e4`) shipping `/usr/lib/modprobe.d/50-tamlinux-nouveau.conf` (`nouveau.atomic=1`) and Bash shortcuts for Welcome, Go, and task help.
- Package and deliver Bear Swamp `0.8.5` (`deliveries/tamlinux-0.8.5.json`) for M6 / K80 verification.

## [0.8.4]

- Refresh `components.lock` to the verified post-P35/D308 `dev` heads: `libtam` (`0.30.2`, `a5b61e1`), `tam-bud` (`0.85.0`, `e7b845d`, pinning `libtam 0.30.2` and updating Bear Swamp plan/ROADMAP docs), `tam-stem` (`0.3.5`, `86ecd44`), `tam-last` (`0.3.13`, `cdccfa1`), `tam-pane` (`0.8.40`, `0e47877`, completing D308 wlroots test-server retirement and fixing B51 cross-monitor Go focus and B52 freed capture reads), `tam-hide` (`0.3.6`, `537dc52`, fixing stuck modifier keys), and `tam-twig` (`0.4.21`, `2673b5a`, explicit integer FFI file modes, shared `tam.*` Lua modules, and repaired `tests/smoke.lua`).
- Package and deliver Bear Swamp `0.8.4` (`deliveries/tamlinux-0.8.4.json`) for M5 / K79 live `tam-pane 0.8.40` display checks and PC/Mac hardware breadth verification.

## [0.8.3]

- Harden `tam chop` in `tam-bud` (`0.84.11`, `f682a01`) and `rootstocks.json` to preserve Mac connectivity and hardware packages (`b43-firmware`, `broadcom-wl`, `broadcom-wl-dkms`, `dkms`, `linux-headers`, `linux-lts-headers`, `mbpfan`, `mbpfan-git`, `zram-generator`), protect installed Broadcom Wi-Fi packages in the safety floor, and preserve `luajit` and `/usr/share/tamlinux/lua` when keeping `/usr/bin/tam` (K78).
- Land the three bare-Arch follow-ups from the `0.8.2` `macprosm` pilot: add `brightnessctl`, `pipewire-pulse`, and `pipewire-alsa` to Bear Swamp's `arch-systemd` runtime group (`dependencies.json` and `tam-bud/grow/arch-packages`), and update `tam-twig` (`0.4.19`, `6e65043`) to fix `test-battery` `O_CREAT` (`0x441`) and `session-owner.lua` variadic `open()` lock mode (`0600`).
- Align `components.lock` with P35 Phase 1 dependency reductions (`libtam` `0.30.1` `aecb514`, `tam-pane` `0.8.32` `62daed4`, `tam-hide` `0.3.5` `69d3e12`).

## [0.8.2]

- Update `libtam` (`0.30.0`, `bfddb3d`), `tam-alot` (`05f1620`), and `tam-bud` (`0.84.4 (0.163.1)`, `9171e28`) onto the shared `tam.*` LuaJIT modules, with Grow source acquisition and verification across Internet, Ethernet SSH local link, and disconnected removable media (`fetch`, `check-sources`, `pack-media`, `serve`) plus guided `make` / `make install` installation (`tam grow guide`), bare-rootstock static LuaJIT module staging, `LUA_PATH` export, and cultivar `/usr/share/tamlinux/lua` staging, safe cancellation, step-specific recovery guidance, optional `--essential-only` build without Volume 1, and synchronized Volume 0 / `docs/install-help.txt` documentation.

## [0.8.0]

- Start the `0.8` **Bear Swamp** cultivar series (`VERSION`, `CULTIVAR`, `rootstocks.json`, `dependencies.json`, and `plans/P34-bear-swamp.md`).
- Update `tam-bud` (`0.81.0 (0.161.1)`, `8aab247`) with the HTML template system for generated Guide views and Bear Swamp `0.8.0` cultivar test coverage.
- Update `tam-stem` (`3d2e691`) with the D294 cultivar validation table for Bear Swamp `0.8.0`.
- Update `tam-pane` (`1849b7e`) and `tam-twig` (`4735397`) with Bear Swamp `0.8.0` preparation notes (`tam-alot` stays pinned at `3a14604` to match `tam-bud/source-build.json`).

## [0.7.27]

- Isolate the tam-stem font checks from the workstation's font settings.
- Check the tam-bud essential corpus install in its own staging directory.
- Pass one window address when the desktop test closes its terminals.

## [0.7.26]

- Update `tam-pane` (`0.8.30`, `a685ff9`) with its own native Wayland server, scene and protocol objects, dropping the `wlroots`, `libwayland-server`, Pixman and `xkbcommon` links, and declare its Mesa, libglvnd, libinput and libdrm dependencies (`dependencies.json`).
- Update `libtam` (`0.29.1`, `118546f`) to keep recycled wire IDs and pending writes consistent.
- Update `tam-atom` (`0.5.1`, `6a29775`) to wake redraws on release and answer pending configures.
- Update `tam-file` (`0.2.2`, `f68c5fe`) with the directory browser: scanning, sorting, filtering, navigation and history.
- Update `tam-stem` (`0.3.4`, `cd97f99`) with `tam-theme-set-templates` in LuaJIT, its data path written so Grow can install it, and a faster test harness.
- Update `tam-twig` (`0.4.17`, `26f4d10`) to launch bare menu actions again, return at once from failed captures, and remove Python.
- Update `tam-bud` (`0.80.4 (0.161.1)`, `9d98411`) so Grow selects compositor dependencies from the pinned `tam-pane` and accepts the LuaJIT session owner, and `tam-alot` (`0.161.1`, `3a14604`) with the Mesa page and the Background knowledge page style.

## [0.7.25]

- Update `libtam` (`0.29.0`, `ca06c47`) with compositor-mode KMS, atomic apply, `libtam-keymap.a`, `libtam-session.a`, `libtam-wire.a` (with Wayland XML scanner and xdg-shell/viewporter/fractional-scale wire tables), zero-alloc KMS property grouping, and synced man3 headers.
- Update `tam-pane` (`0.7.59`, `2a33fa5`) with the P6 native KMS/DRM/EGL/GLES2/`libtam-wire` backend, nested backend on `libtam-wire`, lazy scene occlusion culling, damage coalescing, zero-alloc KMS pageflip, HW cursor plane, and fullscreen direct scanout.
- Update `tam-atom` (`0.5.0`, `2bd913d`), `tam-last` (`0.3.13`, `b9f6404`), `tam-stem` (`0.3.1`, `825cdfa`), `tam-bud` (`0.80.2 (0.160.1)`, `2058250`), and `tamlinux` (`dependencies.json`) for Plan 69 plain JetBrains Mono + Symbols Nerd Font Mono fonts.
- Move the graphical session from `tam-stem` (`0.3.1`, `825cdfa`) to `tam-twig` (`0.4.15`, `1a359ea`) (D303), port remaining `tam-stem` commands, theme engine, session helpers, browser hosts, skills, and proof workers to LuaJIT, and update `tam-bud` Grow (`0.80.1`) to place the session from `tam-twig` and remove Python scripts.
- Update `tam-alot` (`0.160.0`, `905b44a`) with Volume 1 corpus review, AI coding harness CLIs, GLES2/GIMPLE/SIMPLE/RTL/UB/LTO/PGO glossary pages, and `tam-pane` compositor sweep.
- Update `tam-ring` (`0.4.0`, `3e1a3f6`) with OAuth authorization code exchange/storage, `access`, and `renew`; update `tam-clif` (`0.5.2`, `5320ecc`) with attachment picker and outbound safety; advance `tam-dump` (`0.5.0`, `cec098a`).

## [0.7.24]

- Update `tam-pane` (`6b4c77c`) to apply night light 1D LUTs directly on output state sized to `wlr_output_get_gamma_size()` for GLES2/DRM with clean headless fallback.
- Update `tam-twig` (`4de281f`) to close the menu before deferred action launch (fixing Capture menu screenshot/picker races) and add native `themes` and `backgrounds` menu providers.
- Update `tam-stem` (`3c34d94`) to strip stale `monospace` `<match>` rules from `~/.config/fontconfig/fonts.conf` in `tam-font-set` and restore `style.theme` and `style.background` in `menu/default.jsonc`.

## [0.7.23]

- Update `tam-pane` (`0.4.15`, `fd01dcf`) to log slow main-loop passes, slow frames, late presents, and failed commits, and add the Wayland output management client.
- Update `tam-last` (`0.3.12`, `9a0da0e`) to log long waits for frame done and free buffers, preserve selection on modifier keys, and clear selection highlight on terminal clear.
- Update `tam-stem` (`0.2.7`, `0710e68`) to send `tam-pane` messages to the journal, add monitor preview and desktop-mode support, rewrite compositor helpers and `dock_start` in LuaJIT, and resolve the seven suite failures.
- Update `tam-twig` (`0.4.12`, `b93c2c1`) for native dock widget parity across clock, weather, tides, keyboard, agents, sysinfo, monitor/display, version notes, and bar widgets.

## [0.7.22]

- Update `tam-bud` (`0.79.6`, `d5b347e`) to port `tam grow` and `tam chop` to LuaJIT and resolve the installed product data path in `tam-desktop-test` (resolving the 0.7.21 packaging blocker).
- Carry forward the unreleased 0.7.21 updates: `tam-pane` (`0.4.14`, `9307a5d`) Wayland pointer data drags, `tam-stem` (`0.2.6`, `8385adf`) native desktop acceptance battery, and Guide (`0.152.1`, `b04575c`) for the native Northern Torch desktop.

## [0.7.21]

- Update `tam-pane` (`0.4.14`, `9307a5d`) to support Wayland pointer data drags.
- Update `tam-stem` (`0.2.6`, `8385adf`) with the native desktop acceptance battery.
- Update `tam-bud` (`0.79.5`, `e02e04d`) so Grow verification respects systemd conditions for missing optional programs.
- Update the Guide (`0.152.1`, `b04575c`) to reflect the native Northern Torch desktop.

## [0.7.20]

- Update `tam-ring` (`0.3.3`, `ca586c0`) so `tam-ring-polkit.service` starts `tam-ring-polkit` from the installed `BINDIR`.
- Update `tam-bud` (`0.79.4`, `2361f13`) so `tam grow` moves component user units into `/usr/lib/systemd/user` with `WantedBy` drop-ins and `tam grow verify` checks unit placement and `Exec` paths.

## [0.7.19]

- Add native clipboard history watcher and selector panel in `tam-twig` (`0.4.12`, `90c70ff`) and route `tam-shell` clipboard commands with `Meta+Ctrl+v` binding in `tam-stem` (`d42fa57`).
- Add public `rootstocks.json` and `dependencies.json` for cultivar growth in `tamlinux` (`5285074`) and wire `tam-bud` (`0.79.3`, `f6484fd`) to read them from the pinned cultivar repository, aligned with Guide corpus `0.152.0` (`tam-alot` `f691936`).
- Port build generators, console welcome, and test/benchmark harnesses to LuaJIT across `tam-stem` (`1950640`), `libtam` (`4f860dd`), `tam-keys` (`bf5f95f`), `tam-dump` (`1ce3a52`), `tam-clam` (`1362d20`), `tam-edit` (`5011e61`), `tam-pane` (`098a9c6`), and `tam-view` (`9bbca4e`), carrying forward the untested `0.7.18` `tam-ring-polkit` PolicyKit agent (`tam-ring` `33af80c`, `tam-atom` `92491bb`).

## [0.7.18]

- Add native `tam-ring-polkit` PolicyKit authentication agent for `tam-pane` in `tam-ring` (`33af80c`), backed by `tam_dbus_export_async` and `tam_dbus_send` in `libtam` (`844e678`) and masked, wiped password input (`atom_entry_secret_set`) in `tam-atom` (`92491bb`).
- Update `tam-bud` (`0.79.3`, `8794257`) to pass `ATOM_PREFIX` and `atom_key` when building `tam-ring`, reject truncated wipe device paths, and align with Guide corpus `0.148.13` (`tam-alot` `961860b`).
- Update `tam-twig` (`0.4.11`, `b9e52d7`) so tide chart scroll events reach the containing panel, and `tam-clam` (`eed6437`) to keep shell help within portable C string limits.

## [0.7.17]

- Prune `efl`, `wl-clipboard`, `ffmpeg`, `xdg-terminal-exec`, and `gum` from Grow's Arch package prerequisites and remove legacy `arch-hyprland` contracts and helper scripts in `tam-bud` (`0.79.2`, `9da82eb`), alongside live-root transaction and `-B` bytecode fixes and Guide corpus `0.148.12` (`tam-alot` `b16e743`).
- Update `tam-stem` (`0.2.5`, `11c0f0c`) to replace `ffmpeg`, `xdg-terminal-exec`, and `gum` with native helpers and remove remaining legacy Hyprland, Foot, Quickshell, and UWSM code.
- Update `tam-keys` (`0ff00e9`) to remove the legacy EFL backend and build Ta-only.
- Update `tam-twig` (`0.4.10`, `f8c7952`) with desktop modes and window previews in the bar and drop `TAMLINUX_HYPRLAND_VERSION`, and update `tam-pane` (`d77b473`) to coordinate desktop tag selection across displays.

## [0.7.16]

- Update tam-twig, tam-atom, and tam-pane: add Go to the bar and empty desktop, let Go, Start, and Quick Launch grow to fit the display, improve version notes, keep steady tooltips on unchanged text, allow passive tooltips on disabled widgets, and include dock panel lifetime fixes.
- Finish the Foot cutover in tam-bud (0.79.1) and tam-stem: register tam-last as the fresh-profile default for xdg-terminal-exec while preserving explicit user terminal preferences, drop Foot from mandatory source-install checks, declare luajit as a Grow build prerequisite, and hide the Hyprland-backed Touchpad and Touchscreen toggles in the native menu.
- Add `tam chop` in tam-bud to plan and execute bare Arch rootstock stump cuts safely (dry run by default, protected core safety floor, Snapper rollback point, and optional `--self` and `--archive-user-config`).
- Update tam-keys for native tam-pane keybinding lookup, tam-view 0.4.11 to preserve previous terminal output on empty pipelines, libtam (`170fe12`), tam-alot (`7148ae1`), and tam-file (`8112df4`).

## [0.7.15]

- Update libtam to 0.24.1 and tam to 0.78.0 with retained HTML reader layout. Pin the 0.147.4 corpus and use libtam's pinned entity table during corpus validation.
- Remove retired Hyprland commands, session files, hooks, and service from tam-stem. Move the stem test suite to LuaJIT and remove the test for the retired Hyprland logger.
- Update tam-twig to 0.4.8 and tam-atom to 0.4.17. Show dock indicator icons and open panels on hover until pinned. Exercise hover and panel input in tam-pane's headless seat harness.
- Update tam-clif to 0.5.1 with sidebar search, multi-select, compose templates, Drafts persistence, and editor handoff. Update tam-ring to 0.3.2 with PKCE and an authorization command.
- Update tam-dump to 0.5.0 with binary diff and entropy analysis and tam-math to 0.1.2 with calculator layout refinements. Improve scrollback keys in tam-last, shell highlighting in tam-edit, and default aliases in tam-clam.

## [0.7.14]

- Update `tam-stem` to 0.2.3 (`1046335`): own the graphical session via a named systemd user scope and target (`tamlinux-session.target`), replace the wlr capture portal with the native Tamlinux capture portal (compositor grant, Ta consent, screenshots, and PipeWire streams), route desktop clipboard actions through `tam-twig`, and clean up retired Quickshell tests.
- Update `tam-twig` to 0.4.6 (`cab5279`, replacing `tam-dock`): add native clipboard commands and launch dock desktop entries inside the session app scope.
- Update `tam-bud` to 0.76.4 (`57c0baf`): stage and verify the native systemd session, capture portal, and staged `tam-twig` clipboard without requiring UWSM or `xdg-desktop-portal-wlr`.

## [0.7.13]

- Update `tam-dock` to 0.4.5 (`9cebb52`): keep the current bar row stable on pointer hover when revealing inactive indicators would exceed the bar width and force Overflow under the pointer.
- Update `tam-bud` to 0.76.4 (`d2a61f9`): declare `wl-clipboard` in `grow/arch-packages` and verify `wl-copy`/`wl-paste` in `grow/preflight.py` so screenshot clipboard paste works out of the box.

## [0.7.12]

- Update `libtam` to 0.21.0 (`7d1643e`) with native D-Bus integration (`libtam-dbus`) and stage it in `tam-bud` `grow/build.py`.
- Update `tam-dock` to 0.4.4 (`660cbfc`): port tray, Bluetooth, network, and power integrations to native D-Bus (replacing the `bluetoothctl` parser that crashed on hosts without a Bluetooth adapter) and replace `json-c` with `libtam` JSON.
- Update `tam-bud` to 0.76.3 (`155ed81`): install the Guide knowledge corpus under `/usr/share/doc/tamlinux/knowledge` (alongside `/usr/share/doc/tamlinux/tldr`) so `/usr/bin/tam` resolves the corpus out of the box.

## [0.7.11]

- Start the native tam-dock session by default and remove Hyprland, hyprbars, and hypridle from the Arch prerequisite checks. Use tam-pane 0.4.12 for native idle display blanking and suspend.
- Retire the legacy desktop launcher, reload hooks and provider defaults. Manual lock and pre-suspend locking use tam-hide.
- Clipboard history, emoji and image pickers, notifications and history, reminders, media transport keys, and the graphical authorization prompt await native replacements. The mirror, window gaps and one-window ratio actions are deferred.
- Update tam-bud to 0.76.2 and tam-stem to 0.2.2, carrying the preceding command consolidation into the new scion.

- Separate executable code out of `tamlinux` so this repository is strictly responsible for cultivar version pinning (`VERSION`, `CULTIVAR`, `CHANGELOG.md`, `components.lock`, `deliveries/`, and `notes/`).
- Extract workstation commands, desktop session/theme/menu assets, and `tam-file-select` + `tam-journal` (from retired `tamlinux-tools`) into `tam-stem` 0.2.0 (`7bd6503`), with all Quickshell UI and QML plugins removed in favor of `tam-dock`.
- Migrate the scion grow/preflight/layout/transaction/verify/rollback engine and active rootstock/candidate tools (from retired `tamlinux-packages`) into `tam-bud` 0.75.0 (`d83ecf3`), wired behind `tam grow`, `tam install`, and `tam rollback`.
- Migrate historical cultivar delivery records (`deliveries/`) and version notes (`notes/`) from `tamlinux-packages` into `tamlinux`.

## [0.7.10]

- Build and ship `tam-math` 0.1.0 (simple, scientific, and 1D/2D/3D graphing calculator), linked against locked `tam-atom` and `libtam`, and bind `Meta + M`, the Calculator key, and Quick Launch Calculator to open `tam-math`.
- Update `libtam` to 0.20.8 (man3 pages, examples, B7 split-key fix) and `tam` to command 0.73.0 (corpus 0.146.1).
- Update `tam-atom` to 0.4.14 (polygon/canvas widget, caret entry insertion), `tam-clif` to 0.4.1 (JWZ threading, intent dispatch, attachments), `tam-dock` to 0.3.11 (native display, tray, and power modules; seat-safe progressive icons), `tam-grid` to 1.2.0 (sort keys, 16-byte cells, streaming JSONL), `tam-last` to 0.3.8 (Noto Sans Devanagari fallback), `tam-pane` to 0.4.10 (three-zone sibling drag-drop split/swap and live drop-zone highlight), and `tam-view` to 0.4.9 (in-place scroll repaint, B4).
- Refresh pinned revisions for `tam-clam` 0.4.7, `tam-dump` 0.4.0, `tam-edit` 1.3.2, `tam-file` 0.1.1, `tam-hide` 0.3.3, `tam-keys` 0.2.7, `tam-knox` 1.1.10, `tam-ring` 0.2.1, and `tamlinux-tools` 0.1.3.

## [0.7.9]

- Build and ship tam-atom 0.4.10, tam-clif 0.1.4, tam-dock 0.2.5, tam-dump 0.4.0, tam-file 0.1.1, and tam-ring 0.2.1 from locked sources. The dock links against the locked tam-atom and libtam builds.
- Update libtam to 0.20.7 and tam to command 0.72.3 (corpus 0.141.1).
- Update tam-clam to 0.4.7, tam-edit to 1.3.2, tam-grid to 1.0.6, tam-hide to 0.3.3, tam-keys to 0.2.7, tam-knox to 1.1.10, tam-last to 0.3.7, tam-pane to 0.4.10, and tam-view to 0.4.8.

## [0.7.8]

- Default bare `tam-desktop` and `start` (v0.3.3, item `a`) to `tam-pane`, keeping `tam-desktop hyprland` available for recovery (`21a3b3f`), and support `DELIVERY_OUT` in `Makefile` `source-delivery` to prevent GNU Make directory banners from corrupting delivery manifests.
- Upgrade `libtam` to `0.15.2` (`facae66`): wrap long Markdown and HTML table cells across multiple lines in `libtam-render` while preserving inline styles and hyperlinks instead of truncating with ellipses.
- Upgrade `tam-knox` to `1.1.7` (`63f06d4`): rebuild against `libtam 0.15.2` for wrapped table cells with regression coverage.
- Upgrade `tam-last` to `0.3.2` (`845a159`): add daily-use polish (`0.3.1`: procedural Powerline/git/sextant symbols, OSC 9;4 top-edge progress strip, `Ctrl+Shift+S` scrollback UTF-8 save, foreground-process `confirm-close` guard) and a theme-aware client-side header bar (`0.3.2`: live OSC/`/proc` title, `↑N` scrollback badge, procedural `×` close button, `header = yes|no`).
- Upgrade `tam-clam` to `0.4.1` (`b71623a`): record Tamlinux 0.7.0 dogfooding (`0.4.0`) and implement remaining POSIX.1-2024 shell options (`-v`/`verbose`, `-b`/`notify`, `-h`/`hashall`, `-o ignoreeof`).
- Update `tam` (`d76a84d`, command `0.72.0`, corpus `0.141.1`): update `tam-start` guide sample output and refresh corpus indexes to match `start 0.3.3` defaulting to `tam-pane`.

## [0.7.7]

- Upgrade `tam-pane` to `0.4.5` (`3343910`): add P5 frame-clock animations and battery gate (`0.4.4`, off by default), drop-to-split for Meta-dragged tiled windows (`0.4.5`), and `tp.focused_window()` in the Lua API.
- Make `Meta + C` and `Meta + V` terminal-aware in `tam-pane.lua` using `tp.focused_window()`, and harden `tests/check-all` (`XDG_RUNTIME_DIR` isolation and process-group reaping) and `tests/test-battery` dry-run isolation.
- Update `tam-clam` (`1943fdf`): read the Wayland/X11 system clipboard on `Ctrl + V` with internal clipboard fallback.
- Upgrade `tam-knox` to `1.1.6` (`2f06387`): word-wrap diff display panels by default in Unified and Side-by-Side modes and add the `w` / `W` `toggle-wrap` widget.
- Update `tam` (`6524a84`, command `0.72.0`, corpus `0.141.0`): add the Desktop-to-Typography curriculum (`0.140.0`), Northern Torch `tam-pane` trial docs, Clipboards and copying teaching series (`0.141.0`), glossary hub updates, and corpus coverage repairs.

## [0.7.6]

- Package `tam-keys` 0.1.9 (EFL Keybinding Explorer and Text Macro Manager) in the source install, declare its `efl` Arch prerequisite, and launch it centered (1040×720 floating) on `Meta + K` under `tam-pane` while keeping the Quickshell fallback under Hyprland.
- Upgrade `tam-pane` to 0.4.3 (`9688bc8`): implement `zwp_keyboard_shortcuts_inhibit_manager_v1` for safe `tam-keys` Capture Mode, add P5 Dual-Kawase backdrop blur with damage tracking (off by default), allow direct same-UID clients exclusive OVERLAY keyboard focus, and confirm one-handed chords with the opening key.
- Upgrade `tam-knox` to 1.1.5 (`912f284`): add guidance sorting and open-file disk refresh, group guidance keys by chord prefix, and lead guidance rows with the active sort column.
- Keep `SHELL` valid in `/etc/shells` for `tam-clam` and `pkexec`.

## [0.7.5]

- Package tam-pane 0.4.1. Keep focus-follows-mouse enabled and prevent
  slash and other release-bound macro keys from repeating in applications.
- Open new default Dwindle windows to the right or below within 8 logical
  pixels of the tile midpoint on the split axis.
- Include optional rounded corners and drop shadows, off by default.

## [0.7.4]

- Fix the cultivar name displayed before the console login prompt (`/usr/lib/issue.d/70-tamlinux.issue`) and in installed cultivar metadata (`/usr/lib/tamlinux/current/share/tamlinux/cultivar`) by updating `CULTIVAR` from `KBN WB` to `Northern Torch`.
- Add a build-time `VERSION`/`CULTIVAR` consistency guard in `src/desktop/install-product.py` (with unit tests in `tests/test_product_install.py`) so mismatched or stale cultivar names fail the build immediately.

## [0.7.3]

- Wire Northern Torch Stage 2 (Milestones 11–14) onto `tam-pane` while retaining Hyprland fallback until Stage 3: `tam-system-sleep-lock` polls `tam-pane msg lock_state`, `tam-toggle-nightlight` uses native gamma IPC, capture scripts and `Meta+Print` color picker use native `freeze`/`capture`/`pixel` IPC, ten laptop/clamshell/input/window commands speak `tam-pane` IPC, and `tam-pane.lua.tpl` + `tam-restart-hyprctl` apply and live-reload theme borders.
- Upgrade `tam-pane` to `0.3.0` (`2de3b52`, adding Milestone 11–14 IPC plus P4 dogfood baseline and R1–17 hardening: cross-keyboard modifier grouping, full Lua 5.5 pattern validation, UTF-8-safe truncation, async nested scale discovery, and NULL guards).
- Upgrade `tam-hide` locker to `0.3.1` (`9d4fe8b`, carrying cross-VT `AUTH_HANDOFF`/`lock_confirmed` fixes and zero-flag auto-discovery).
- Update `tam-last` (`673777d`) to honor synthetic modifier masks with Right Alt held.

## [0.7.2]

- Supersede the unshipped 0.7.1 candidate after retiring the dead
  `tam-bundle` backend and test in `tamlinux-packages`, carrying forward
  all 0.7.1 desktop and `tam-pane` changes below.

## [0.7.1]

- Launch either compositor from a text console with `tam-desktop hyprland`
  or `tam-desktop tam-pane`. Compare startup and idle memory with
  `tam-session-bench`.
- Enable pointer focus and the green border on tam-pane. Use
  Meta+right-drag to move a window between displays or Meta+right-click
  on the empty desktop to open Start.
- Prepare saved macros for tam-pane startup and guard paste against
  a change of focus.
- Show and select native per-display tags in `fred.workspaces`.

## [0.7.0]

- Prepare **Tamlinux 0.7.0 Northern Torch** for daily `tam-pane` compositor trials while retaining Hyprland as an independent recovery session:
  - Stage the `tam-pane` `0.2.10` native-Wayland source build (including GPU renderer-loss recovery), Wayland session entry, UWSM environment/portal wiring (`tam-pane-portals.conf`), and guarded `tam-desktop pane` / `tam-desktop hyprland` console launches.
  - Connect the Quickshell compositor facade (`TamPaneAdapter`), plugin backend (`hyprland_backend.py`), all nine `fred.*` plugins, clipboard history paste, and 13 desktop commands to `tam-pane` while keeping Hyprland intact.
  - Migrate the offscreen shell/panel/menu test suite from Sway to headless `tam-pane` and add repeatable headless `tam-pane` battery checks.
- Upgrade the C17 component suite onto `libtam` `0.15.1` (`tam` `0.72.0` / corpus `0.139.1`, `tam-clam` `0.3.10`, `tam-data` `1.0.3`, `tam-edit` `1.2.0`, `tam-last` `0.2.5`, `tamlinux-tools` `0.1.2`, `tam-pane` `0.2.10`) and add `tam-view` `0.4.6`, `tam-knox` `1.1.2`, and `tam-hide` to the source install.
- Fix `fred.workspaces` `2.0.14` to leave a monitor dark when the bar did not darken it.

## [0.6.42]

- Prefer executable `~/.local/bin/tam-clam` and `~/.local/bin/tam-last` on `Meta + Return` (`tam-launch-terminal --tam-last`) and fall back to `/usr/bin/tamlinux/`; recognize `~/.local/bin/tam-clam` in `tam-cmd-terminal-cwd`.

## [0.6.41]

- Update `tam-last` to `0.2.4` (honor depressed modifiers from `wl_keyboard.modifiers` and align `Ctrl + Shift + C/V` and `Ctrl/Shift + Insert` clipboard shortcuts).
- Fix the clipboard history picker (`77e30a8`) to capture the originating `tam-last` window and paste clipboard history directly into it.

## [0.6.40]

- Tag `tam-last` windows as `+terminal` in Hyprland rules (macros, `hyprbars`, universal clipboard, touchpad scroll) and switch `tam-macro` terminal paste to `Ctrl + Shift + V` so macros paste CLIPBOARD reliably in `tam-last` and other terminals.

## [0.6.39]

- Open a new tam-last 0.2.3 window running tam-clam 0.3.5 with Meta + Return.
- Update tam to 0.69.7 (corpus 0.128.4), libtam to 0.9.1, and tam-edit to 1.0.6.
- Declare ffmpeg as a native prerequisite for text-console PrtSc capture.

## [0.6.38]

Changes since Tamlinux 0.6.37:
- Update `tam` to 0.67.9 (corpus 0.107.0): add shell text, quoting, and IFS curriculum, internet protocol stack (IPv4/IPv6/TCP/UDP) series, and network setup and Avahi/Zeroconf curriculum; retain `tldr` pages on user-prefix installs and fall back to `/usr/share/doc/tamlinux/tldr`; remove pre-0.6.37 legacy identity/ownership fallbacks.
- Fix hibernate zram teardown race and stuck `initstate` recovery in `tam-hibernate-swap`, and wrap `fred.tamversion` version notes at 72 characters.
- Declare Gum as an Arch runtime prerequisite and check for its native executable before a source install.
- Fix fresh-login manual-page lookup: include `/usr/lib/tamlinux/current/bin` in `PATH` (`/etc/profile.d/tamlinux.sh` and `10-tamlinux-path.conf`) so `man-db` derives `/usr/lib/tamlinux/current/share/man` after `/etc/profile` unsets `MANPATH`, and mirror staged cultivar manual pages into `/usr/share/man` and `/usr/share/doc/tamlinux/man`.
- List installed foreign/local packages (`pacman -Qm`) and print actionable frozen-recipe review/build instructions in `tam-update` alongside read-only `yay -Qua` queries.
- Exclude intermediate kernel log lines inside the LUKS passphrase wait window from `tam-boot` slow steps, bound slow-step analysis to startup completion, sort slowest steps first, and widen step descriptions so quotes are never truncated.
- Package `tam-vt-screenshot`, `tamlinux-vt-prtsc.map`, `tamlinux-vt.vtrgb` loading (`tam-vt-keymap.service`), `tam-vt-screenshot.service`, and `kbrequest.target` so `PrtSc` captures text virtual consoles and applies the higher-contrast 16-color VT palette at boot.
- Update `tam-fleet` source-install BOM capture and `tam-dev` `src/` repository layout and runtime path resolution.

## [0.6.37]

Changes since Tamlinux 0.6.36:
- Update `tam` to 0.67.7 (corpus 0.104.1): clickable web URLs and HTML entity/encoding decoding in manual pages, easier `tldr` index browsing with refreshed curated pages, improved guide match ranking, vision/display/video and ESD glossary additions, and remediated knowledge corpus.
- Fix `tam-macro` to preserve stable symlink paths in generated macro bindings.
- Declare `hypridle` in Arch runtime prerequisites, update the console welcome message, and adopt the `tam-idol` 0.2.1 repository layout (`src/`, `tests/`, `work/`).

## [0.6.36]

Changes since Tamlinux 0.6.35:
- Unify the Tamlinux cultivar tree under `/usr/lib/tamlinux/versions/<digest>/` with 4 atomic symlinks (`/usr/lib/tamlinux/current`, `/usr/bin/tam`, `/usr/bin/tamlinux`, `/usr/share/doc/tamlinux`) and ~35 rootstock integration drop-ins (`/etc/profile.d/tamlinux.sh`, `/usr/lib/environment.d/10-tamlinux-path.conf`, `/usr/share/fonts/tamlinux/TamlinuxIcons.ttf`, `/usr/share/applications/tamlinux/tam-edit.desktop`, systemd user units, and polkit/alpm/tmpfiles/issue drop-ins).
- Eliminate the duplicate 142 MB copy in `/var/lib/tamlinux/`: store only tiny JSON manifests and integration drop-ins under `/var/lib/tamlinux/`, giving `< 10 ms` atomic symlink-swap rollbacks, automatic pruning (retaining `current` + `previous`), one-time `0.6.35` → `0.6.36` scattered-file cleanup, and clean `uninstall`.
- Retire `commands/tam-nut/` in favor of the non-pacman `tam-bud` bootstrap (`/usr/bin/tam` + `/usr/share/doc/tamlinux/`) and update `tam` to 0.67.0 (`tam run`, `tam grow`, `tam rollback`, `tam uninstall`, and `/usr/share/doc/tamlinux` bud doc fallback).

## [0.6.35]

Changes since Tamlinux 0.6.34:
- Add a per-component build cache (`scratch/source-install/cache/`) to `desktop/source-install/build.py`: unchanged components (`libtam`, `tam`, `tamlinux-tools`, `tam-edit`, `tam-data`, `tamlinux`) skip `git archive` and `make` and assemble via Btrfs CoW `FICLONE` reflinks, retaining the last 2 revisions per component.
- Retire all `tam-bundle`, `tam-deploy`, `tam-migrate-desktop`, `tam-workstation-upgrade`, and `desktop/migration/` code and bundle-migration paths now that all hosts run source installs (`0.6.34+`).
- Fix `tam-meter` version detection: read the active cultivar version via `libtam` 0.8.0's `tam_cultivar_read_version()` instead of falling back to hardcoded `"0.6.15"`.
- Update native C commands (`start`, `tam-boot`, `tam-hardware`, `tam-launch-journal`, `tam-meter`, `tam-monitor`) to `libtam` 0.8.0's `tam_install_pending()`, and update `tam` to 0.66.0 (`tam where` checks cultivar paths and active manifests directly) and `tamlinux-tools` (retiring `tam-bundle`).

## [0.6.34]

Changes since Tamlinux 0.6.33:
- Fix live bundle rollback (`migration.py`): forward numeric `PKEXEC_UID` and `SUDO_UID` to `tam-bundle` so restored bundle transactions record the invoking user's UID instead of `0`, and forward `XDG_RUNTIME_DIR` / `DBUS_SESSION_BUS_ADDRESS` in `session_settings.py rebind-bundle`.
- Drop the `python-fonttools` build dependency by storing the renamed `TamlinuxIcons.ttf` directly under `desktop/assets/fonts/`.
- Update `tam` to 0.65.3 (corpus 0.100.6) with interactive shell lesson sandboxes, goal checkboxes, and refreshed corpus indexes.

## [0.6.33]

Changes since Tamlinux 0.6.32:
- Speed up source installation and rollback in `desktop/source-install/transaction.py`: replace per-file `fsync()`/`sync_dir()` with one `syncfs()` barrier per phase, use Btrfs CoW `FICLONE` reflinks when available, remove redundant per-file hashing during runtime activation, and print clear phase progress (`Retaining stage...`, `Placing files...`, `Activating runtime...`).
- Parallelize component builds in `desktop/source-install/build.py` across all available CPU cores (`os.cpu_count()`).
- Add `chromium` to `desktop/source-install/arch-packages` and verify `/usr/bin/chromium` availability in `make preflight` and `make verify`.
- Update `tam` to 0.64.1 (corpus 0.100.2), embedding `tam-start` via `tam:start` with keypress pause before resuming the pager.

## [0.6.32]

Changes since Tamlinux 0.6.31:
- Fix source installer permissions when invoked under a restrictive umask (`077`): force `022` umask and explicit `0755` modes on newly created system and runtime directories.
- Require `adwaita-cursors`, `foot`, and `xdg-terminal-exec` in source preflight and declare all Arch build and runtime prerequisites in `desktop/source-install/arch-packages`.
- Fail closed in `make` when `CHANGELOG.md` has no matching `## [<version>]` section, and emit the full `Tamlinux <version> version notes` heading read by `fred.tamversion`.
- Add `make verify` to check installed file readability, cursor theme chain, version notes, terminal resolution, and runtime prerequisites as the regular user before graphical login.
- Wire live bundle-to-source and source-to-source upgrades into `install_plan()` with privilege-separated user settings handoff (`session_settings.py prepare`/`apply`/`rollback`/`rebind-bundle`).

## Unreleased

- `fred.workspaces` 2.0.14: a shell restart no longer lights a monitor that hypridle blanked. On a single-monitor host the panel had stayed lit until the next input.
- `fred.workspaces` 2.0.13: a monitor it blanked counts down to blank again after something else lights it. The shell gains `compositorRefresh` (`tam-shell tamlinux-shell compositorRefresh`) to re-read outputs after an idle daemon changes DPMS.
- Remove `udiskie` from desktop startup. Mount and unmount removable drives manually.

- Retire the last `~/.local/dev` reference in `tam-deploy`: the settings audit now refuses references to tam source generations (`~/.local/opt/tam/`) and a locally built libtam (`~/.local/lib/libtam`), instead of the deleted development prefix. A `~/.local/bin` command shim is not refused there, because bundles deploy their own shims in that directory.

- Fix `fred.workspaces` 2.0.12 output-change reconciliation: a monitor displaced after its desktop was placed, such as the HP returning from a wake HPD drop on workspace 1, gets a fresh bounded retry budget instead of reusing the spent one and staying on the wrong workspace for hours.

- Fix `tam-fleet` to read the fleet registry's folder README as plain-text `README-systems` instead of `README-systems.md`, so `index`, `check` and `reconcile` work again.

- Add plain text journal entry points: calendar selected-date text actions, Quick Launch, and Meta+Shift+J through a detached floating Micro terminal. No bar slot is added or moved. Requires `tam-journal` from the selected tools package.

- Develop active-monitor continuity (`fred.workspaces` 2.0.11): place the active output first through a focus-preserving native action, share ordered bar ingress, and persist per-output completion and retry limits. Add emission-time native diagnostics and output attribution while retaining DPMS, idle and disconnect guards. Matching native packages and exact-candidate physical acceptance are required.

- Give `tam-monitor` its own semver (`tam-monitor --version`) and update it to 0.2.0: `tam-monitor console-size` reports and changes the kernel console area, so a larger monitor such as a 2560x1440 one beside 1080p monitors can show the text console full screen (`sudo tam-monitor console-size DP-1`), and `--all` fits every lit monitor again. 0.3.0: `keep` and targeted `blank` sessions fit the console to the lit monitors automatically and restore its size when they end.
- Update `fred.tamversion` to 0.1.5: read version notes from `TAMLINUX_VERSION_NOTES` (falling back to the active Home Manager profile) and verify the header matches the installed version so stale notes from an earlier version are never shown.
- Add `tam-meter`: Tamlinux's own unprivileged C energy meter (D191), replacing `fred-energy-reading` for Test candidate measurements (D170, D190); includes a live TUI monitor (`tam-meter top`) with power sparkline and busiest processes.
- Add `tam-boot`: C startup explainer and diagnostics tool (K60, K40) separating machine time from time spent waiting for user interaction (disk passphrase prompt, console login).
- Add "See what's using power" and "Explain this boot" to the `start` console activity catalog.

## 0.6.14 - Develop candidate

- Create version notes explaining what changed since 0.6.12.
- Update fred.tamversion to 0.1.4; left click shows the version notes.

## 0.6.1 - Develop candidate

First candidate of the **0.6 KBN WB cultivar**: useful and enjoyable first
text login before graphics, host hardware probing, keyboard layout fallback and
local widget development trials, and per-host fleet assembly pins.

- Add bare console entry points `hi` (dispatching to `tam hi`) and `start`
  (actionable terminal orientation, curated games and simulations, and explicit
  optional `tam-desktop` launch without auto-starting graphics).
- Add `tam-hardware`: C host CPU, instruction-set (ISA) and DMI probe with
  human-readable and structured `--json` output.
- Let a fleet host follow its own assembly revision (`hosts/<host>/state/assembly`); `tam-deploy` reads, pins, restores and commits that file instead of the shared lock, and keeps `preflight` output machine-readable.
- Suspend plainly where logind cannot hibernate (`suspend-unless-stay-awake`); hosts with only zram swap previously never slept on idle.
- Draw a generic 104-key board in the keyboard panel when no specific layout is known (`fred.keyboard` 2.0.3), add an HP 15-f233wm notebook diagram and an independent `dev-trial` application, preserve keycap gutters, and verify rendering and press/release highlighting offscreen.

## 0.5.12 - 2026-11-01

Final release of the **0.5 Blue Sparkler cultivar**: safer keyboard
shortcuts and a shortcut finder, consistent clipboard in the terminal and
editor, Tokyo Night and JetBrains Mono as the accepted appearance, and
console-first startup with the desktop started on request. The exact tested
Run is released without a version bump or rebuild. Unfinished 0.5 goals,
including an account of the system's layers and measured startup, continue
in 0.6.

[Release notes](https://github.com/greenermoose/tamlinux/releases/tag/0.5.12)
cover all changes since 0.4.8. Candidate entries below retain their
preparation history.


- Use Tokyo Night and JetBrains Mono for fresh defaults; preserve existing selections.
- Improve macro capture, safe delivery, error reporting, default shortcuts and packaged trial handover.
- Support deployment from a text session and check graphical session lock and recovery state.
- Correct version hover metadata and explorer path lookup; clarify paused shortcut capture.
- Soften Tamarack Light with warm paper tones and improved text contrast.

## 0.5.10 - Develop candidate

- Add a non-interactive hover tooltip to the topbar version widget
  (`fred.tamversion` 0.1.2) displaying the cultivar name, active Home Manager
  generation rollback point, host platform, kernel release, and compositor.

- Add Start with visible Quick Launch and Settings groups. Open it on unused
  bar space with right-click, or anywhere with SUPER + right-click. Preserve
  widget context actions; resize windows with SUPER + ALT + right-drag.
- Expose desktop-wide palette and text-size controls, preserve curated Quick
  Launch entries, and recover original settings after a failed text-size write.
- Include the Tamarack dark/light themes, Atkinson typography, economical
  shell surfaces, retained-write theme recovery and text-login orientation
  developed since 0.5.9. Retire the traditional visual screensaver while
  retaining idle power saving, locking and Stay Awake.
- Shorten default input chords and improve keybinding explorer availability,
  ordering, explanations and window focus behavior. Physical acceptance remains
  part of packaged Test.

## 0.5.9 - Develop candidate

- Qualify the shared QML palette so QtQuick's `Color` type cannot shadow it:
  retain theme colours across the bar, widgets and authentication prompt.
- Place authentication on a lit output, preferring the focused display;
  wake the target when opening and keep an active prompt visible.
- Require valid palette colours for deployment readiness and live checks.
  Fix the explorer's close-signal collision and isolate its helper processes
  from the shell's graphics-provider environment.

## 0.5.8 - Develop candidate

- Preserve Micro JSON5 comments, personal bindings and scoped buffer maps when
  migrating mouse copy/paste bindings; refuse ambiguous duplicate keys.
- Include Micro bindings in settings recovery, including restoring absence
  when initialization created the file after the checkpoint.
- Retain 0.5.7 clipboard changes and the assembly's selected dependency pins.

## 0.5.7 - Develop candidate

- Repair K24 PuTTY-heritage clipboard for existing users: Foot migration ensures
  `selection-target=both` and right-click clipboard paste mouse bindings;
  Micro defaults and migration merge LMB-release copy and RMB paste while
  preserving personal bindings.
- Retarget Omarchy theme leaves for btop, Neovim and share-picker (ride-along
  from Develop). Assembly pin bump of nixpkgs/home-manager is recorded in
  tamlinux-packages.

## 0.5.6 - Develop candidate

- Deliver keybinding explorer 0.2.2 (K23) with capture, search and details UI.
- Add console welcome banner with rootstock build reporting.
- Preserve imv configuration precedence; migrate Escape binding safely.
- Package Foot PuTTY mouse defaults for fresh users (existing configs preserved
  until 0.5.7 migration).

## 0.5.5 - Develop candidate

- Add Super+E for Micro, retain the previous shortcut for trial, and preserve web app shortcuts.
- Deliver the native console monitor and matching development libraries with tam command 0.44.0 and corpus 0.45.5. Physical trials remain pending.

## 0.5.4 - Develop candidate

- Assemble tam command 0.43.2 and knowledge corpus 0.43.0, with libtam 0.4.0
  and the matching static portal integration in tamlinux-tools.
- Retain the console monitor controls and existing native boot/login package.

## 0.5.3 - Develop candidate

- Add `tam-monitor`, a keyboard TUI and CLI for monitor information, supported
  hardware brightness, guarded text-console blank/wake and runtime idle
  blanking. It operates without Hyprland; independent output modesetting and
  unverified hardware power-off remain unavailable.
- Retain the existing native boot/login package and mutable settings formats.
  Physical console blanking, monitor low-power behavior and wake need Test.

## 0.5.1 - Develop candidate

- Provide `tam-desktop` for explicit local-console desktop launch, with no
  system graphical-target wait. Hold the originating console through UWSM
  shutdown, reject unsafe launches and restore the terminal on return.
- Remove display-manager dependencies, greeter assets and session-chooser
  registration from the native recipe. Text boot and package removal on
  existing hosts remain separately approved native transactions.
- Migrate four inherited terminal theme includes to Tamlinux state while
  preserving personal configuration, originals and later writes on rollback.
- Prepare exact package identities for visible text-boot trials; physical
  boot, text unlock, VT recovery and desktop acceptance remain pending.

## 0.5.0 - Develop candidate

- Begin Blue Sparkler with host-safe fleet commands and explicit local-host
  deployment selection. Machine inventories and capabilities remain private
  consumer data; reconciliation writes only the local host's observations.
- Add `tam-deploy init` for an account without an existing generation or
  graphical session. Build and verify one recorded package assembly, record
  the first installation without inventing a rollback generation, and leave
  graphical login to a separate explicit step. No branches are promoted.
- Console-first boot, optional desktop launch and reduced native feature
  selections remain upcoming work; this candidate does not change login policy.

## 0.4.8 - 2026-10-22

Final release of the **0.4 Incipiens cultivar**, completing the independent
Tamlinux desktop on Arch Linux and Hyprland. The six core Omarchy packages
are removed on the accepted workstation. System identity is Arch Linux;
Tamlinux reports Incipiens 0.4.8. The exact tested Run is released without a
version bump or rebuild.

[Release notes](https://github.com/greenermoose/tamlinux/releases/tag/0.4.8)
cover all changes since 0.4.1: independent desktop delivery, native login,
boot and recovery integration, preserving settings migrations, retained
workflows and application fixes. Existing hardware investigations continue
separately. Candidate entries below retain their preparation history.

- Assemble current tam command 0.38.1 and corpus 0.42.0. Product behavior
  and the retained native packages are unchanged from 0.4.7.

## 0.4.7 - Develop candidate

- Retire the built-in HEY handler and email/calendar shortcuts. The explicit
  desktop migration removes only the known launcher and its MIME associations,
  preserves originals and later edits through rollback, and refreshes the desktop
  database. Zoom and generic webapps remain available; no email replacement is
  selected. Installed proof awaits Test of this candidate.

- Assemble the latest pushed tam command and corpus; exact revisions and
  verified versions are recorded in the delivery assembly.

## 0.4.6 - Develop candidate

- Deliver owned HEY and Zoom URI handlers, preserving conversion of inherited
  application launchers, and correct the inherited editor default on login.
- Preserve the Discord launcher icon through the owned hicolor asset.
- Retain the stock boot/unlock screen and retire its obsolete picker menu.
- Assemble tam command 0.36.0 and corpus 0.37.0. Native l and host-recovery h
  remain unchanged; installed workflow and removal approval are pending.

## 0.4.5 - Develop candidate

- Begin the Incipiens candidate with a cultivar name supplied by the selected
  assembly and plain patch-number versioning.
- Assemble tam command 0.35.0 and corpus 0.36.1, including `tam inspect` and
  OS/cultivar identity reporting. Host OS identity changes remain a separate
  native transaction.

## 0.4.4-m - Candidate prepared for Test

- Let `fred.tamversion` display a configured, matching milestone version while
  preserving the full package identity and future candidate labels.

## 0.4.4-k - Test candidate

- Stop concurrent workspace reconciles from moving desktops: `fred.workspaces`
  2.0.7 reconciles from one bar, skips an aligned set, serializes set changes
  and moves workspaces by name (plan 37; seen when a text-console switch
  removed a dark output).
- A setting written from one bar reaches the same widget on every bar.
- `tam-deploy test` and `run` accept uncommitted changes to the consumer's
  declared live paths (`system/live-paths`) and record their digests.

## 0.4.4-j - Test candidate

- Prepare the next package assembly with the packaged Tam manual lookup repair;
  tam command 0.31.1 and corpus 0.32.1 are unchanged.
- Retain i's desktop and native integration behavior; physical recovery and
  preserving rollback acceptance remain pending.

## 0.4.4-i - Test candidate

- Prepare the next package assembly with tam command 0.31.1 and corpus 0.32.1.
- Retain h's desktop and native integration behavior; physical recovery,
  hibernate restoration and preserving rollback acceptance remain pending.

## 0.4.4-h - Test candidate

- Restore zram after hibernation by starting a defined swap unit, then
  verifying activation and priority before clearing retry state.
- Send GPU-recovery notices without `omarchy-notification-send`; deliver
  host-specific recovery helpers as a separately versioned native companion.
- Select tam command 0.30.0 and corpus 0.31.0 (the five-part knowledge system).

## 0.4.4-g - Develop

- Package a checkpointed, retryable SDDM PAM transaction that removes only the
  three GNOME keyring hooks, preserving all other PAM bytes and file metadata.
- Keep the cleanup candidate-bound; fresh automatic and password login proof
  remains pending Test.

## 0.4.4-f - Develop

- Deliver `tam-hibernate-swap` as a native system-sleep hook: disable zram
  only for the hibernate leg, bound the drain to 60 seconds and restore its
  original priority on resume or a failed-hibernate fallback.
- Retain restoration state when reenabling zram fails, allowing a later hook
  invocation or explicit recovery to retry. Log actual disk-swap usage after
  the drain without assuming that every removed page moved to disk.

## 0.4.4-e - Develop

- Prepare independent native boot providers, preserving consumer boot policy,
  generated images and EFI recovery through the package assembly.
- Retain d's desktop and native login implementation; boot configuration and
  provider installation remain separately approved host transactions.

## 0.4.4-d - Develop

- Wait for the previous graphical session to finish before a new native login;
  launch through Hyprland's watchdog while retaining uwsm's Hyprland identity.
- Enable SysRq recovery keys (244) in the packaged native defaults.
- Breaking panel API change: remove per-panel IPC targets and the base Panel's
  `ipcTarget`/`manageIpc` properties. Use `tamlinux-shell call <id> <method>`
  for no-argument methods and the shell's summon/hide/toggle routes.
  Singleton desktop-service targets remain. Calls reach the selected panel
  or the focused output's widget. Typed per-panel IPC methods are retired.

- Restore complete Antigravity quota rows in `fred.agents`, including the
  separately metered Argon weekly allowance, through agy's `/usage` report.
- `tam-plugin new fred.<id>` (tam-plugin 3.1.0) creates a bar-widget plugin,
  validates it and places it in the default layout.
- `desktop/widget-proof` renders one bar widget offscreen, with no display or
  session bus, and checks its text and size.

## 0.4.4-c - Develop

- Rename native login launchers to `tam-session` and `tam-hyprland-session`;
  deliver their native registration and managed user endpoint together.
- Prepare normal native automatic login with a preserving recovery transaction.
- Derive plugin catalogs and live checks from the plugin directories, so adding
  a plugin needs no list edits.

## 0.4.4-b - Develop

- Show the running Tamlinux version in `fred.tamversion`, between the stay-awake
  indicators and the centered clock. Read version metadata from the running
  shell package, including development letters.

## 0.4.4-a - Develop

- Begin the login candidate with the tested d graphics fixes and packaged
  Tamlinux desktop and crash-diagnosis agent skills.
- Retain the d sleep-hook set; preserve the new zram-draining hook and tests
  for a later sleep/resume candidate.
- Check agent skill discovery and replace inherited skill links without
  overwriting personal skills.

## 0.4.3-d - Develop

- Refresh browser policy only for an existing local default profile, with a
  deadline, so changing themes does not start and wait on a closed browser.

- Isolate the shell's paired graphics provider at every inheriting QML child
  launch, restoring the caller's original graphics settings for host programs.
- Preserve explicitly empty caller values and remove internal provider markers.

## 0.4.3-c - Develop

- Include the protocol observer crash fix, native vendor and per-user bash/keyserver defaults.
- Add preserving conversion for paired authentication/NSS/Docker and CUPS settings, fresh MIME defaults and additive sleep-hook protection.

## 0.4.3-b - Develop

- Generate application themes with Tamlinux display names.
- Detect hibernation from effective resume configuration across boot providers.
- Remove six marked backgrounds; refresh journals retired selections and chooses
  a remaining image. Original images remain in retained earlier candidates.

## 0.4.3-a - Develop

- Prepare the independent desktop candidate and recover persistent WirePlumber
  settings with a quiescent checkpoint that preserves later writes.

- Own and package default-agent selection with paired XDG state, canonical aliases,
  preserved user installs and atomic writes after successful Mise installation.
- Retire dedicated Hermes menu/launcher integration; reject retired agents before
  executing installation stubs or changing the selected default.
- Own and package microphone default/capture-stream routing with declared audio
  clients and isolated server-boundary checks.
- Retire OpenClaw support: remove its default-agent menu choice and launch route.
  Existing selections and application data are preserved; choose a supported
  agent to launch through Tamlinux.

## 0.4.2-d - Unreleased

- Verify installed shell, plugin, command, menu and tool endpoints against the exact pinned assembly outputs; reject missing or broken links and mixed candidates. Record intentional plugin selections.
- Rollback retains the active assembly as its return pin even when the consumer lock has already been prepared for a newer candidate.
- Restore missing product/plugin changelog history, update plugin installation and storage documentation, and list workspace preferences in command help.
- Candidate letters are unique: d supersedes c without changing c's recorded identity.

- Product-owned menu defaults and `tam-menu`, with personal extensions at
  `tamlinux/menu/extension.jsonc`. Retained rows, routes, aliases and actions
  survive the ownership split.
- Bounded JSONC parsing and file reads preserve quoted comment/comma text.
  Failed reads, parses and invalid merged routes retain the last valid menu;
  status and refresh IPC expose reload state.
- Shared bar hover version styling and reusable panel version footers across
  all eight plugins; weather and tides use the host's common hover surface.
  Footer-only clock hovers use the same caption styling.
- Plugin manifest links point to the Tamlinux product repository; the
  keyboard panel's repository link points to its current product source.
- Restore the accepted Tamlinux storage paths for clock helpers, workspace
  state/preferences, saved display layouts, agent usage and sysinfo caches.
  Restore the workspace preferences command and detached display wake helper.
  Integration checks exercise actual helper outputs at the paths QML watches,
  including calendar add/fetch/delete and migrated layout load/save.
- Repaired plugin versions: agents 2.0.4, workspaces 2.0.5, clock/sysinfo 2.0.3 and
  monitor 2.0.5. Keyboard remains 2.0.1; tides/weather remain 2.0.2.
- The delivery assembly selects tam 0.9.1, including manual-page browsing,
  standard-input paging and the binary's own guide corpus.
- The workstation candidate retires installation of the frozen 1.x plugin
  tree; retained package generations provide rollback.
- Test and Run use the same pinned Nix/Home Manager package endpoints.
  Physical acceptance of candidate c remains pending.
- Capture geometry reconciliation remains scheduled for 0.4.3, covering
  fractional scaling, rotation, mirroring and logical-to-image-pixel conversion.

## 0.4.1 - 2026-10-09

- **`tam-work` for shared checkouts** (2026-10-09). The command that lets
  several sessions, people or AI agents, work in the same Git checkouts
  without overwriting each other is now part of Tamlinux, in
  [`commands/tam-work/`](https://github.com/greenermoose/tamlinux/tree/00d7492be6fc97129413afa601d88c5d4f8cebff/commands/tam-work/README). Sessions claim the
  paths they will edit and overlapping claims are refused.
  `TAM_WORK_WORKSPACE` and `TAM_WORK_REGISTRY` override the default
  workspace (`~/Code/tamlinux`) and claim registry
  (`<workspace>/worktrees/coordination`). `make check` runs its tests and
  `make install` honours `PREFIX` and `DESTDIR`.

- Fred accepted daily compositor protocol shadow observation on the current Hyprland desktop: “I accept tamlinux 4.0.1. Make a note of that.” This identifies the planned product step 0.4.1.
- Retain the exact tested shell and its passive comparison logging; IPC still supplies authoritative compositor facts and display power.
- Repair monitor runtime-permission handling in `fred.monitor` 2.0.3 and add regression tests. Deployment guards protect pending Test from accidental replacement or promotion of a different candidate.
- Historical output disagreements and observation gaps remain open before protocol authority. Menu ownership and parser safety are next at 0.4.2.
- The 0.4.1 package: the accepted plugin payloads now live in `desktop/plugins/`, and the product commands `tam-work`, `tam-deploy` and `tam-plugin` in `commands/`, so `tamlinux-packages` can assemble and deploy 0.4.1 from this revision. The shell is unchanged from the accepted `a0d7737`.

## 0.4.0 - 2026-10-08

### Changed

- Non-theme user settings, state and caches use Tamlinux paths. Readers,
  writers, watchers and collectors agree; migration respects XDG homes,
  retains originals and valid existing destinations, and supports validated
  rollback and resume. Desktop keys and bar actions share one active helper.
- The eight exercised plugins use normal immutable Run payloads with all
  temporary overrides removed. Theme, menu, branding and host exceptions
  remain assigned to their later steps; the daily shell pin is unchanged.

### Verification

- Fred: “Yes, I've tested the current desktop and accept 0.4.0.”
- All 494 workstation configuration tests passed. Three-display desktop
  modes, movement and blank/wake, saved weather/tides choices, agent refresh
  and sysinfo passed. Sixteen preference checks and all eight plugin payloads
  survived physical logout/login and remained unchanged in normal Run.
- 0.4.1 daily protocol shadow testing can now proceed as the next step.

## 0.3.3 - 2026-10-06

The Tamlinux shell is the daily bar on all three screens. Stage 0.3 is
complete when a day's use is accepted.

### Changed

- The session unit runs the whole shell: the bar on every screen with the
  eight deployed 2.0.0 plugins, placed by the layout document, plus the
  session services and panels. Plugin actions are live.

### Fixed

- The daily bar reserves its own height, so tiled windows no longer slide
  under it.
- Clicking a workspace number on the bar switches workspaces again. The
  session start script now exports `TAMLINUX_COMPOSITOR_COMMANDS` (the
  shell's `host/` directory); without it the `fred.workspaces` and
  `fred.monitor` helpers could not load the compositor backend and did
  nothing. Only the isolated proof had set it.
- The bar's monitor power state stays current. The Hyprland adapter read
  `hyprctl monitors` once at startup, and Hyprland sends no event when an
  output's power changes, so `dpmsOn` stayed true for a monitor that
  `fred.workspaces` had blanked, and moving the pointer into it did not
  wake it. The adapter now reads the monitors again when focus moves to
  another output, when an output is added or removed, and after its own
  DPMS change.

### Removed

- `desktop/launch-daily-bar`; the session unit starts the daily bar.

## 0.3.2 - 2026-10-06

Daily-bar readiness; the daily bar cutover is the separate 0.3.3 step.

### Added

- Top/bottom bars, focused-output IPC routes and numbered panel routes,
  hide/show and saved transparency/position, and broadcast indicator refresh.
- A validated plugin map and session starter. Rejected plugins are named
  in the log and omitted while valid widgets continue to load.
- A one-time shell.json converter for layout and per-widget settings at
  `~/.config/tamlinux/shell/`.
- The isolated selftest covers all three outputs, bar controls, converted
  clock settings, and an invalid plugin at scales 1 and 1.25. Its two-copy
  primary fixture stays on one output when `--output all` is requested.

### Changed

- Shell-owned actions invoke Tamlinux commands. Tests and proof launchers
  find their sources when running from a Git worktree.
- Session deployment pins a committed main revision in an immutable store
  tree; checkout edits stay in Develop/Test. The launcher uses an isolated
  state directory as well as home/config/cache directories.

## 0.3.1 - 2026-10-06

The Tamlinux bar's own widgets.

### Added

- **The bar draws a layout.** Left, center, and right sections with a center
  anchor, as on Omarchy's bar, from `TAMLINUX_BAR_LAYOUT`. The default
  layout is today's Omarchy bar order. Omarchy's layout model is ported
  (`BarModel.js`).
- **The shell's own widgets:** the menu button, the indicators (screen
  recording, reminders, night light, Do Not Disturb, Stay Awake), the
  keyboard layout, the tray, and the audio, Bluetooth, network, and power
  icons that open the 0.2 panels.
- **A night light session service** that reads and flips the night light
  through `tam-toggle-nightlight`.
- `Tam.Ui` gains `BarIndicator` and `PopupCard`.

### Changed

- The keyboard layout widget and the popups' outside-click grab go through
  the compositor facade; no widget imports the compositor.
- Panel settings (the tray's pins, the battery percentage) are saved.
- Bar tooltips center on their item and stay inside the screen.

### Verification

- Fred checked the layout, hovers, every widget and panel, the center
  reveal, one popup per screen, closing on an outside click, and scale
  1.25, and accepted this step. Automated checks: the proof selftest with a
  layout stage and a tooltip edge probe, and 260 desktop tests.

## 0.3.0 - 2026-10-06

The first step of stage 0.3, the Tamlinux bar.

### Changed

- **The eight 2.0.0 plugins depend only on Tamlinux.** No plugin calls an
  `omarchy-*` command, reads `/usr/share/omarchy` or an `OMARCHY_*` variable
  (except `fred.workspaces` reading its old configuration keys), or names an
  `omarchy-*` layer. They run Tamlinux's own commands as
  `TAMLINUX_BIN + "/tam-..."`, falling back to `~/.local/bin`. Each plugin
  repository has a test that keeps it that way.
- **The proof launcher talks only to the shell it started.** It sends IPC by
  process ID, because the session's own Tamlinux shell shares its
  configuration directory, and it passes `TAMLINUX_BIN` into the isolated
  home.

### Verification

- Fred opened every plugin in the isolated Tamlinux shell, checked the clock
  and tides notifications, a weather location, Text Size and brightness, and
  accepted this step. Automated checks: the proof selftest at scale 1 and
  1.25 with all eight plugins, and 258 desktop tests.

## 0.2.6 - 2026-10-05

Stage 0.2 is complete: every key binding and menu entry runs Tamlinux's own
commands, except the bar's own keys and settings (0.3), the theme and
branding entries (0.5), and the boot-splash entries.

### Changed

- **Power panel and speed tests in the Tamlinux shell.** `SUPER + CTRL + P`
  opens the power panel; Trigger → Speed Test → Network and Disk open the
  speed-test cards, and the network panel's speed-test row now works.
- The power panel opens on machines without a battery, showing only the
  power-profile picker; the battery sections and the bar button still need a
  battery.
- The panel host answers `tam-shell tamlinux.panels summon <id>` and
  `hide <id>`, for cards without an IPC target of their own.

### Verification

- Fred opened the power panel from its key, changed the profile and back,
  ran both speed tests from the menu and the network test from the network
  panel, and accepted this step. Automated checks: 110 desktop tests, and
  all seven panels and the summon route in a headless compositor.

## 0.2.5 - 2026-10-05

### Changed

- **Network panel and Wi-Fi QR card in the Tamlinux shell.** `SUPER + CTRL +
  W` opens the network panel (connection, Wi-Fi networks, band, DNS); the
  QR card shares the connected Wi-Fi network with a phone. No new shell code:
  both panels were ported at 0.2.4 and are now loaded.

### Verification

- Fred opened the panel from its key, changed Wi-Fi and back, opened the QR
  card, and accepted this step. Automated checks: 110 desktop tests, and both
  panels loading in a headless compositor.

## 0.2.4 - 2026-10-05

### Changed

- **Audio and Bluetooth panels in the Tamlinux shell.** `SUPER + CTRL + A` and
  `SUPER + CTRL + B` open them as cards at the top of the focused output:
  output and input devices, volume, per-application mixer, and Bluetooth
  power, pairing, connection and forgetting (x). A panel host gives the
  ported panels their bar services without the Tamlinux bar; the shared
  controls gained the keyboard-cursor, password and spacing features the
  panels use.

### Verification

- Fred opened both panels from their keys, changed the output and volume,
  changed a Bluetooth connection and closed them with Escape, then accepted
  this step. Automated checks: 306 configuration tests, 101 desktop tests,
  12 real QML checks, and all seven ported panels loading in a headless
  compositor.

## 0.2.3 - 2026-10-05

### Changed

- **Night light on Tamlinux commands.** `SUPER + CTRL + N` and Trigger →
  Toggle → Nightlight toggle the screen temperature through Hyprland's
  `hyprsunset`; Setup → Config → Hyprsunset and Update → Process →
  Hyprsunset restart it. The reset-to-default row is dropped: the
  configuration file is under version control.

### Verification

- Fred toggled the night light from the key and the menu, edited and
  restarted it from Setup and Update, and accepted this step. Automated
  checks: 301 configuration tests and 93 desktop tests.

## 0.2.2 - 2026-10-05

### Changed

- **Keybinding viewer in the Tamlinux shell.** `SUPER + K` and Learn →
  Keybindings list every binding from the compositor facade, searchable,
  alphabetical by what each binding does (numbers in number order). Enter
  runs the chosen binding's command. The facade reads the bindings again
  whenever Hyprland reloads its configuration.

### Verification

- Fred opened the viewer from the key and the menu, searched, closed it with
  Escape, and ran a binding with Enter, then accepted this step. The live
  rows match the inherited viewer's 252, commands included. Automated
  checks: 301 configuration tests and 66 desktop tests.

## 0.2.1 - 2026-10-05

### Changed

- **Style controls update the Tamlinux shell.** Theme, background and unlock
  use its pickers. Theme changes apply the selected palette and surface
  colors; font selection updates terminal configurations and restarts only
  the existing Tamlinux services shell. Font installation and theme removal
  use the owned helpers. Existing Foot windows need reopening after a font
  change.
- **Shared typography follows the theme.** Validated text size and spacing
  settings scale controls with the text. Theme reloads coalesce, and failed
  or malformed reads preserve the current appearance. Full design and
  typeface changes remain in their separately planned milestone.

### Verification

- Fred tested Theme, Background, Unlock and Font, each and back, and accepted
  this step. Automated checks: 301 configuration tests, 66 desktop tests and
  12 real QML checks at normal and fractional scale.

## 0.2.0 - 2026-10-05

The first step of stage 0.2: nothing Omarchy ships changes underneath the
workstation while Tamlinux replaces it.

### Changed

- **Omarchy's package repository is frozen.** It is no longer in
  `pacman.conf`, so its packages stay installed and get no updates until
  Tamlinux gives each one an owner or removes it. Arch updates continue
  through `tam-update`, which also keeps the AUR from replacing the frozen
  packages, among them the boot loader's hooks.

## 0.1.23 - 2026-10-05

The last step of stage 0.1: the desktop's session services run in the
Tamlinux shell, and the remaining commands its keys and menus call are
Tamlinux's own.

### Changed

- **Update menu and keys use Tamlinux's own commands.** Time sync, the
  timezone picker (now through `timedatectl` and the polkit prompt), the
  Wi-Fi, Bluetooth, and trackpad restarts, drive encryption, the time
  notification, and the window keys for pop-out, tiled full screen,
  transparency, saved width, and monitor scaling.

## 0.1.0 to 0.1.22 - 2026-10-04 to 2026-10-05

- **Every accepted step is a version** (2026-10-05). The minor version names
  a stage and the patch a step, so each change Fred accepts into daily use
  raises the version. The stages after 0.1 are re-planned: 0.2 moves every key
  binding and menu entry to Tamlinux's own commands, 0.3 is the Tamlinux bar,
  0.4 the compositor contract, 0.5 Tamlinux's own look and name, 0.6 Omarchy
  removed, 0.7 the workstation package beside Hyprland, and 0.8 the Sway
  session as the daily driver; 1.0.0 still removes Hyprland.
  This is the historical 2026-10-05 schedule; current
  [`VERSIONING.md`](VERSIONING.md) supersedes its future-stage ordering. The planned
  0.0.3 was never issued; its work is 0.1.0–0.1.22 below.
- **"The Tamlinux shell"** (2026-10-05). The program that draws the bar and
  runs the session services is called the Tamlinux shell, as its
  predecessor was the Omarchy shell. "Host" now names only the part plugins
  talk to (the host contract) and, for the workstation package, the
  distribution it is installed on and its host adapter. Earlier records say
  "the Tamlinux host" for the shell. See [`desktop/README`](https://github.com/greenermoose/tamlinux/tree/00d7492be6fc97129413afa601d88c5d4f8cebff/desktop/README).
- **"Ported"** (2026-10-05). Code taken over from Omarchy is *ported*:
  copied with its MIT notice, adapted to Tamlinux, and maintained here.
  Headers and docs say "Ported from"; earlier records say "vendored".

Numbered on 2026-10-05, in the order each step was accepted into daily use.
Not tagged.

| Version | Accepted | Step |
| :-- | :-- | :-- |
| 0.1.0 | 2026-10-04 | Notifications in the Tamlinux shell |
| 0.1.1 | 2026-10-04 | On-screen display; a microphone-mute key for the Calliope keyboard |
| 0.1.2 | 2026-10-04 | Clipboard history |
| 0.1.3 | 2026-10-04 | Emoji picker |
| 0.1.4 | 2026-10-04 | Image picker for theme, background, and unlock screen |
| 0.1.5 | 2026-10-04 | Reminders |
| 0.1.6 | 2026-10-04 | The command menu |
| 0.1.7 | 2026-10-04 | Desktop background |
| 0.1.8 | 2026-10-04 | Screenshots |
| 0.1.9 | 2026-10-04 | Polkit agent |
| 0.1.10 | 2026-10-04 | Screen recording, text and QR-code capture, webcam overlay |
| 0.1.11 | 2026-10-04 | Media keys, idle and Stay Awake, battery warnings and power profiles |
| 0.1.12 | 2026-10-04 | Browser extensions |
| 0.1.13 | 2026-10-04 | Monitor watch |
| 0.1.14 | 2026-10-05 | Audio and brightness commands |
| 0.1.15 | 2026-10-05 | Update and recovery commands |
| 0.1.16 | 2026-10-05 | Lock screen with `hyprlock` |
| 0.1.17 | 2026-10-05 | Shared menu terminal and helpers |
| 0.1.18 | 2026-10-05 | System menu, crash capture, and session units |
| 0.1.19 | 2026-10-05 | Trigger menu |
| 0.1.20 | 2026-10-05 | Menu entries for dropped features removed |
| 0.1.21 | 2026-10-05 | Setup menu: defaults, DNS, security |
| 0.1.22 | 2026-10-05 | App install and remove, launchers, and app keys |

### Added

- **Media keys in the Tamlinux shell** (2026-10-04). The
  [Tamlinux shell](https://github.com/greenermoose/tamlinux/tree/00d7492be6fc97129413afa601d88c5d4f8cebff/desktop/README) runs a media service that picks the
  playing MPRIS player for play, pause, stop, next, previous, and the source
  switch, and shows each action on the shell's on-screen display.
- **Stay Awake and the idle cycle in the Tamlinux shell** (2026-10-04). The
  [Tamlinux shell](https://github.com/greenermoose/tamlinux/tree/00d7492be6fc97129413afa601d88c5d4f8cebff/desktop/README) runs an idle service with the Stay Awake
  switch, kept in one state file that idle suspend can honour, and
  an idle cycle that starts the screensaver and then the lock. Each stage is
  off unless its timeout is set.
- **Low-battery warning and power profiles in the Tamlinux shell**
  (2026-10-04). The [Tamlinux shell](https://github.com/greenermoose/tamlinux/tree/00d7492be6fc97129413afa601d88c5d4f8cebff/desktop/README) runs a
  battery service that warns once when a draining battery reaches 10% and
  sets the power profile for battery or mains power when the source
  changes. On a machine without a battery it does nothing.

### Changed

- **Browser extensions are Tamlinux's own** (2026-10-04). The
  three Chromium extensions (copy URL, download video, and the slim WhatsApp
  window) and their two native-messaging helpers load from Tamlinux's
  configuration.
- **The monitor watch is Tamlinux's own** (2026-10-04). The
  service that reacts to displays appearing and disappearing, and the helpers
  it calls, run from Tamlinux's configuration; the display recovery hooks still
  fire after resume.
- **The lock screen is Tamlinux's own** (2026-10-05, 0.1.16). The lock key
  and menu entry use Tamlinux's own command, which starts `hyprlock`.

### Fixed

- **`$TAMLINUX_VERSION` is set again** (2026-10-04). It was declared but
  never reached a shell or the session. Each new bash shell now reads it from
  `~/.config/tamlinux/version`, the user manager loads it at login, and each
  activation updates the running session. [`VERSIONING.md`](VERSIONING.md)
  says which surface to trust.

## [0.0.2] - 2026-10-04

### Added

- **Tamlinux owns the foundation** (the 0.0.2 milestone in
  [`VERSIONING.md`](VERSIONING.md)). Packages come from Arch's own mirrors and
  the workstation boots the stock Arch `linux` kernel. Tamlinux owns the
  Hyprland configuration, the shell environment, the session entry and
  session units, and the login screen (theme, greeter, and autologin).
- **Session services in the Tamlinux shell** (2026-10-04; numbered 0.1.0–0.1.8
  on 2026-10-05). The [Tamlinux shell](https://github.com/greenermoose/tamlinux/tree/00d7492be6fc97129413afa601d88c5d4f8cebff/desktop/README) runs notifications,
  the on-screen display, clipboard history, the emoji and image pickers,
  reminders, the command menu, the desktop background, and the polkit agent
  as session services beside the existing bar. Screenshots use Tamlinux's own
  commands.

### Changed

- **Smaller steps to 0.1** (2026-10-04). [`VERSIONING.md`](VERSIONING.md)
  now names two milestones before 0.1. **0.0.2**: Tamlinux owns the
  foundation (Arch's own package mirror and stock kernel, the Hyprland
  configuration, the shell environment, the session entry, and the login
  screen). **0.0.3**: the shell's session services run in the Tamlinux host
  and only the bar is left to replace. Before 0.1, a 0.0.x patch number marks
  a milestone, not a fix.
- **Omarchy is removed before Hyprland** (2026-10-04). **0.3** now means
  Omarchy is gone from the workstation while Hyprland keeps running: its
  functions are replaced, its packages, package mirror, and kernel are removed,
  and the desktop carries Tamlinux's own name and look. 0.4 installs the Sway
  session beside the Hyprland session, 0.5–0.9 fall back to Hyprland, and
  1.0.0 removes Hyprland. Updated [`VERSIONING.md`](VERSIONING.md), the
  [README](README), and the
  [desktop decoupling plan](https://github.com/greenermoose/tamlinux/blob/139b060a717573fb2740c0f5e3b5deb599a6aeff/docs/plans/desktop-decoupling.md).

- Set the **route and version series** in [`VERSIONING.md`](VERSIONING.md):
  0.1 owned shell with the eight rewritten plugins, 0.2 compositor contract,
  0.3 remaining Omarchy functions replaced, 0.4 workstation package beside
  Omarchy, 0.5–0.9 release candidates, **1.0.0 Omarchy and Hyprland removed**
  from the workstation, 1.1 a second distribution, 1.2 the Void pilot, 1.3
  repeatable installation and the terminal-only profile. The workstation
  package installs on existing distributions with a Nix flake and a native
  host adapter, and on Void as native `xbps-src` packages. Updated the
  [README](README), [installation framework](https://github.com/greenermoose/tamlinux/blob/139b060a717573fb2740c0f5e3b5deb599a6aeff/docs/plans/installation-framework.md),
  [desktop decoupling plan](https://github.com/greenermoose/tamlinux/blob/139b060a717573fb2740c0f5e3b5deb599a6aeff/docs/plans/desktop-decoupling.md), and
  [plans index](https://github.com/greenermoose/tamlinux/tree/00d7492be6fc97129413afa601d88c5d4f8cebff/docs/plans/README) to match.
- Set **Void Linux as the first target base**, with antiX Core as the fallback
  if Void has a showstopper. Updated the architecture, installation, and desktop
  plans directly. Btrfs is the preferred pilot filesystem; musl/glibc and native
  XBPS/xbps-src versus portable delivery are evaluated rather than assumed.
  See the [base plan](https://github.com/greenermoose/tamlinux/blob/00d7492be6fc97129413afa601d88c5d4f8cebff/docs/plans/base-operating-system.md).

The following entries record earlier directions that led to this target:

- Recorded the decision to use **runit** for system initialization and service
  management for the target workstation in [`README`](README),
  [`VERSIONING.md`](VERSIONING.md), and the
  [installation framework](https://github.com/greenermoose/tamlinux/blob/139b060a717573fb2740c0f5e3b5deb599a6aeff/docs/plans/installation-framework.md).
- Recorded the 2026-10-03 targets in [`README`](README): hardware from
  circa 2006 onward (older is out of scope) on Wayland, not X11; antiX Linux
  Core with a tiling window system inspired by the Omarchy UI, with the
  compositor reopened (River is no longer the settled choice); Chrome and VS
  Code must run; and a terminal-first experience. Updated
  [`VERSIONING.md`](VERSIONING.md) and the
  [installation framework](https://github.com/greenermoose/tamlinux/blob/139b060a717573fb2740c0f5e3b5deb599a6aeff/docs/plans/installation-framework.md) to match.
- Added the [compositor field survey](https://github.com/greenermoose/tamlinux/blob/a1da101014dcdb7fd30e061ee05c6828ef677d1c/upstream/2026-10-03-compositor.md) and
  recorded its outcome: **Sway**, built by Tamlinux with Nix. River,
  river-classic, and mango are deferred; dwl and niri are rejected for now.
- Recorded the Nix-built workstation package (on antiX Core or an existing
  Linux), the three kinds of terminal-only machine, and the package design
  points in the [installation framework](https://github.com/greenermoose/tamlinux/blob/139b060a717573fb2740c0f5e3b5deb599a6aeff/docs/plans/installation-framework.md).

- Refined architectural vision and public explainer in [`README`](README):
  clarified that Arch Linux's appealing idea is continuous rolling updates,
  adopted AntiX Linux's inspiration for older hardware support and lean
  non-systemd base layer, and elevated simplifying and minimizing resource use
  as a general principle that allows Linux to run faster and use less energy
  on modern hardware as well.
- Defined the transition roadmap: working from Omarchy (0.x) toward an AntiX
  Linux base layer (`antiX Core` + `seatd` + Wayland + River, with Nix rollbacks).
- Updated [`UPSTREAM.md`](UPSTREAM.md) and [`VERSIONING.md`](VERSIONING.md) to
  align with the AntiX base layer trajectory.
- Updated [`docs/plans/installation-framework.md`](https://github.com/greenermoose/tamlinux/blob/139b060a717573fb2740c0f5e3b5deb599a6aeff/docs/plans/installation-framework.md)
  and [`docs/plans/README`](https://github.com/greenermoose/tamlinux/tree/00d7492be6fc97129413afa601d88c5d4f8cebff/docs/plans/README) to replace the exploratory
  NixOS/Arch host sequence with the settled AntiX Linux Core base sequence and
  Maker Fest distribution model.

## [0.0.1] - 2026-09-22

### Added

- First product version. Tamlinux 0.0.1 is the current workstation snapshot:
  Omarchy plus Fred's patches and `fred.*` plugins.
- [`VERSIONING.md`](VERSIONING.md) records the 0.x / 1.x split, the
  workstation-then-installer order, and that Home Manager generations are a
  local rollback handle, not the product number.

[Unreleased]: https://github.com/greenermoose/tamlinux/compare/v0.0.2...HEAD
[0.0.2]: https://github.com/greenermoose/tamlinux/compare/v0.0.1...v0.0.2
[0.0.1]: https://github.com/greenermoose/tamlinux/releases/tag/v0.0.1

# P35 — Shrinking Bear Swamp's ecosystem dependencies

- **Status:** Phase 1 complete (2026-12-14): steps 1 (json-c),
  2 (libarchive), 3 (libdrm), 4 (wayland-protocols), 5 (libxkbcommon)
  and 6 (libcpuid) done; Bear Swamp declares 39 packages. Fred verified
  tam-hide locks and unlocks on the libtam-keymap build (2026-12-14).
  Review fixes (2026-12-14): tam-bud `0.84.12` keeps Grow snapshots off
  the source clones' index and corrects the `tam look` CPUID tables;
  tam-twig `0.4.20` vendors the capture portal's four protocol XMLs,
  which the audit missed.
  Follow-up audit & D308 completion (2026-12-15): `tam-pane 0.8.38`–`0.8.40`
  completed D308 (deleted wlroots test servers, compat headers, and
  `wlroots-0.20`/`pixman-1`/`wayland-server` test dependencies) and fixed
  D308 regressions plus B51 (cross-monitor Go keyboard focus) and B52
  (freed capture state reads); `libtam 0.30.2` fixed `tam.posix.write_file`
  write/close error reporting (pinned in `tam-bud` `f4969bf`); `tam-stem 0.3.5`
  staged shared `tam.*` Lua modules in clean-clone and fixture tests (199/199);
  `tam-twig 0.4.21` added integer FFI file-mode casts, followed shared `tam.*`
  modules, and repaired `tests/smoke.lua`; `tam-hide 0.3.6` fixed stuck
  modifier keys. Tamlinux `0.8.4` carries those heads, and its Test passed
  the live `tam-pane 0.8.40` display checks. Phase 2 (steps 7–9) is next and
  has not started. Audit done 2026-12-14 against
  `dependencies.json` as of Bear Swamp `0.8.0` (45 packages).
  Newport Beauty 0.9.3 reaudit (2026-12-28, W149): declared `gdk-pixbuf2`
  in `arch-systemd` `build_libraries` and `tam-twig` notes to match
  `tam-bud 0.120.0` (`grow/arch-packages`) and the other three rootstocks.
  `tam-taos` now requires `cairo` (so step 8 removes `cairo` from
  `tam-hide` only, not from Newport Beauty), and `xdg-desktop-portal-gtk`
  still supplies FileChooser fallback. `grim` and `slurp` remain declared
  until `tam-twig`'s native capture replacement (step 9) lands on `dev`.
- **Kind:** Supporting plan for PH04 ([P34](P34-bear-swamp.md)).
- **Target:** 45 packages to 39 after phase 1 and 33 after phase 2.

## Goal

Declare as few third-party packages as possible. Third-party code stays
where it earns its place. Where a package only fills a small gap in our
own code, close the gap in a repository we already have.

## Decisions

- 2026-12-14, Fred: do phases 1 and 2. Phase 3 stays future work,
  waiting until after Bear Swamp's rootstock work (D299, D309, D317).
- 2026-12-14, Fred: keep listing the packages that the rootstock seeds
  also guarantee (git, nftables, and bash, coreutils, glibc, systemd and
  file from `base`). `dependencies.json` records what our code needs.
- 2026-12-23, Fred: add step 12a, our own copy of the mouse pointers in
  place of the icon theme, before the gdk-pixbuf step and after 0.8.11.

## Audit (2026-12-14)

`dependencies.json` declared 45 Arch packages: 7 build tools, 21 build
libraries, 13 runtime and 4 desktop defaults. Our repositories already
contain native replacements for much of the list. libtam has its own
Wayland wire, keymap parser, JSON and D-Bus codec. tam-atom has its own
TrueType text, drawing and layer-shell. tam-glot vendors miniz and stb.

Unused, or used for headers only:

- **json-c:** no code uses it. tam-twig has its own `dock-json.c`. The
  only traces are `tam-bud/grow/lua/tam_grow/preflight.lua` and
  `tam-bud/grow/arch-packages`.
- **libarchive:** no C code uses it. Grow runs `/usr/bin/bsdtar` once,
  in `tam-bud/grow/lua/tam_grow/source_snapshot.lua`, to unpack a
  `git archive`.
- **libdrm:** headers only; no `drm*()` call anywhere. libtam includes
  `<drm.h>` and `<drm_mode.h>`; tam-pane includes `<drm_fourcc.h>`.
  linux-api-headers ships all three under `<drm/...>`.
- **wayland-protocols:** four Makefiles read XML files from it:
  tam-hide (session-lock, idle-notify), tam-twig (data-control),
  tam-twig's capture portal (four XMLs, missed at first) and tam-pane
  (xdg-shell). tam-pane already vendors 27 XMLs in `protocols/`.
- **libxkbcommon:** step 5 covered tam-hide and tam-pane builds. The
  2026-12-21 review also found a runtime lookup in tam-twig's
  `src/commands/tam-macro/tam-macro` (`load_xkb`). [P40](P40-keyboard-actions.md)
  tracks switching key validation to libtam and exercising the CLI with
  the library absent. Build and link checks alone miss Lua FFI loads.
- **libcpuid:** only `tam-bud/src/look_hw.c`. Nothing else on the system
  needs it, and it is x86-only.

Small gaps in our own code:

- **libpng:** two PNG writers, `tam-stem/src/commands/tam-vt-screenshot/tam-fb-png.c`
  and `tam-twig/src/desktop/capture-portal/image.c`.
- **zlib:** one `gzread` in `tam-bud/src/info.c`. tam-glot already
  vendors miniz.
- **cairo and pango:** only tam-hide `src/render.c`: text in 4 places,
  5 arcs, fills and strokes.
- **grim and slurp:** tam-twig capture scripts. tam-twig's capture
  portal already has an ext-image-copy-capture client (`capture.c`), a
  PNG writer (`image.c`) and a tam-atom picker (`picker.c`).

Large work (phase 3, future):

- **dbus (libdbus-1):** libtam-dbus, used by tam-twig and tam-ring.
  libtam already has a pure D-Bus wire codec (`tam_session_dbus.c`).
- **systemd-libs:** sd-bus, sd-login and sd-device in libtam
  `tam_display_session.c`, tam-hide `session_sync.c`, the tam-twig
  capture portal and `tam-sleep-watch`.
- **glib2:** tam-twig, about 3,400 references in 21 files, used as a
  utility library (strings, arrays, hash tables, dates, GAppInfo). It
  has no GMainLoop and no GDBus. tam-twig also uses gdk-pixbuf, which is
  not declared.
- **jq:** 28 shell scripts, mostly in tam-stem.
- **xdg-desktop-portal-gtk:** used only for FileChooser and as the
  portal `default=`.

Kept, with good reason: binutils, gcc, make, pkgconf, lua (Lua 5.5;
LuaJIT retired in 0.8.6), mesa, libglvnd, libinput, wayland
(libwayland-client in tam-twig; mesa needs it anyway), pam, argon2
(keep crypto off our hands), ncurses (`tic` builds tam-last's terminfo),
pipewire, wireplumber, libpipewire, xdg-desktop-portal, man-db (tam-bud
runs `man -w` and groff), bash, coreutils, glibc, systemd, git, file,
nftables, the fonts, the cursor theme (until step 12a) and chromium.

Drift found: `tam-bud/grow/arch-packages` and the `preflight.lua` table
copy the list by hand. tam-twig's gdk-pixbuf is not declared.

## Phase 1: remove what is unused (45 to 39)

1. **json-c:** delete it from `dependencies.json`,
   `tam-bud/grow/arch-packages` and `preflight.lua`.
2. **libarchive:** in `source_snapshot.lua`, replace `git archive` plus
   bsdtar with `git --work-tree=<root> checkout -f <rev> -- .`. Git does
   not write through symlinks. Keep `check_links`. Drop libarchive from
   preflight.
3. **libdrm:** change the includes to `<drm/drm.h>`, `<drm/drm_mode.h>`
   and `<drm/drm_fourcc.h>` in libtam (`src/tam_display_*.c`,
   `src/tam_kms_*.c`) and tam-pane (`src/backend/*.c`). Remove
   `DISPLAY_CFLAGS` from the libtam Makefile and `libdrm` from
   tam-pane's production cflags.
4. **wayland-protocols:** vendor the three XMLs into tam-hide, tam-twig
   and tam-pane `protocols/`, as tam-pane already does for the rest,
   and point the Makefiles there.
5. **libxkbcommon:** switch tam-hide `src/wl_lock.c` to libtam-keymap,
   the API production tam-pane uses. tam-pane's test use goes with
   D308 (below).
6. **libcpuid:** rewrite CPU probing in `look_hw.c` with GCC's
   `<cpuid.h>` (vendor, brand, family, model, stepping, flags), sysfs
   `/sys/devices/system/cpu/cpu0/cache/index*/size` and core counts from
   `/proc/cpuinfo`. The brand string replaces the codename.

## Phase 2: close the gaps in libtam and tam-atom (39 to 33)

7. **libtam compression and PNG:** move tam-glot's vendored miniz into
   libtam behind a small API: gzip read, zlib inflate and a PNG writer
   for RGBA and XRGB. tam-glot, `tam-fb-png`, capture-portal `image.c`
   and tam-bud `info.c` use it. Drops **libpng** and **zlib**.
8. **tam-hide on tam-atom:** add anti-aliased `atom_draw_circle` and
   `atom_draw_ring` to tam-atom `src/draw/draw.c`, the one gap. Rewrite
   tam-hide `src/render.c` on atom text and drawing. Drops **cairo** and
   **pango**, and with them harfbuzz, fontconfig, freetype, fribidi and
   pixman for the locker.
9. **tam-capture-grab:** a small C command in tam-twig built from
   capture-portal `capture.c` and `image.c`. It grabs an output or a
   region from tam-pane over ext-image-copy-capture. Extend `picker.c`
   into a region and point picker that prints slurp's `X,Y WxH` format.
   Switch `tam-capture-screenshot`, `-text`, `-color` and `-region`.
   Drops **grim** and **slurp**.

## Phase 3: future work, after Bear Swamp 0.8.11 (33 to about 28)

10. Native D-Bus transport in libtam on top of `tam_session_dbus.c`,
    keeping the `tam_dbus.h` API. Drops the **dbus** build library.
11. Port the sd-bus and sd-login users to it. On Arch this barely
    shortens the list, but Alpine, Void and Gentoo need it (D299, D309,
    D317).
12. FileChooser in tam-twig's tamlinux portal backend, on tam-atom.
    Drops **xdg-desktop-portal-gtk**.

**12a. Ship only the mouse pointers** (after 0.8.11, before step 13).
Tamlinux uses the Adwaita icon theme only for its pointers; a source
search on 2026-12-23 found no use of its icons.

- Ship one copy of the Adwaita pointers for all rootstocks, under our own
  theme name so the files do not clash with a distribution's Adwaita.
  Keep the upstream credit and license (CC-BY-SA-3.0 or LGPL-3.0).
- Change `cursor_theme` in tam-twig `src/desktop/session/tam-pane.lua`
  and `XCURSOR_THEME` in `tam-pane-session` beside it.
- Change Grow's pointer checks (`preflight.lua`, `verify.lua`), its Arch
  package list and `dependencies.json`. Remove the early librsvg install
  from `tam_rootstock/gentoo.lua`, which only keeps the theme from
  choosing GTK 4.
- Drops **adwaita-icon-theme** on Alpine, Void and Gentoo and
  **adwaita-cursors** on Arch. **librsvg** goes with it on Void and
  Gentoo. On Arch and Alpine gdk-pixbuf still brings it in through
  glycin, so it stays until step 13.
- Expect fewer packages, not much disk: the pointers are most of the
  theme's size. SVG notification images will probably stop showing where
  librsvg goes; check, and say so in the version notes.
- Accept when a clean root of each rootstock lacks the dropped packages,
  and the pointer looks right on the desktop, in Chromium and while
  resizing windows.

13. glib out of tam-twig: first replace gdk-pixbuf thumbnails with a
    libtam image decoder (stb_image), then port file by file onto
    libtam. Drops **glib2**.
14. `tam-json` on libtam `tam_json.c` for path extraction; rewrite the
    complex scripts. Delete dead `hyprctl | jq` code in
    `tam-launch-about`. Drops **jq**.

Stock distro Chromium packages depend on GTK, which pulls glib, cairo and
pango unless a GTK-free Chromium build is used (as in 0.8.11, D341, and
[P38](P38-native-arch-desktop.md)). Phase 3 is about our own code's
independence across rootstocks, not disk space.

## Related: tam-pane test retirement (D308)

Fred accepted tam-pane `0.8.30` on hardware on 2026-12-14, closing its
P6. Under D308, tam-pane ported the tests that still linked wlroots,
pixman and xkbcommon onto production objects and saved answers, then
deleted its in-process wlroots test servers and compat headers in
`tam-pane 0.8.38` (`b55456c`). Follow-up fixes landed in `0.8.39`–`0.8.40`
(`0e47877`) and are pinned in `components.lock` on `dev`. Do not declare
`wlroots-0.20` or `pixman` here.

## Housekeeping

- Make `dependencies.json` the single source. Generate
  `tam-bud/grow/arch-packages` and the preflight table from it, or have
  Grow read it directly.
- Declare gdk-pixbuf2 until step 13 removes it.

## How to work

- Each step is ordinary Develop work in the owning repository: claim
  the paths with `tam-work`, bump the version, run `make test`, install
  with `make install PREFIX=$HOME/.local`.
- Remove a package from `dependencies.json` in the same change that
  removes its last user, and update this plan's status line.
- Stage moves need Fred's word.

## Acceptance

- `readelf -d` on the installed binaries shows none of the removed
  libraries. `grep` finds no use of their headers.
- Each touched repository builds and passes `make test` with the
  removed package absent from `PKG_CONFIG_PATH`.
- Grow preflight passes with the shorter `dependencies.json`.
- tam-hide locks and unlocks on the VT and in the session, and Fred
  approves its look.
- Screenshot, region, colour and text capture match the geometry grim
  and slurp gave.

## Risks

- tam-hide is security-critical. The rewrite changes drawing only;
  authentication (PAM, argon2) and the session-lock protocol stay as
  they are.
- Dropping the codename changes `tam look` output. Say so in the tam
  version notes.
- A bug in the miniz-based PNG writer could corrupt screenshots. Test
  round trips against tam-glot's decoder.

## Open points

- None. Phase 3 waits until after Bear Swamp 0.8.11 (D309, D317).

# Cultivar pinning and delivery

A Tamlinux version is a set of pinned Git revisions. This repository holds
the pins and the delivery records; `tam-bud`'s Grow engine builds and
installs them. Test and Run install the same recorded delivery the same way;
only the stage word and the acceptance differ. Stage moves (Test, Run,
Release) need Fred's exact word for that candidate.

## Pin a candidate

"Package up and test Tamlinux V" freezes one candidate:

1. [`components.lock`](../components.lock) gets the exact 40-hex revision of
   every bespoke component, taken from `dev` plus the inclusions recorded
   for V. [`VERSION`](../VERSION), [`CHANGELOG.md`](../CHANGELOG.md) and
   `notes/tamlinux-V.txt` (the version notes the desktop shows) are written
   in the same commit.
2. [`deliveries/tamlinux-V.json`](../deliveries/) records that commit as a
   format-1 `source-install` delivery: the cultivar version, the rootstock
   (`arch-systemd`) and every component revision.

A recorded version is frozen. Changing a source, a dependency or a payload
makes a new candidate with the next unused number, which needs Test again.
Run promotes a tested delivery without rebuilding it.

## Build with Grow

The [Bear Swamp plan](../plans/P34-bear-swamp.md) extends source access to independent Internet and offline media installs with the same pins and checks.

On the idol host, `tam-bud`'s Grow (`grow/main.lua`, through `make
grow-preflight grow-deps grow-build grow-delivery` or `tam grow`) checks out
the pinned revisions, checks the rootstock prerequisites declared in
[`dependencies.json`](../dependencies.json), builds every component and
stages the result under a manifest named by its SHA-256 digest. A host
without network access can build from a LAN package mirror on the idol
host.

### Compositor dependencies

The Arch list declares Mesa for GBM, libglvnd for EGL and GLES2, and
libinput for physical devices. `libdrm`, `wayland-protocols`, and
`libxkbcommon` were dropped in P35 Phase 1 (2026-12-14); `libtam-keymap`
and vendored protocol XMLs replace them, and `linux-api-headers` provides
the `<drm/...>` headers.

Grow 0.80.3 and later read the `tam-pane` pin when resolving prerequisites
for historical deliveries: before `tam-pane` 0.8.29 it adds wlroots 0.20
and checks the Wayland server (including 0.7.25). `0.7.27` and Bear Swamp
use the native Wayland server without wlroots, and Grow records this
choice in the stage manifest for offline verification. Changes to the
development dependency list leave existing component pins and recorded
deliveries intact.

## Install and roll back

Fred runs short privileged scripts from his home directory, one step at a
time (D156):

1. Take a Snapper snapshot as the rollback point.
2. Install the staged manifest under `/usr/lib/tamlinux/versions/<digest>/`
   and point `/usr/lib/tamlinux/current` at it.
   `/var/lib/tamlinux/active.json` records the `current` and `previous`
   manifests.
3. Check the result with `/usr/bin/tam grow verify` and the desktop test
   battery.

The undo script switches back to the previous manifest; the snapshot covers
anything outside it. The recovery floor is 0.7.27.
Keep its verified manifest, integration files and runtime alongside the
current and previous versions. Check the anchor with `tam grow status`
before an upgrade. The default rollback selects the previous version.
Use the full retained anchor digest with `tam grow rollback --digest`
for a direct return to 0.7.27 after checking settings and native packages.

| Installed interface | Location |
| --- | --- |
| Commands | `/usr/bin/` and `/usr/bin/tamlinux/` |
| Installed version | `/usr/lib/tamlinux/current/` |
| Documentation and Guide | `/usr/share/doc/tamlinux/` (a link into the current version) |
| User services | `/usr/lib/systemd/user/` |
| Active and previous manifests | `/var/lib/tamlinux/active.json` |

Development builds install to `~/.local` with `make install
PREFIX=$HOME/.local` and can sit alongside the installed version; each
user's `PATH` decides which one a command name runs. Verify the installed
version by its `/usr/bin` paths.

Passing build checks alone is not acceptance into Run.

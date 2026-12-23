# Local Chromium for a clean Arch desktop

Experimental x86_64 profile. Keep existing desktops on their normal
packages. These recipes conflict with stock packages. Build locally
until redistribution and API key terms have been reviewed.

Use a current Arch keyring, base-devel, libarchive and Lua 5.5. Run
each recipe as an ordinary user in its own empty private directory.
Invoke Lua with the absolute recipe path followed by the archive paths.
Each input needs its adjacent detached signature ending in `.sig`.

* `repack.lua` takes the signed Arch chromium package. It compiles a
  launcher, keeps the browser and sandbox helper, removes the Qt shims
  and replaces the gtk3 requirement with native integration dependencies.
  It requires no password store. Chromium uses one if it is running, and
  otherwise saves logins without real encryption.
* `ibus.lua` takes ibus and ibus-hangul in that order. It keeps the
  daemon, Wayland client and engines. Use the matching Arch libibus.
  The GTK setup applications and panel are omitted.

Both recipes run makepkg without installing dependencies. Resolve the
resulting local packages with pacman in the disposable target before Grow
preflight. Installing chromium-tamlinux selects the profile by supplying
`/usr/share/chromium-tamlinux/profile`. Use the matching tam-bud,
tam-pane and tam-twig changes. Launch via `/usr/bin/chromium`. Keep
one argument per line in chromium-flags.conf. The upstream executable
still contains desktop integration code and bypasses launcher policy
when invoked directly.

The pacman hook compares the installed input against the local sync
database. It cannot fetch or apply security fixes. Repeat the build and
validation promptly for every Arch update, including engine updates.
Retire the recipes when upstream packages meet the same constraints.

## Acceptance in order

1. Compare the browser and sandbox files byte for byte with the signed
   input. Check root ownership and setuid on chrome-sandbox. Run
   `lua audit.lua` on the target after Grow and after each engine change.
   Any listed toolkit package fails. Also inspect bundled libraries.
2. Start a fresh profile with normal sandboxing. Trace library opens
   and inspect all browser and portal process maps through the tests.
   Fail on a GTK or Qt load or attempted toolkit fallback.
3. Exercise file upload, multiple selection, cancellation, overwrite,
   download, color changes, print preview and saving an actual PDF.
   Require native dialogs and clear errors for unavailable operations.
   There is no system print portal or plural SaveFiles implementation.
4. Follow [keyboard acceptance](../../arch/keyboard-input.md) with the
   native engine, IBus and Fcitx5 separately. Check candidate selection
   with a language engine. Test screen reader access, three outputs,
   window moves and suspend. Reject lost, duplicated or misdirected input.
5. Record the full installed dependency size and median summed PSS over
   three fresh runs idle and with the same five tabs on old hardware.
   Compare with stock on that machine before claiming savings.

Only isolated browser startup, package checks and component tests have
run so far. A clean desktop run remains required.

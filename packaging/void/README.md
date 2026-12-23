# IBus without GTK on Void

Void's `ibus` package requires GTK 3 and `ibus-gtk+3`. `ibus.lua` takes the
signed `ibus` and `ibus-hangul` packages, in that order, and builds
`ibus-tamlinux`: the daemon, the Wayland client and the simple and Hangul
engines. Void's `libibus` package stays; it also holds the keymaps and
component files.

Build on Void with `openssl`, `xbps` and Lua 5.5, as an ordinary
user, in an empty directory. Keep each package's `.sig2` beside it. The
repository key must already be trusted in `/var/db/xbps/keys`.

    lua5.5 /absolute/path/ibus.lua IBUS.xbps IBUS-HANGUL.xbps

Index the result with `xbps-rindex -a` and install it from that folder. The
package conflicts with the stock two and pins the matching `libibus`, so
rebuild it for each update. Keep builds local until redistribution terms
have been reviewed.

`libibus` still lists the GTK emoji extension, which this package does not
have. Start the daemon with `--emoji-extension=disable`, or it exits.

# Chromium's graphics sandbox on Void

Void's stock `chromium` package needs no GTK change, but on musl its graphics
process is killed wherever its sandbox is on. `chromium-pwrite.lua` builds
`chromium-tamlinux-pwrite`, which preloads `../alpine/pwrite.c`; see the
[Alpine notes](../alpine/README.md). Its launcher is `/usr/local/bin/chromium`,
which comes before the stock `/usr/bin/chromium` on the path, so the command
and the desktop entry use it. A caller of `/usr/bin/chromium` by full path
does not.

Build on Void with `gcc`, `musl-devel`, `kernel-libc-headers`, `xbps` and
Lua 5.5, in an empty directory, with the whole `packaging` folder at hand:

    lua5.5 /absolute/path/packaging/void/chromium-pwrite.lua

Index and install the result as for IBus, after `chromium`. Raise the version
in the recipe when `pwrite.c` or the launcher changes.

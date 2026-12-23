# IBus without GTK on Alpine

Alpine's `ibus` package requires GTK 3 for its panels and setup programs.
`ibus.lua` takes the signed `ibus` and `ibus-hangul` packages, in that
order, and builds `ibus-tamlinux`: the daemon, `libibus`, the Wayland
client and the simple and Hangul engines.

Build in a current Alpine with `abuild`, GNU `tar` and Lua 5.5, as an
ordinary user in the `abuild` group with a signing key, in an empty
directory:

    lua5.5 /absolute/path/ibus.lua IBUS.apk IBUS-HANGUL.apk

The package conflicts with the stock two. It gets no security updates from
Alpine: rebuild it for each `ibus` or `ibus-hangul` update. Keep builds
local until redistribution terms have been reviewed.

# Chromium without GTK on Alpine

Alpine's `chromium` package requires `gtk4.0`. `chromium.lua` takes the signed
`chromium` package and builds `chromium-tamlinux` without that one requirement.
The signed package's files are unchanged, including the setuid
`chrome-sandbox` helper. The recipe adds the two files described below.

On musl 1.2.6 `pwrite` calls `pwritev2`, which Chromium's graphics sandbox
answers by killing the graphics process. `pwrite.c` uses `pwrite64` instead,
except on `O_APPEND` files, where only musl's call writes at the offset. The
package loads it from `/etc/chromium/tamlinux-pwrite.conf`, so it applies to
Chromium started as `chromium`, not to `/usr/lib/chromium/chromium` run
directly. Programs that Chromium starts inherit it.

Build as for IBus above, in another empty directory. It also needs a C
compiler and `linux-headers`. Keep `pwrite.c` and `pwrite-probe.c` beside the
recipe.

    lua5.5 /absolute/path/chromium.lua CHROMIUM.apk

The key that signs the result must be trusted where the package is installed.
Install `chromium-tamlinux` before running Grow, together with the matching
`chromium-common`. The recipe stops if the signature is bad, if the toolkit
requirements change or if the package gains an install script. It also stops
when `pwrite-probe.c` finds that musl no longer calls `pwritev2`: take the
preload out of the recipes then. No build check covers the other way out, a
Chromium that allows the call. To test for it on an update, start
`/usr/lib/chromium/chromium` headless and look for a seccomp failure.

The package gets no updates from Alpine: rebuild it for each `chromium`
update. Its release number is Alpine's plus one. Keep builds local until
redistribution terms have been reviewed.

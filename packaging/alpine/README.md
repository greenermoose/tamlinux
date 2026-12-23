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

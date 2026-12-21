# Stock Lua for the Gentoo bootstrap

Use this temporary overlay before building the bud on amd64 OpenRC.
Check Gentoo for a compatible official 5.5 package first. Leave the
system Lua selection alone. The two 5.5 providers conflict.

Keep this directory in a trusted, root-owned checkout at a fixed revision.
For a checkout at /opt/tamlinux, put the following in
`/etc/portage/repos.conf/tamlinux.conf`.

```ini
[tamlinux]
location = /opt/tamlinux/packaging/gentoo
auto-sync = no
```

The [upstream archive](https://www.lua.org/ftp/lua-5.5.1.tar.gz)
has [SHA-256](https://www.lua.org/ftp/)
`1c4b4068d67061f2a2231ad2b5422e77acea1487ea9890f6320af614f4373dce`.
For the offline trial use a read-only filesystem mirror with
`distfiles/layout.conf` and `distfiles/d6/lua-5.5.1.tar.gz`.
Block external networking for Portage. A mirror setting alone allows
fallback. Stop on a missing or damaged archive and have the mirror
operator restore the verified copy.

```sh
GENTOO_MIRRORS=/mirror/distfiles emerge =dev-lang/tamlinux-lua-5.5.1::tamlinux
lua5.5 -E -v
luac5.5 -v
pkg-config --cflags --libs lua5.5
```

Use `LUA=lua5.5` for builds that accept it. The default module paths
include /usr/share/lua/5.5 and /usr/lib/lua/5.5 even with `-E`.

In a disposable root with Gentoo Lua selected, compare the default
interpreter, compiler and library checksums before and after installation,
a revision upgrade and unmerge. Check embedding against both libraries
and loading a C module with `-E`. Retire the overlay when official Lua
passes these checks and the ffi and bit trials with stock Lua and tam-moon.
Switch providers in a separate trial before changing a working installation.

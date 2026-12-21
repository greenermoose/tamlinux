# Tamlinux temporary Gentoo overlay

This overlay supplies packages missing from the pinned Gentoo `20261220`
snapshot and `23.0` binary repository for Bear Swamp on amd64 OpenRC:

- `dev-lang/tamlinux-lua-5.5.1` — stock Lua 5.5 alongside Gentoo's Lua 5.4.
- `app-misc/brightnessctl-0.5.1` — backlight/LED brightness utility built
  without systemd (`90-brightnessctl.rules` udev rules for `video`/`input`).
- `www-client/tamlinux-chromium-bin-159.0.8154.112_p1` — official
  `ungoogled-software/ungoogled-chromium-portablelinux` binary release with
  native Wayland Ozone (since `www-client/chromium` was removed from
  `::gentoo` in Bug #982204, and `pf4public`'s `-bin` builds omit Wayland).
  Installs `/opt/tamlinux-chromium`, `/usr/bin/chromium` (loading
  `~/.config/chromium-flags.conf` and defaulting to `--ozone-platform=wayland`
  when `WAYLAND_DISPLAY` is set), and `/usr/share/applications/chromium.desktop`.

Keep this directory in a trusted, root-owned checkout at a fixed revision.
For a checkout at `/opt/tamlinux`, put the following in
`/etc/portage/repos.conf/tamlinux.conf`.

```ini
[tamlinux]
location = /opt/tamlinux/packaging/gentoo
auto-sync = no
```

For offline trials, provide a read-only filesystem mirror with
`distfiles/layout.conf` (`0 = filename-hash BLAKE2B 8`) and:

- `distfiles/d6/lua-5.5.1.tar.gz`
  (SHA-256 `1c4b4068d67061f2a2231ad2b5422e77acea1487ea9890f6320af614f4373dce`)
- `distfiles/8d/brightnessctl-0.5.1.tar.gz`
  (SHA-256 `a68869e23f56ac4f2e28f1783002810ddbf10f95e1af9b48b2912fb169f46994`)
- `distfiles/a1/ungoogled-chromium-159.0.8154.112-1-x86_64_linux.tar.xz`
  (SHA-256 `d80a20197637712e6d93d28803e7dc24fff72e567571284d6c6c5a5f3bceff1c`)

Block external networking for Portage. A mirror setting alone allows
fallback. Stop on a missing or damaged archive and have the mirror
operator restore the verified copy.

```sh
GENTOO_MIRRORS=/mirror/distfiles emerge \
  =dev-lang/tamlinux-lua-5.5.1::tamlinux \
  =app-misc/brightnessctl-0.5.1::tamlinux \
  =www-client/tamlinux-chromium-bin-159.0.8154.112_p1::tamlinux
lua5.5 -E -v
luac5.5 -v
pkg-config --cflags --libs lua5.5
brightnessctl -V
chromium --version
```

Use `LUA=lua5.5` for builds that accept it. The default module paths
include `/usr/share/lua/5.5` and `/usr/lib/lua/5.5` even with `-E`.

Retire each package when an equivalent official Gentoo package passes
the same checks (D322).

-- SPDX-License-Identifier: GPL-3.0-or-later
-- Run in an empty private build directory. Only verified Arch input is unpacked.
local function quote(s) return "'" .. s:gsub("'", "'\\''") .. "'" end
local function run(cmd) assert(os.execute(cmd), cmd) end
local function read(cmd)
    local f = assert(io.popen(cmd))
    local out = f:read("a")
    assert(f:close(), cmd)
    return out
end
local source = assert(arg[0]:match("^(.*)/"), "invoke by path")
local input = assert(arg[1], "expected path to signed Arch package")
local function copy(path, dest)
    run("cp --reflink=auto -- " .. quote(path) .. " " .. dest)
end
assert(read("ls -A") == "", "build directory must be empty")
copy(input, "arch.pkg.tar.zst")
copy(input .. ".sig", "arch.pkg.tar.zst.sig")
run("pacman-key --verify arch.pkg.tar.zst.sig arch.pkg.tar.zst")
local info = read("bsdtar -xOf arch.pkg.tar.zst .PKGINFO")
local fields, deps, gtk = {}, {}, 0
for k, v in info:gmatch("\n([%w_]+) = ([^\n]+)") do
    fields[k] = v
    if k == "depend" then
        if v == "gtk3" then gtk = gtk + 1 else deps[#deps+1] = quote(v) end
    end
end
assert(fields.pkgname == "chromium" and fields.arch == "x86_64" and #deps > 0)
assert(gtk == 1, "Arch toolkit dependencies changed, review or retire this package")
local ver, rel = fields.pkgver:match("^([%d.]+)%-([%d.]+)$")
assert(ver, "unexpected Arch version")
copy(source .. "/chromium.c", "chromium.c")
for _, name in ipairs({ "check.lua", "chromium-tamlinux.hook", "tam-pane-portals.conf" }) do
    copy(source .. "/" .. name, name)
end
local function digest(name) return assert(read("sha256sum " .. name):match("^%x+")) end
local f = assert(io.open("PKGBUILD","w"))
f:write(([[
pkgname=chromium-tamlinux
pkgver=%s
pkgrel=%s.1
pkgdesc='Arch Chromium for the native Tamlinux portal'
arch=(x86_64)
license=(BSD-3-Clause)
url=https://www.chromium.org/
depends=(%s lua libsecret oo7 xdg-desktop-portal)
provides=('chromium=%s')
conflicts=(chromium)
options=(!strip !debug)
source=(arch.pkg.tar.zst chromium.c check.lua chromium-tamlinux.hook tam-pane-portals.conf)
noextract=(arch.pkg.tar.zst)
sha256sums=(%s %s %s %s %s)
build() {
    cc $CFLAGS -Wall -Wextra -Werror chromium.c $LDFLAGS -o launcher
}
package() {
    bsdtar --no-same-owner -xpf arch.pkg.tar.zst -C "$pkgdir" --exclude 'usr/lib/chromium/libqt*_shim.so' usr
    install -m755 launcher "$pkgdir/usr/bin/chromium"
    install -Dm644 check.lua "$pkgdir/usr/share/chromium-tamlinux/check.lua"
    install -Dm644 tam-pane-portals.conf "$pkgdir/etc/xdg/xdg-desktop-portal/tam-pane-portals.conf"
    install -Dm644 chromium-tamlinux.hook "$pkgdir/usr/share/libalpm/hooks/chromium-tamlinux.hook"
    echo native > "$pkgdir/usr/share/chromium-tamlinux/profile"
    echo "$pkgver-${pkgrel%%%%.*}" > "$pkgdir/usr/share/chromium-tamlinux/arch-version"
    test -u "$pkgdir/usr/lib/chromium/chrome-sandbox"
    test -x "$pkgdir/usr/lib/chromium/chromium"
}
]]):format(ver, rel, table.concat(deps," "), fields.pkgver,
    digest("arch.pkg.tar.zst"), digest("chromium.c"), digest("check.lua"),
    digest("chromium-tamlinux.hook"), digest("tam-pane-portals.conf")))
assert(f:close())
run("makepkg --nodeps --noconfirm")

-- Local Arch split of IBus core and its test engine. No GTK panels or setup.
local function input(path, name)
    assert(path and not path:find("'"), "expected a path without single quotes")
    local file = name .. ".pkg.tar.zst"
    for _, ext in ipairs({ "", ".sig" }) do
        assert(os.execute("cp -- '" .. path .. ext .. "' " .. file .. ext))
    end
    assert(os.execute("pacman-key --verify " .. file .. ".sig " .. file))
    local pipe = assert(io.popen("bsdtar -xOf " .. file .. " .PKGINFO"))
    local text = pipe:read("a")
    assert(pipe:close())
    assert(text:match("\npkgname = ([^\n]+)") == name and text:find("\narch = x86_64\n"))
    local version = assert(text:match("\npkgver = ([%d.]+%-%d+)\n"))
    pipe = assert(io.popen("sha256sum " .. file))
    local hash = assert(pipe:read("l"):match("^%x+"))
    assert(pipe:close())
    return version, hash
end
assert(os.execute('test -z "$(ls -A)"'), "use an empty build directory")
local core, a = input(arg[1], "ibus")
local engine, b = input(arg[2], "ibus-hangul")
local version, release = core:match("^(.+)%-(%d+)$")
local f = assert(io.open("PKGBUILD", "w"))
f:write(([[
pkgname=ibus-tamlinux
pkgver=%s
pkgrel=%s.1
pkgdesc='IBus Wayland client with Hangul %s for Tamlinux'
arch=(x86_64)
license=(LGPL-2.1-or-later GPL-2.0-or-later)
url=https://github.com/ibus/ibus
conflicts=(ibus ibus-hangul)
depends=('libibus=%s' libhangul glib2 libx11 wayland libxkbcommon dconf glibc)
source=(ibus.pkg.tar.zst ibus-hangul.pkg.tar.zst)
noextract=("${source[@]}")
sha256sums=(%s %s)
options=(!strip !debug)
package() {
    bsdtar --no-same-owner -xf ibus.pkg.tar.zst -C "$pkgdir" \
        usr/bin/ibus usr/bin/ibus-daemon usr/lib/ibus/ibus-{dconf,engine-simple,wayland} \
        usr/share/ibus/component/{simple,dconf}.xml usr/share/ibus/keymaps \
        usr/share/glib-2.0/schemas/org.freedesktop.ibus.gschema.xml
    bsdtar --no-same-owner -xf ibus-hangul.pkg.tar.zst -C "$pkgdir" \
        usr/lib/ibus/ibus-engine-hangul usr/share/ibus/component/hangul.xml \
        usr/share/glib-2.0/schemas/org.freedesktop.ibus.engine.hangul.gschema.xml
    sed -i '/<setup>/d' "$pkgdir/usr/share/ibus/component/hangul.xml"
}
]]):format(version, release, engine, version, a, b))
assert(f:close())
assert(os.execute("makepkg --nodeps --noconfirm"))

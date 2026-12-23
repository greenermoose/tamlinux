-- Local Alpine split of IBus core and its test engine. No GTK panels or setup.
local function read(cmd)
    local pipe = assert(io.popen(cmd))
    local text = pipe:read("a")
    assert(pipe:close(), cmd)
    return text
end
local function input(path, name)
    assert(path and not path:find("'"), "expected a path without single quotes")
    local file = name .. ".apk"
    assert(os.execute("cp -- '" .. path .. "' " .. file))
    assert(os.execute("apk verify " .. file), "signature check failed: " .. path)
    local text = "\n" .. read("tar -xzOf " .. file .. " .PKGINFO")
    assert(text:match("\npkgname = ([^\n]+)") == name and text:find("\narch = x86_64\n"))
    return assert(text:match("\npkgver = ([%d.]+)%-r%d+\n")), text
end
assert(os.execute('test -z "$(ls -A)"'), "use an empty build directory")
local version, info = input(arg[1], "ibus")
local libibus = assert(info:match("\nprovides = (so:libibus%-1%.0%.so%.5=[%d.]+)\n"))
local hangul = input(arg[2], "ibus-hangul")
local f = assert(io.open("APKBUILD", "w"))
f:write(([[
pkgname=ibus-tamlinux
pkgver=%s
pkgrel=1
pkgdesc="IBus Wayland client with Hangul %s for Tamlinux"
url=https://github.com/ibus/ibus
arch=x86_64
license="LGPL-2.1-or-later AND GPL-2.0-only"
depends="dbus dconf so:libc.musl-x86_64.so.1 so:libglib-2.0.so.0 so:libgobject-2.0.so.0
	so:libgio-2.0.so.0 so:libintl.so.8 so:libX11.so.6 so:libwayland-client.so.0
	so:libxkbcommon.so.0 so:libdconf.so.1 so:libhangul.so.1 !ibus !ibus-hangul"
provides="%s"
options="!strip !check !tracedeps"
source="ibus.apk ibus-hangul.apk"
package() {
	mkdir -p "$pkgdir"
	tar -xpzf "$srcdir"/ibus.apk -C "$pkgdir" --wildcards \
		usr/bin/ibus usr/bin/ibus-daemon 'usr/lib/libibus-1.0.so.*' \
		usr/lib/ibus/ibus-dconf usr/lib/ibus/ibus-engine-simple usr/lib/ibus/ibus-wayland \
		usr/share/ibus/component/simple.xml usr/share/ibus/component/dconf.xml \
		usr/share/ibus/keymaps usr/share/glib-2.0/schemas/org.freedesktop.ibus.gschema.xml
	tar -xpzf "$srcdir"/ibus-hangul.apk -C "$pkgdir" \
		usr/lib/ibus/ibus-engine-hangul usr/share/ibus/component/hangul.xml \
		usr/share/glib-2.0/schemas/org.freedesktop.ibus.engine.hangul.gschema.xml
	sed -i '/<setup>/d' "$pkgdir"/usr/share/ibus/component/hangul.xml
}
]]):format(version, hangul, libibus))
assert(f:close())
assert(os.execute("abuild checksum && abuild -d"))

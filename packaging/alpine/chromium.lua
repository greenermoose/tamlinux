-- SPDX-License-Identifier: GPL-3.0-or-later
-- Repack the signed Alpine Chromium package without its GTK requirement.
local function read(cmd)
    local pipe = assert(io.popen(cmd))
    local text = pipe:read("a")
    assert(pipe:close(), cmd)
    return text
end
local path = arg[1]
assert(path and not path:find("'"), "expected a path without single quotes")
assert(os.execute('test -z "$(ls -A)"'), "use an empty build directory")
assert(os.execute("cp -- '" .. path .. "' chromium.apk"))
assert(os.execute("apk verify chromium.apk"), "signature check failed: " .. path)

-- The repack copies files only, so an install script would be lost.
for entry in read("tar -tzf chromium.apk"):gmatch("[^\n]+") do
    assert(not entry:find("^%.") or entry == ".PKGINFO" or entry:find("^%.SIGN%."),
        "input has control files this recipe would drop: " .. entry)
end

local info = "\n" .. read("tar -xzOf chromium.apk .PKGINFO")
assert(info:match("\npkgname = ([^\n]+)") == "chromium" and info:find("\narch = x86_64\n"))
local version, release = info:match("\npkgver = ([%d.]+)%-r(%d+)\n")
assert(version, "unexpected Alpine version")
release = math.tointeger(release) + 1

local depends, gtk = {}, 0
for dep in info:gmatch("\ndepend = ([^\n]+)") do
    local name = dep:lower()
    assert(not name:find('["$`\\ ]'), "unexpected dependency: " .. dep)
    if dep == "gtk4.0" then
        gtk = gtk + 1
    else
        assert(not (name:find("gtk") or name:find("^qt%d") or name:find("^so:libqt")),
            "Alpine toolkit dependencies changed, review this package: " .. dep)
        depends[#depends + 1] = dep
    end
end
assert(gtk == 1, "Alpine toolkit dependencies changed, review or retire this package")

local provides = { ("chromium=%s-r%d"):format(version, release) }
for command in info:gmatch("\nprovides = (cmd:[%w._-]+)=[^\n]+") do
    provides[#provides + 1] = ("%s=%s-r%d"):format(command, version, release)
end

local f = assert(io.open("APKBUILD", "w"))
f:write(([[
pkgname=chromium-tamlinux
pkgver=%s
pkgrel=%d
pkgdesc="Alpine Chromium without the GTK requirement"
url=https://www.chromium.org/
arch=x86_64
license=BSD-3-Clause
depends="%s"
provides="%s"
replaces=chromium
options="!strip !check !tracedeps !fhs suid"
source=chromium.apk
package() {
	mkdir -p "$pkgdir"
	tar -xpzf "$srcdir"/chromium.apk -C "$pkgdir" --exclude='.*'
	test -u "$pkgdir"/usr/lib/chromium/chrome-sandbox
	test -x "$pkgdir"/usr/lib/chromium/chromium
}
]]):format(version, release, table.concat(depends, " "), table.concat(provides, " ")))
assert(f:close())
assert(os.execute("abuild checksum && abuild -d"))

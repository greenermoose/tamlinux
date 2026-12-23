-- Local Void split of the IBus daemon and its test engine. No GTK panels or setup.
-- Void's own libibus package stays.
-- It also holds the keymaps and component files.
local function read(cmd)
    local pipe = assert(io.popen(cmd))
    local text = pipe:read("a")
    assert(pipe:close(), cmd)
    return text
end
local function quoted(path)
    assert(path and not path:find("'"), "expected a path without single quotes")
    return "'" .. path .. "'"
end
-- XBPS signs each package's SHA256 with the repository key that the system trusts.
local function signed(file)
    for plist in read("ls /var/db/xbps/keys/*.plist"):gmatch("[^\n]+") do
        local f = assert(io.open(plist))
        local data = f:read("a"):match("<key>public%-key</key>%s*<data>(.-)</data>")
        f:close()
        if data then
            local b64 = assert(io.open("key.b64", "w"))
            b64:write((data:gsub("%s", "")), "\n")
            assert(b64:close())
            assert(os.execute("openssl base64 -d -A -in key.b64 -out key.pem"))
            if os.execute("openssl dgst -sha256 -verify key.pem -signature "
                    .. file .. ".sig2 " .. file .. " >/dev/null 2>&1") then
                return true
            end
        end
    end
    return false
end
-- Only the verified copies are indexed, so xbps reads nothing else.
local repo = "xbps-query -i --repository=input "
local function input(path, name)
    local base = assert(path:match("([^/']+%.xbps)$"), "expected a .xbps file")
    assert(base:sub(1, #name + 1) == name .. "-", "expected the " .. name .. " package")
    local file = "input/" .. base
    assert(os.execute("cp -- " .. quoted(path) .. " " .. file))
    assert(os.execute("cp -- " .. quoted(path .. ".sig2") .. " " .. file .. ".sig2"))
    assert(signed(file), "signature check failed: " .. path)
    assert(os.execute("xbps-rindex -a " .. file .. " >/dev/null"))
    local function prop(key)
        return (read(repo .. "-p " .. key .. " " .. name):gsub("%s+$", ""))
    end
    local version = assert(prop("pkgver"):match("^" .. name:gsub("%-", "%%-") .. "%-([%d.]+_%d+)$"))
    local arch = prop("architecture")
    assert(arch:match("^x86_64"), "unexpected architecture")
    return version, arch
end
local function extract(name, path, mode)
    local target = "root" .. path
    assert(os.execute("mkdir -p " .. quoted(target:match("^(.*)/"))))
    assert(os.execute(repo .. "--cat=" .. quoted(path) .. " " .. name .. " > " .. quoted(target)))
    assert(os.execute("test -s " .. quoted(target)), "missing from " .. name .. ": " .. path)
    assert(os.execute("chmod " .. mode .. " " .. quoted(target)))
end
assert(os.execute('test -z "$(ls -A)"'), "use an empty build directory")
assert(os.execute("mkdir input root"))
local version, arch = input(arg[1], "ibus")
local hangul = input(arg[2], "ibus-hangul")
local upstream, revision = version:match("^([%d.]+)_(%d+)$")
for _, path in ipairs({ "/usr/bin/ibus", "/usr/bin/ibus-daemon", "/usr/libexec/ibus-dconf",
        "/usr/libexec/ibus-engine-simple", "/usr/libexec/ibus-wayland" }) do
    extract("ibus", path, "755")
end
extract("ibus-hangul", "/usr/lib/ibus/ibus-engine-hangul", "755")
-- Arch and Alpine keep the Wayland client here, and the desktop starts it from here.
assert(os.execute("ln -s /usr/libexec/ibus-wayland root/usr/lib/ibus/ibus-wayland"))
extract("ibus", "/usr/share/glib-2.0/schemas/org.freedesktop.ibus.gschema.xml", "644")
extract("ibus-hangul", "/usr/share/ibus/component/hangul.xml", "644")
extract("ibus-hangul", "/usr/share/glib-2.0/schemas/org.freedesktop.ibus.engine.hangul.gschema.xml", "644")
assert(os.execute("sed -i '/<setup>/d' root/usr/share/ibus/component/hangul.xml"))
-- xbps-create adds no triggers, so compile the schemas here.
local script = assert(io.open("root/INSTALL", "w"))
script:write([[
#!/bin/sh
case "$1" in
post) usr/bin/glib-compile-schemas usr/share/glib-2.0/schemas ;;
esac
]])
assert(script:close())
assert(os.execute("chmod 755 root/INSTALL"))
local name = ("ibus-tamlinux-%s_%d"):format(upstream, tonumber(revision) + 1)
assert(os.execute(table.concat({
    "xbps-create -A", arch, "-n", name,
    "-s 'IBus Wayland client with Hangul", hangul, "for Tamlinux'",
    "-l 'LGPL-2.1-or-later, GPL-2.0-or-later'",
    "-H https://github.com/ibus/ibus",
    "-D 'libibus-" .. version .. " glib>=0 libhangul>=0 dconf>=0 dbus>=0 libX11>=0 wayland>=0 libxkbcommon>=0'",
    "-C 'ibus>=0 ibus-hangul>=0'",
    "--shlib-requires 'libc.so libibus-1.0.so.5 libgio-2.0.so.0 libgobject-2.0.so.0 "
        .. "libglib-2.0.so.0 libX11.so.6 libwayland-client.so.0 libxkbcommon.so.0 "
        .. "libdconf.so.1 libhangul.so.1'",
    "root",
}, " ")))

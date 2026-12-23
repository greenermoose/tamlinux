-- SPDX-License-Identifier: GPL-3.0-or-later
-- Add-on for Void's stock Chromium: preload ../alpine/pwrite.c so that the
-- graphics sandbox survives musl. /usr/local/bin comes before /usr/bin, so
-- "chromium" and its desktop entry start through this launcher.
local here = arg[0]:match("^(.*)/") or "."
assert(not here:find("'"), "expected a recipe path without single quotes")
assert(os.execute('test -z "$(ls -A)"'), "use an empty build directory")
assert(os.execute("mkdir -p root/usr/lib/chromium-tamlinux-pwrite root/usr/local/bin"))
local cc = "cc -O2 -Wall -Werror "
assert(os.execute(cc .. "-o pwrite-probe '" .. here .. "/../alpine/pwrite-probe.c'"))
assert(os.execute("./pwrite-probe"), "musl no longer needs this package, or the check failed: retire it")
assert(os.execute(cc .. "-shared -fPIC -o root/usr/lib/chromium-tamlinux-pwrite/pwrite.so '"
    .. here .. "/../alpine/pwrite.c'"))

local launcher = assert(io.open("root/usr/local/bin/chromium", "w"))
launcher:write([[
#!/bin/sh
export LD_PRELOAD="/usr/lib/chromium-tamlinux-pwrite/pwrite.so${LD_PRELOAD:+:$LD_PRELOAD}"
exec /usr/bin/chromium "$@"
]])
assert(launcher:close())
assert(os.execute("chmod 755 root/usr/local/bin/chromium root/usr/lib/chromium-tamlinux-pwrite/pwrite.so"))
assert(os.execute("xbps-create -A x86_64-musl -n chromium-tamlinux-pwrite-1_1"
    .. " -s 'Keep the Chromium graphics sandbox working on musl'"
    .. " -l GPL-3.0-or-later -H https://github.com/greenermoose/tamlinux"
    .. " -D 'chromium>=0 musl>=0' --shlib-requires libc.so root"))

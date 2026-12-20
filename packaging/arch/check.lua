-- Check the Arch release against the exact input recorded by repack.lua.
local function read(cmd)
    local f = assert(io.popen("LC_ALL=C " .. cmd))
    local text = f:read("a")
    assert(f:close(), cmd)
    return text
end
local root = arg[1] or "/"
local function version(name)
    return assert(read("/usr/bin/pacman -Si extra/" .. name):match("\nVersion%s*:%s*(%S+)"))
end
local function installed(name)
    local f = assert(io.open(root .. "/usr/share/chromium-tamlinux/" .. name))
    local value = f:read("l")
    f:close()
    return value
end
local current = version("chromium")
local base = installed("arch-version")
if current ~= base then
    for _, v in ipairs({ current, base }) do
        assert(v:match("^[%d.]+%-[%d.]+$"), "review unexpected Chromium version")
    end
    if assert(tonumber(read("/usr/bin/vercmp " .. current .. " " .. base))) <= 0 then
        io.stderr:write(("Arch database %s is behind or equivalent to packaged %s. Check after the next full sync.\n"):format(current, base))
        os.exit(0)
    end
    io.stderr:write(("Chromium needs review. Packaged %s, Arch %s. Rebuild from the signed Arch package.\n"):format(base, current))
    os.exit(1)
end
print("Chromium matches the local Arch sync database at " .. base)

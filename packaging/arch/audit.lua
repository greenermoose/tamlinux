-- Inspect installed package names, including transitive dependencies.
-- Run on the target, or supply an absolute path to its mounted root.
local root = arg[1] or "/"
assert(root:sub(1,1) == "/")
local pipe = assert(io.popen("pacman --root '" .. root:gsub("'", "'\\''") .. "' -Qq"))
local blocked, count, browser = {}, 0, false
for name in pipe:lines() do
    count = count + 1
    if name == "chromium-tamlinux" then browser = true end
    if name:match("^gtk%d") or name:match("^qt%d") or name:match("^lib32%-gtk%d")
        or name:match("^lib32%-qt%d") or name == "xdg-desktop-portal-gtk"
        or name == "xdg-desktop-portal-kde" then
        blocked[#blocked + 1] = name
    end
end
assert(pipe:close(), "could not read package database")
assert(count > 0, "empty package database")
if #blocked > 0 then
    io.stderr:write("Toolkit packages found: " .. table.concat(blocked, ", ") .. "\n")
    os.exit(1)
end
assert(browser, "missing chromium-tamlinux")
print(("Checked %d installed packages for standard Arch GTK and Qt names"):format(count))

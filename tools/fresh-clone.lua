#!/usr/bin/env lua
-- SPDX-License-Identifier: GPL-3.0-or-later
-- Clone every component at its pin, then build, test and install each into a
-- throwaway prefix. See README-tools.

local USAGE = [[
usage: lua tools/fresh-clone.lua --source DIR_OR_URL [options]

  --source S     where to clone from: S/<component> (required)
  --lock FILE    pins to check (default: components.lock beside tools/)
  --work DIR     empty or new folder to work in (default: a new one in /tmp)
  --only NAMES   comma-separated components to test; the ones that others
                 build against are still built and installed
  --lua NAME     Lua command for make (default: lua5.5 off Arch, else lua)
  --keep         keep sources and the prefix after a passing run
  --profile      measure builds and incremental edits in the disposable clones
]]

-- Components that others build against, in the order they must be built.
local FIRST = { "tam-moon", "libtam", "tam-atom", "tam-pane", "tam-bud", "tam-twig" }
-- "make install" alone leaves these libtam libraries out.
local INSTALL_GOALS = {
  libtam = "install install-display install-session install-kms install-tam-session",
}

local function die(message)
  io.stderr:write("fresh-clone: ", message, "\n")
  os.exit(2)
end

local function quote(text)
  return "'" .. tostring(text):gsub("'", "'\\''") .. "'"
end

local function run(command)
  return os.execute(command) == true
end

local function capture(command)
  local pipe = assert(io.popen(command, "r"))
  local text = pipe:read("a")
  local ok = pipe:close()
  return ok and (text:gsub("%s+$", "")) or nil
end

local function exists(path)
  local file = io.open(path, "r")
  if file then file:close() end
  return file ~= nil
end

local options = {}
do
  local takes_value = { source = true, lock = true, work = true, only = true, lua = true }
  local index = 1
  while index <= #arg do
    local name = arg[index]:match("^%-%-(.+)$")
    if name == "help" then io.write(USAGE) os.exit(0) end
    if name == "keep" then
      options.keep = true
    elseif name == "profile" then
      options.profile = true
    elseif name and takes_value[name] then
      index = index + 1
      options[name] = arg[index] or die("--" .. name .. " needs a value")
    else
      die("unknown argument " .. arg[index] .. "\n" .. USAGE)
    end
    index = index + 1
  end
end
if not options.source then die("--source is required\n" .. USAGE) end

local here = arg[0]:match("^(.*)/[^/]*$") or "."
local lock = options.lock or (here .. "/../components.lock")

local pins, order = {}, {}
do
  local file = io.open(lock, "r") or die("cannot read " .. lock)
  for line in file:lines() do
    if not line:match("^%s*$") and not line:match("^#") then
      local name, pin = line:match("^([%w][%w._-]*)%s+(%x+)%s*$")
      if not name or #pin ~= 40 then die("bad line in " .. lock .. ": " .. line) end
      if pins[name] then die(name .. " is pinned twice") end
      pins[name] = pin
      order[#order + 1] = name
    end
  end
  file:close()
  if #order == 0 then die(lock .. " pins nothing") end
  local rank = {}
  for index, name in ipairs(FIRST) do rank[name] = index end
  local place = {}
  for index, name in ipairs(order) do place[name] = rank[name] or #FIRST + index end
  table.sort(order, function(a, b) return place[a] < place[b] end)
end

local wanted
if options.only then
  wanted = {}
  for name in options.only:gmatch("[^,]+") do
    if not pins[name] then die(name .. " is not in " .. lock) end
    wanted[name] = true
  end
end

local source = options.source:gsub("/+$", "")
if exists(source .. "/.") then
  source = capture("cd " .. quote(source) .. " && pwd -P") or die("cannot enter " .. source)
end

local work
if options.work then
  if not run("mkdir -p " .. quote(options.work)) then die("cannot create " .. options.work) end
  work = capture("cd " .. quote(options.work) .. " && pwd -P")
  if capture("ls -A " .. quote(work)) ~= "" then die(work .. " is not empty") end
else
  work = capture("mktemp -d /tmp/tam-fresh.XXXXXX") or die("mktemp failed")
end

local src, home, logs = work .. "/src", work .. "/home", work .. "/logs"
local prefix, guard = home .. "/.local", work .. "/guard"
for _, path in ipairs({ src, home, logs, guard, work .. "/run" }) do
  if not run("mkdir -m 700 -p " .. quote(path)) then die("cannot create " .. path) end
end
-- A test must never gain privileges.
for _, name in ipairs({ "sudo", "pkexec", "doas" }) do
  local file = assert(io.open(guard .. "/" .. name, "w"))
  file:write("#!/bin/sh\necho 'fresh-clone: ", name, " is blocked' >&2\nexit 126\n")
  file:close()
  assert(run("chmod 755 " .. quote(guard .. "/" .. name)))
end

local lua = options.lua
if not lua then
  local release = io.open("/etc/os-release", "r")
  local text = release and release:read("a") or ""
  if release then release:close() end
  local arch = ("\n" .. text):match('\nID="?arch"?\n') ~= nil
  lua = (not arch and capture("command -v lua5.5")) and "lua5.5" or "lua"
end

-- Nothing from the caller's session: no display, bus, config or home.
local environment = {
  "HOME=" .. home,
  "PATH=" .. guard .. ":" .. prefix .. "/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin",
  "XDG_RUNTIME_DIR=" .. work .. "/run",
  "PKG_CONFIG_PATH=" .. prefix .. "/lib/pkgconfig",
  "GIT_CEILING_DIRECTORIES=" .. work,
  "USER=" .. (os.getenv("USER") or "nobody"),
  "LOGNAME=" .. (os.getenv("USER") or "nobody"),
  "SHELL=/bin/sh",
  "TERM=xterm-256color",
  "LANG=C.UTF-8",
}
for index, item in ipairs(environment) do environment[index] = quote(item) end
local clean = "env -i " .. table.concat(environment, " ")
-- Where make finds what earlier components installed. Unversioned names, so a
-- test can still set its own. tam-moon builds on nothing and tests these.
local lua_paths = " " .. quote("LUA_CPATH=" .. prefix .. "/lib/lua/5.5/?.so;;") .. " "
  .. quote("LUA_PATH=" .. src .. "/libtam/lua/?.lua;" .. prefix .. "/share/tamlinux/lua/?.lua;;")

local jobs = capture("nproc") or "2"
local profile = work .. "/profile.tsv"
if options.profile then
  local file = assert(io.open(profile, "w"))
  file:write("component\tphase\twall_s\tcpu_s\tmaxrss_kib\tcc_commands\tstatus\n")
  file:close()
end

local function step(name, phase, command)
  local log = logs .. "/" .. name .. "." .. phase .. ".log"
  io.write("  ", phase, " ... ")
  io.flush()
  local start = os.time()
  local ok
  if options.profile and phase ~= "clone" then
    ok = run(quote(arg[-1]) .. " " .. quote(here .. "/measure.lua") .. " "
      .. quote(profile) .. " " .. quote(name) .. " " .. quote(phase) .. " "
      .. quote(log) .. " " .. quote(command))
  else
    ok = run("{ " .. command .. " ; } </dev/null >" .. quote(log) .. " 2>&1")
  end
  io.write(ok and "ok" or "FAILED", " (", os.time() - start, " s)\n")
  if not ok then
    io.write("    log: ", log, "\n")
  end
  io.flush()
  return ok
end

local result = {}
io.write("fresh-clone: working in ", work, "\n")

-- Clone everything before building: some components read their siblings.
for _, name in ipairs(order) do
  io.write("clone ", name, "\n")
  local target = quote(src .. "/" .. name)
  local ok = step(name, "clone", clean .. " git clone --quiet --no-checkout --no-hardlinks -- "
    .. quote(source .. "/" .. name) .. " " .. target .. " && " .. clean .. " git -C " .. target
    .. " checkout --quiet --detach " .. pins[name])
  result[name] = { clone = ok }
end

local make_lua = lua ~= "lua" and (" LUA=" .. quote(lua)) or ""
local function make(name)
  return "cd " .. quote(src .. "/" .. name) .. " && " .. clean
    .. (name ~= "tam-moon" and lua_paths or "") .. " make" .. make_lua
end

-- Only touch inputs in the newly created clone. Use the same representative
-- source and header across runs and print their paths alongside the timing.
local function incremental(name, command)
  if not step(name, "repeat", command) then return false end
  if name == "tam-alot" then return true end
  local dir = src .. "/" .. name
  for _, probe in ipairs({ { "source", "'src/*.c'" }, { "header", "'src/*.h' 'include/*.h'" },
                           { "version", "VERSION" } }) do
    local path = capture("git -C " .. quote(dir) .. " ls-files -- " .. probe[2] .. " | head -1")
    if path and path ~= "" then
      io.write("    ", probe[1], " ", path, "\n")
      if not run("touch -ch -- " .. quote(dir .. "/" .. path))
        or not step(name, probe[1], command) then return false end
    end
  end
  return true
end

-- Build and install everything before testing anything: some tests run
-- programs that are built later.
io.write("\nbuild and install\n")
for index, name in ipairs(order) do
  local entry = result[name]
  if entry.clone then
    io.write("[", index, "/", #order, "] ", name, "\n")
    local command = make(name) .. " -j" .. jobs
    if options.profile and name == "tam-alot" then command = command .. " corpus" end
    entry.build = step(name, "build", command)
    if entry.build then
      entry.install = step(name, "install", make(name) .. " -j" .. jobs .. " " .. (INSTALL_GOALS[name] or "install"))
      if options.profile and entry.install then
        entry.incremental = incremental(name, command .. (name == "tam-bud" and " command" or ""))
      end
    end
  end
end

io.write("\ntest\n")
for index, name in ipairs(order) do
  local entry = result[name]
  if entry.build and (not wanted or wanted[name]) then
    io.write("[", index, "/", #order, "] ", name, "\n")
    entry.test = step(name, "test", make(name) .. " test")
  end
end

-- A test may leave a daemon behind. Only processes started here have this HOME.
local left = capture("for p in /proc/[0-9]*; do grep -qzxF " .. quote("HOME=" .. home)
  .. " $p/environ 2>/dev/null && [ ${p#/proc/} != $$ ] && printf '%s %s\\n' ${p#/proc/} "
  .. "\"$(cat $p/comm 2>/dev/null)\"; done; true")
for pid, command in (left or ""):gmatch("(%d+) ([^\n]+)") do
  io.write("stopping a process a test left running: ", command, " (", pid, ")\n")
  run("kill " .. pid .. " 2>/dev/null")
end

local lines, failed = {}, 0
for _, name in ipairs(order) do
  local entry = result[name]
  local bad
  for _, phase in ipairs({ "clone", "build", "install", "incremental", "test" }) do
    if entry[phase] == false then bad = phase break end
  end
  if bad then failed = failed + 1 end
  local verdict = bad and ("FAIL " .. bad)
    or (wanted and not wanted[name]) and "built, not tested"
    or "pass"
  lines[#lines + 1] = string.format("%-12s %s  %s", name, pins[name]:sub(1, 12), verdict)
end
lines[#lines + 1] = string.format("%d of %d failed", failed, #order)

local report = table.concat(lines, "\n") .. "\n"
io.write("\n", report)
local file = assert(io.open(work .. "/report.txt", "w"))
file:write(report)
file:close()

if failed == 0 and not options.keep then
  -- Some build trees hold read-only folders.
  run("chmod -R u+w " .. quote(src) .. " " .. quote(home))
  run("rm -rf -- " .. quote(src) .. " " .. quote(home))
end
io.write("Report and logs: ", work, "\n")
os.exit(failed == 0 and 0 or 1)

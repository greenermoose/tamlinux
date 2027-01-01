#!/usr/bin/env lua5.5
-- SPDX-License-Identifier: GPL-3.0-or-later
-- Every component must build with the libtam and tam-atom it is given, and
-- with no other copy. Broken copies are planted where a build must not look.
-- See README-tools.

local USAGE = [[
usage: lua tools/check-prefixes.lua [options]

  --source DIR   folder holding the clones (default: the one above this clone)
  --fixed DIR    take a component from here instead when DIR has it
  --only NAMES   comma-separated components to check
  --keep         keep the work folder after a passing run

The last commit of each clone is checked. Uncommitted work is not.
]]

local function die(message)
  io.stderr:write("check-prefixes: ", message, "\n")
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

local function read(path)
  local file = io.open(path, "r")
  if not file then return "" end
  local text = file:read("a")
  file:close()
  return text
end

local function write(path, text)
  local file = assert(io.open(path, "w"))
  assert(file:write(text))
  assert(file:close())
end

local here = arg[0]:match("^(.*)/[^/]*$") or "."
local options = { source = here .. "/../.." }
do
  local takes_value = { source = true, fixed = true, only = true }
  local index = 1
  while index <= #arg do
    local name = arg[index]:match("^%-%-(.+)$")
    if name == "help" then io.write(USAGE) os.exit(0) end
    if name == "keep" then
      options.keep = true
    elseif name and takes_value[name] then
      index = index + 1
      options[name] = arg[index] or die("--" .. name .. " needs a value")
    else
      die("unknown argument " .. arg[index] .. "\n" .. USAGE)
    end
    index = index + 1
  end
end

local function folder(path)
  return capture("cd " .. quote(path) .. " 2>/dev/null && pwd -P") or die("cannot enter " .. path)
end
local source = folder(options.source)
local fixed = options.fixed and folder(options.fixed)

local function clone_of(name)
  if fixed and run("test -e " .. quote(fixed .. "/" .. name .. "/.git")) then return fixed .. "/" .. name end
  return source .. "/" .. name
end

-- tam-zest builds for other systems and downloads packages to do it.
local SKIP = { ["libtam"] = true, ["tam-atom"] = true, ["tam-zest"] = true }

-- A component is checked when one of its Makefiles mentions either library.
local names, wanted = {}, nil
if options.only then
  wanted = {}
  for name in options.only:gmatch("[^,]+") do wanted[name] = true end
end
for name in (capture("ls " .. quote(source)) or ""):gmatch("[^\n]+") do
  if not SKIP[name] and (not wanted or wanted[name])
    and run("git -C " .. quote(clone_of(name)) .. " grep -qiE 'libtam|tam-atom' HEAD -- Makefile 'src/**/Makefile' 2>/dev/null") then
    names[#names + 1] = name
  end
  if wanted then wanted[name] = nil end
end
if wanted and next(wanted) then die("no clone of " .. next(wanted) .. " in " .. source) end
if #names == 0 then die("nothing to check in " .. source) end

local work = capture("mktemp -d /tmp/tam-prefixes.XXXXXX") or die("mktemp failed")
local src, stage, logs = work .. "/src", work .. "/stage", work .. "/logs"
-- One home holds broken libraries; the other holds good ones.
local broken_home, good_home = work .. "/broken-home", work .. "/good-home"
for _, path in ipairs({ src, stage, logs, broken_home, good_home }) do
  assert(run("mkdir -p " .. quote(path)))
end

local function copy(name, into)
  local target = into .. "/" .. name
  if not run("mkdir -p " .. quote(target) .. " && git -C " .. quote(clone_of(name))
    .. " archive HEAD | tar -xf - -C " .. quote(target)) then
    die("cannot copy the last commit of " .. name)
  end
end

local jobs = tonumber(capture("nproc")) or 2
-- Builds have no network need and take seconds; the time limit ends a stuck one.
local function make(name, home, goal, settings)
  return "env -i " .. quote("HOME=" .. home) .. " PATH=/usr/local/bin:/usr/bin:/bin LANG=C.UTF-8 TERM=dumb "
    .. quote("GIT_CEILING_DIRECTORIES=" .. work) .. " "
    -- A Tamlinux login sets this, so a build must not trust it over a folder
    -- it is given.
    .. quote("PKG_CONFIG_PATH=" .. home .. "/.local/lib/pkgconfig") .. " "
    .. quote("LUA_PATH=" .. src .. "/libtam/lua/?.lua;;")
    .. " timeout 120 make -C " .. quote(name) .. " MAKE_TIMER= " .. goal .. " " .. settings
end

-- The good libraries.
local given = quote("LIBTAM_PREFIX=" .. stage) .. " " .. quote("ATOM_PREFIX=" .. stage)
for _, name in ipairs({ "libtam", "tam-atom" }) do
  copy(name, src)
  local log = logs .. "/" .. name .. ".log"
  if not run(make(src .. "/" .. name, good_home, "install", quote("PREFIX=" .. stage) .. " "
    .. (name == "tam-atom" and given or "") .. " -j" .. jobs) .. " </dev/null >" .. quote(log) .. " 2>&1") then
    die(name .. " does not build; log: " .. log)
  end
end
assert(run("cp -a " .. quote(stage) .. " " .. quote(broken_home .. "/.local")))
assert(run("ln -s " .. quote(stage) .. " " .. quote(good_home .. "/.local")))

-- Break the copies a build must not use. The pkg-config files still work and
-- keep their versions, so only using one shows the fault.
local function plant(place, label)
  local marker = "WRONG_LIBRARY_" .. label
  for path in (capture("find " .. quote(place) .. " -name '*.h' -o -name '*.a'") or ""):gmatch("[^\n]+") do
    write(path, path:match("%.h$") and "#error " .. marker .. "\n" or "/* " .. marker .. " */ !\n")
  end
end
plant(broken_home .. "/.local", "HOME")
plant(src .. "/libtam", "NEIGHBOUR")
plant(src .. "/tam-atom", "NEIGHBOUR")
for path in (capture("ls " .. quote(broken_home .. "/.local/lib/pkgconfig") .. "/*.pc") or ""):gmatch("[^\n]+") do
  local pattern, place = stage:gsub("%p", "%%%0"), broken_home .. "/.local"
  local text, count = read(path):gsub(pattern, function() return place end)
  if count == 0 then die("cannot plant " .. path) end
  write(path, text)
end

-- Each component is built twice, from separate copies so that both can run
-- at once: with the folders named, and with nothing named.
local GOALS = { ["tam-bud"] = "command" }
-- Parts of tam-twig are built only by its install.
local STAGED = { ["tam-twig"] = true }
local MODES = {
  { id = "named", text = "folders named", home = broken_home, settings = given },
  { id = "default", text = "nothing named", home = good_home, settings = "" },
}
local each = 4
local list = {}
for _, mode in ipairs(MODES) do
  local place = work .. "/" .. mode.id
  assert(run("mkdir -p " .. quote(place)))
  for _, library in ipairs({ "libtam", "tam-atom" }) do
    assert(run("ln -s " .. quote(src .. "/" .. library) .. " " .. quote(place .. "/" .. library)))
  end
  for _, name in ipairs(names) do
    copy(name, place)
    local base = logs .. "/" .. name .. "." .. mode.id
    write(base .. ".sh", make(place .. "/" .. name, mode.home, GOALS[name] or STAGED[name] and "install " .. quote("DESTDIR=" .. place .. "/out") or "", mode.settings .. " -j" .. each)
      .. " </dev/null >" .. quote(base .. ".log") .. " 2>&1 && echo ok >" .. quote(base .. ".ok") .. "\n")
    list[#list + 1] = base .. ".sh"
  end
end
write(work .. "/list", table.concat(list, "\n") .. "\n")
run("xargs -P " .. math.max(1, jobs // each) .. " -n 1 sh <" .. quote(work .. "/list"))

local function verdict(name, mode)
  local base = logs .. "/" .. name .. "." .. mode.id
  local log = read(base .. ".log")
  local place = mode.id == "named" and broken_home .. "/.local" or nil
  if log:find("WRONG_LIBRARY_NEIGHBOUR", 1, true) then return "uses the checkout beside it" end
  if log:find("WRONG_LIBRARY_HOME", 1, true) then return "uses ~/.local" end
  if read(base .. ".ok") ~= "" then return nil end
  -- The linker names a broken library but does not print what is in it.
  for line in log:gmatch("[^\n]+") do
    if line:find("/ld:", 1, true) or line:find("^ld") or line:find("file format not recognized", 1, true) then
      if place and line:find(place, 1, true) then return "uses ~/.local" end
      if line:find("/libtam/build/", 1, true) or line:find("/tam-atom/build/", 1, true) then
        return "uses the checkout beside it"
      end
    end
  end
  return "does not build; log: " .. base .. ".log"
end

local failed = 0
for _, name in ipairs(names) do
  local faults = {}
  for _, mode in ipairs(MODES) do
    local fault = verdict(name, mode)
    if fault then faults[#faults + 1] = mode.text .. ": " .. fault end
  end
  if #faults > 0 then failed = failed + 1 end
  io.write(string.format("%-10s %s\n", name, #faults == 0 and "pass" or "FAIL " .. table.concat(faults, "; ")))
end
io.write(failed, " of ", #names, " failed\n")
if failed == 0 and not options.keep then
  run("rm -rf -- " .. quote(work))
else
  io.write("Logs: ", logs, "\n")
end
os.exit(failed == 0 and 0 or 1)

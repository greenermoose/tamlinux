#!/usr/bin/env lua5.5
-- SPDX-License-Identifier: GPL-3.0-or-later
-- Run: lua tools/test-fresh-clone.lua
-- fresh-clone must pass a good sample, report broken ones and keep secrets of
-- the caller's session away from tests.

local here = arg[0]:match("^(.*)/[^/]*$") or "."
local lua = arg[-1]

local function quote(text)
  return "'" .. tostring(text):gsub("'", "'\\''") .. "'"
end

local function run(command)
  return os.execute(command) == true
end

local function read(path)
  local file = assert(io.open(path, "r"))
  local text = file:read("a")
  file:close()
  return text
end

local function capture(command)
  local pipe = assert(io.popen(command, "r"))
  local text = pipe:read("a")
  pipe:close()
  return (text:gsub("%s+$", ""))
end

local root = capture("mktemp -d /tmp/tam-fresh-test.XXXXXX")
assert(root:match("^/tmp/tam%-fresh%-test%."), "mktemp failed")

local function sample(name, build, test)
  local dir = root .. "/source/" .. name
  assert(run("mkdir -p " .. quote(dir)))
  local file = assert(io.open(dir .. "/Makefile", "w"))
  file:write("all:\n\t", build, "\ntest:\n\t", test, "\ninstall:\n\ttrue\n")
  file:close()
  local git = "git -C " .. quote(dir) .. " -c user.name=t -c user.email=t@example.invalid "
  assert(run(git .. "init -q && " .. git .. "add Makefile && " .. git
    .. "commit -q --no-gpg-sign -m sample"))
  return name .. " " .. capture(git .. "rev-parse HEAD")
end

local function check(label, lines, extra)
  local lock = root .. "/" .. label .. ".lock"
  local file = assert(io.open(lock, "w"))
  file:write(table.concat(lines, "\n"), "\n")
  file:close()
  local output = root .. "/" .. label .. ".out"
  local ok = run("WAYLAND_DISPLAY=leak " .. quote(lua) .. " " .. quote(here .. "/fresh-clone.lua")
    .. " --source " .. quote(root .. "/source") .. " --lock " .. quote(lock)
    .. " --work " .. quote(root .. "/" .. label) .. " " .. (extra or "")
    .. " >" .. quote(output) .. " 2>&1")
  return ok, read(output)
end

local good = sample("good", "true",
  'test -z "$$WAYLAND_DISPLAY" && test "$$HOME" != ' .. quote(os.getenv("HOME")) .. " && ! sudo true")
local bad_test = sample("bad-test", "true", "false")
local bad_build = sample("bad-build", "false", "true")

local leaves = sample("leaves", "true", "sleep 60 >/dev/null 2>&1 &")

local ok, out = check("left", { leaves })
assert(ok, out)
assert(out:find("left running: sleep", 1, true), out)

ok, out = check("pass", { good })
assert(ok, out)
assert(out:find("0 of 1 failed", 1, true), out)

ok, out = check("fail", { bad_test, bad_build, good,
  "missing " .. string.rep("0", 40) })
assert(not ok, "a broken sample passed:\n" .. out)
assert(out:match("bad%-test +%x+ +FAIL test"), out)
assert(out:match("bad%-build +%x+ +FAIL build"), out)
assert(out:match("missing +%x+ +FAIL clone"), out)
assert(out:match("good +%x+ +pass"), out)
assert(out:find("3 of 4 failed", 1, true), out)

ok, out = check("only", { good, bad_test }, "--only good")
assert(ok, out)
assert(out:match("bad%-test +%x+ +built, not tested"), out)

if pcall(require, "ffi") then
  ok, out = check("profile", { good, bad_build }, "--profile")
  assert(not ok and out:match("bad%-build +%x+ +FAIL build"), out)
  local report = read(root .. "/profile/profile.tsv")
  assert(report:find("good\trepeat\t", 1, true) and report:find("bad-build\tbuild\t", 1, true), report)
end

assert(run("rm -rf -- " .. quote(root)))
print("fresh-clone: all tests passed")

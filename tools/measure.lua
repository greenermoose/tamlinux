#!/usr/bin/env lua5.5
-- SPDX-License-Identifier: GPL-3.0-or-later
-- One process per measurement so the child high-water mark starts at zero.
-- Linux LP64, Lua 5.5 with tam-moon's ffi module on the measuring host.
local ffi = require("ffi")
ffi.cdef[[
struct interval { long sec, fraction; };
struct usage { struct interval user, system; long maxrss; long unused[13]; };
int getrusage(int who, struct usage *usage);
int clock_gettime(int clock, struct interval *now);
]]
local function now()
    local ts = ffi.new("struct interval[1]")
    assert(ffi.C.clock_gettime(1, ts) == 0)
    return tonumber(ts[0].sec) + tonumber(ts[0].fraction) / 1e9
end
local function seconds(tv)
    return tonumber(tv.sec) + tonumber(tv.fraction) / 1e6
end
local function quote(value)
    return "'" .. value:gsub("'", "'\\''") .. "'"
end

local report, name, phase, log, command = table.unpack(arg)
assert(command, "usage: measure.lua REPORT NAME PHASE LOG COMMAND")
local start = now()
local ok, reason, code = os.execute("{ " .. command .. " ; } </dev/null >" .. quote(log) .. " 2>&1")
local wall = now() - start
local usage = ffi.new("struct usage[1]")
assert(ffi.C.getrusage(-1, usage) == 0)
local cpu = seconds(usage[0].user) + seconds(usage[0].system)
local commands = 0
for line in io.lines(log) do
    local tool = line:match("^%s*([^%s]+)")
    if tool == "cc" or tool == "gcc" or tool == "clang" then commands = commands + 1 end
end
local status = reason == "signal" and 128 + code or code
local file = assert(io.open(report, "a"))
assert(file:write(("%s\t%s\t%.4f\t%.4f\t%d\t%d\t%d\n"):format(name, phase, wall,
    cpu, tonumber(usage[0].maxrss), commands, status)))
assert(file:close())
os.exit(ok and 0 or status)

#!/usr/bin/env lua5.5
-- SPDX-License-Identifier: GPL-3.0-or-later
-- Run: lua tools/test-check-prefixes.lua
-- check-prefixes must pass a good sample and name each kind of fault.

local here = arg[0]:match("^(.*)/[^/]*$") or "."
local lua = arg[-1]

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
  return (text:gsub("%s+$", "")), ok
end

local root = capture("mktemp -d /tmp/tam-prefixes-test.XXXXXX")
assert(root:match("^/tmp/tam%-prefixes%-test%."), "mktemp failed")

local function sample(name, files)
  local dir = root .. "/source/" .. name
  for path, text in pairs(files) do
    assert(run("mkdir -p " .. quote((dir .. "/" .. path):match("^(.*)/"))))
    local file = assert(io.open(dir .. "/" .. path, "w"))
    file:write(text)
    file:close()
  end
  local git = "git -C " .. quote(dir) .. " -c user.name=t -c user.email=t@example.invalid "
  assert(run(git .. "init -q && " .. git .. "add . && " .. git .. "commit -q --no-gpg-sign -m sample"))
end

-- Two small libraries laid out like the real ones.
local function library(archive, header, call, pc)
  return {
    ["include/" .. header] = "int " .. call .. "(void);\n",
    ["lib.c"] = "int " .. call .. "(void) { return 0; }\n",
    [pc .. ".pc.in"] = "prefix=@P@\n\nName: " .. pc .. "\nDescription: sample\nVersion: 1.0.0\n"
      .. "Cflags: -I${prefix}/include\nLibs: -L${prefix}/lib -l" .. archive .. "\n",
    Makefile = ([[
install:
	mkdir -p build $(PREFIX)/lib/pkgconfig $(dir $(PREFIX)/include/HEADER)
	cc -c lib.c -o build/lib.o
	ar rcs build/libARCHIVE.a build/lib.o
	cp build/libARCHIVE.a $(PREFIX)/lib/
	cp include/HEADER $(PREFIX)/include/HEADER
	sed 's|@P@|$(PREFIX)|' PC.pc.in > $(PREFIX)/lib/pkgconfig/PC.pc
]]):gsub("ARCHIVE", archive):gsub("HEADER", header):gsub("PC", pc),
  }
end
sample("libtam", library("tam", "tam.h", "tam_sample", "libtam"))
sample("tam-atom", library("atom", "atom/atom.h", "atom_sample", "tam-atom"))

local MAIN = "#include <tam.h>\n#include <atom/atom.h>\nint main(void) { return tam_sample() + atom_sample(); }\n"
local function program(name, makefile)
  sample(name, { ["main.c"] = MAIN, Makefile = makefile })
end
local LINK = "\n\tcc $(INCLUDES) -o main main.c $(LIBRARIES)\n"

program("good", [[
LIBTAM_PREFIX ?= $(HOME)/.local
ATOM_PREFIX ?= $(HOME)/.local
INCLUDES = -I$(ATOM_PREFIX)/include -I$(LIBTAM_PREFIX)/include
LIBRARIES = $(ATOM_PREFIX)/lib/libatom.a $(LIBTAM_PREFIX)/lib/libtam.a
all:]] .. LINK)
program("home-headers", [[
INCLUDES = $(shell pkg-config --cflags libtam tam-atom)
LIBRARIES = $(shell pkg-config --libs tam-atom libtam)
all:]] .. LINK)
program("home-archive", [[
LIBTAM_PREFIX ?= $(HOME)/.local
ATOM_PREFIX ?= $(HOME)/.local
INCLUDES = -I$(ATOM_PREFIX)/include -I$(LIBTAM_PREFIX)/include
LIBRARIES = $(HOME)/.local/lib/libatom.a $(LIBTAM_PREFIX)/lib/libtam.a
all:]] .. LINK)
program("neighbour", [[
LIBTAM_PREFIX ?= $(HOME)/.local
INCLUDES = -I../tam-atom/include -I$(LIBTAM_PREFIX)/include
LIBRARIES = ../tam-atom/build/libatom.a $(LIBTAM_PREFIX)/lib/libtam.a
all:]] .. LINK)
program("neighbour-archive", [[
LIBTAM_PREFIX ?= $(HOME)/.local
ATOM_PREFIX ?= $(HOME)/.local
INCLUDES = -I$(ATOM_PREFIX)/include -I$(LIBTAM_PREFIX)/include
LIBRARIES = ../tam-atom/build/libatom.a $(LIBTAM_PREFIX)/lib/libtam.a
all:]] .. LINK)
program("broken", "# libtam\nall:\n\tfalse\n")
sample("inner", { Makefile = "all:\n\t$(MAKE) -C src/one\n", ["src/one/main.c"] = MAIN,
  ["src/one/Makefile"] = "INCLUDES = -I../../../tam-atom/include -I$(HOME)/.local/include\nall:" .. LINK })
sample("unrelated", { Makefile = "all:\n\tfalse\n" })
-- Uncommitted work is not checked.
assert(run("echo 'not a makefile' >" .. quote(root .. "/source/good/Makefile")))

local command = quote(lua) .. " " .. quote(here .. "/check-prefixes.lua") .. " --source " .. quote(root .. "/source")
local function expect(out, name, text)
  local line = ("\n" .. out .. "\n"):match("\n(" .. name:gsub("%-", "%%-") .. " +[^\n]+)\n")
  assert(line and line:find(text, 1, true), name .. ": wanted '" .. text .. "' in:\n" .. out)
end

local out, ok = capture(command .. " 2>&1")
assert(not ok, out)
expect(out, "good", "pass")
expect(out, "home-headers", "FAIL folders named: uses ~/.local")
expect(out, "home-archive", "FAIL folders named: uses ~/.local")
expect(out, "neighbour", "FAIL folders named: uses the checkout beside it; nothing named: uses the checkout beside it")
expect(out, "neighbour-archive", "FAIL folders named: uses the checkout beside it")
expect(out, "inner", "FAIL folders named: uses the checkout beside it")
expect(out, "broken", "does not build")
assert(not out:find("unrelated", 1, true), out)
assert(out:find("6 of 7 failed", 1, true), out)
local logs = out:match("Logs: (/tmp/tam%-prefixes%.%w+)/logs")
assert(logs, out)
run("rm -rf -- " .. quote(logs))

out, ok = capture(command .. " --only good 2>&1")
assert(ok and out:find("0 of 1 failed", 1, true) and not out:find("Logs:", 1, true), out)

-- A fixed copy elsewhere stands in for the clone.
assert(run("mkdir " .. quote(root .. "/fixed") .. " && cp -a " .. quote(root .. "/source/good") .. " "
  .. quote(root .. "/fixed/neighbour")))
out, ok = capture(command .. " --only neighbour --fixed " .. quote(root .. "/fixed") .. " 2>&1")
assert(ok, out)

local before = capture("ls -d /tmp/tam-prefixes.* 2>/dev/null")
out, ok = capture(command .. " --only absent 2>&1")
assert(capture("ls -d /tmp/tam-prefixes.* 2>/dev/null") == before, "left a folder behind")
assert(not ok and out:find("no clone of absent", 1, true), out)

run("rm -rf -- " .. quote(root))
print("check-prefixes: all tests passed")

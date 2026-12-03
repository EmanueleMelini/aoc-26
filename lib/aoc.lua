-- lib/aoc.lua — small helpers for Advent of Code.
--
-- Usage (from the project root):
--   local aoc = require("lib.aoc")
--
-- This file only holds plumbing (reading input, printing, timing).
-- Parsing helpers (split, ints, ...) belong in lib/utils.lua.

local M = {}

-- Reads the whole file as a string.
-- Strips \r (files saved on Windows) and trailing newlines.
function M.read(path)
  if not path then
    error("aoc.read: missing file path", 2)
  end
  local f, err = io.open(path, "r")
  if not f then error(err, 2) end
  local text = f:read("a")
  f:close()
  text = text:gsub("\r", ""):gsub("\n+$", "")
  return text
end

-- Reads a file located in the same folder as the running script:
-- inside days/01/solution.lua, aoc.input("example.txt") reads days/01/example.txt.
function M.input(name)
  local dir = (arg and arg[0] or ""):match("^(.*)/") or "."
  local path = dir .. "/" .. name
  local text = M.read(path)
  if text == "" then
    error(path .. " is empty: paste the puzzle text into it first", 2)
  end
  return text
end

-- Splits a text into lines (empty lines in the middle are kept).
function M.lines(text)
  local out = {}
  for line in (text .. "\n"):gmatch("(.-)\n") do
    out[#out + 1] = line
  end
  return out
end

-- Splits a string into an array of single characters.
function M.chars(line)
  local out = {}
  for char in line:gmatch(".") do
    out[#out + 1] = char
  end
  return out
end

-- Turns any value (nested tables included) into a readable string.
-- print(tbl) only shows "table: 0x...", so use aoc.pp(tbl) when debugging.
local function dump(v, indent, seen)
  indent = indent or ""
  seen = seen or {}
  if type(v) == "string" then return (string.format("%q", v):gsub("\\\n", "\\n")) end
  if type(v) ~= "table" then return tostring(v) end
  if seen[v] then return "<circular reference>" end
  local mt = getmetatable(v)
  if mt and mt.__tostring then return tostring(v) end
  seen[v] = true

  local n, count = #v, 0
  for _ in pairs(v) do count = count + 1 end

  local parts = {}
  if count == n then
    -- array: if it only holds plain values, print it on one line
    local flat = true
    for i = 1, n do
      if type(v[i]) == "table" then flat = false break end
    end
    for i = 1, n do
      parts[i] = dump(v[i], indent .. "  ", seen)
    end
    if flat then
      seen[v] = nil
      return "{" .. table.concat(parts, ", ") .. "}"
    end
    for i = 1, n do parts[i] = indent .. "  " .. parts[i] end
  else
    -- dictionary: sorted keys, so the output is stable
    local keys = {}
    for k in pairs(v) do keys[#keys + 1] = k end
    table.sort(keys, function(a, b)
      local ta, tb = type(a), type(b)
      if ta ~= tb then return ta < tb end
      if ta == "number" or ta == "string" then return a < b end
      return tostring(a) < tostring(b)
    end)
    for _, k in ipairs(keys) do
      local ks
      if type(k) == "string" and k:match("^[%a_][%w_]*$") then
        ks = k
      else
        ks = "[" .. dump(k, indent, seen) .. "]"
      end
      parts[#parts + 1] = indent .. "  " .. ks .. " = " .. dump(v[k], indent .. "  ", seen)
    end
  end
  seen[v] = nil
  if #parts == 0 then return "{}" end
  return "{\n" .. table.concat(parts, ",\n") .. "\n" .. indent .. "}"
end
M.dump = dump

-- "Pretty print": like print, but shows the contents of tables.
function M.pp(...)
  local parts = {}
  for i = 1, select("#", ...) do
    parts[i] = dump((select(i, ...)))
  end
  print(table.concat(parts, "  "))
end

-- Runs fn(...) and prints its result and the elapsed time.
function M.time(label, fn, ...)
  local t0 = os.clock()
  local result = fn(...)
  local ms = (os.clock() - t0) * 1000
  print(string.format("%s: %s   (%.1f ms)", label, tostring(result), ms))
  return result
end

return M

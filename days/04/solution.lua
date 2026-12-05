-- Advent of Code — Day 04
--
-- Run with  ./aoc run 4  (or with the IDE shortcut).

local aoc = require("lib.aoc")

-- false = example only. Set it to true once the example gives the right answer:
-- the real input runs too.
local REAL_INPUT = true

-- Turns the input text into the data structure you need.
local function parse(text)
  return aoc.lines(text)
end

local function fits(tb, tot)
  local map = {}
  for j, c in ipairs(tb) do
    local col = (j - 1) % tot + 1
    if c ~= "?" then
      if map[col] == nil then
        map[col] = c
      elseif map[col] ~= c then
        return false
      end
    end
  end
  return true
end

local function find_barcode(barcode)
  local w = 1
  local c = aoc.chars(barcode)
  while not fits(c, w) do w = w + 1 end
  return w
end

local function part1(data)
  local s = 0
  for _, k in ipairs(data) do
    s = s + find_barcode(k)
  end
  return s
end

local function part2(data)
  return find_barcode(table.concat(data))
end

-- parse is called once per part on purpose: if part1 mutates the data, part2 starts clean

local example = aoc.input("example.txt")
aoc.time("Part 1 (example)", part1, parse(example))
aoc.time("Part 2 (example)", part2, parse(example))

if REAL_INPUT then
  local input = aoc.input("input.txt")
  aoc.time("Part 1", part1, parse(input))
  aoc.time("Part 2", part2, parse(input))
end

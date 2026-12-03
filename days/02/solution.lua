-- Advent of Code — Day 02
--
-- Run with  ./aoc run 2  (or with the IDE shortcut).

local aoc = require("lib.aoc")

-- false = example only. Set it to true once the example gives the right answer:
-- the real input runs too.
local REAL_INPUT = true

-- Turns the input text into the data structure you need.
local function parse(text)
  return aoc.chars(text)
end

local field = {r=1,o=2,y=3,g=4,b=5,v=6}

local function program(data)
  local distance = 0
  local actual = "r"
  for _, k in ipairs(data) do
    distance = distance + (k ~= actual and field[k] - field[actual] or 0) + (field[k] <= field[actual] and 6 or 0)
    actual = k
  end
  return distance
end

local function part1(data)
  return program(data)
end

local function part2(data)
  table.sort(data, function(x, y)
    return (field[x] ~= field[y]) and (field[x] == 1 or (field[y] ~= 1 and field[x] > field[y]))
  end)
  return program(data)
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

-- Advent of Code — Day {{DAY}}
--
-- Run with  ./aoc run {{N}}  (or with the IDE shortcut).

local aoc = require("lib.aoc")

-- false = example only. Set it to true once the example gives the right answer:
-- the real input runs too.
local REAL_INPUT = false

-- Turns the input text into the data structure you need.
local function parse(text)
  return aoc.lines(text)
end

local function part1(data)
  return nil
end

local function part2(data)
  return nil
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

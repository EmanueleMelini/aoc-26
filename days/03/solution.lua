-- Advent of Code — Day 03
--
-- Run with  ./aoc run 3  (or with the IDE shortcut).

local aoc = require("lib.aoc")

-- false = example only. Set it to true once the example gives the right answer:
-- the real input runs too.
local REAL_INPUT = true

local function search(map, x, y)
  local squares = 0
  for starty = y + 1, #map[1] do
    if map[x][starty] == "#"
      and x + (starty - y) <= #map and map[x + (starty - y)][y] == "#"
      and map[x + (starty - y)][starty] == "#"
    then
      squares = squares + 1
    end
  end
  return squares
end

local function search2(map, x, y)
  local squares = 0
  for startx = x, #map do
    for starty = y + 1, #map[1] do
      if map[startx][starty] == "#"
        and startx + (starty - y) <= #map and starty - (startx - x) > 0 and map[startx + (starty - y)][starty - (startx - x)] == "#"
        and startx + (starty - y) - (startx - x) > 0 and map[startx + (starty - y) - (startx - x)][starty - (startx - x) - (starty - y)] == "#"
      then
        squares = squares + 1
      end
    end
  end
  return squares
end

-- Turns the input text into the data structure you need.
local function parse(text)
  local map = {}
  for i, k in ipairs(aoc.lines(text)) do
    map[#map + 1] = aoc.chars(k)
  end
  return map
end

local function part1(data)
  local squares = 0
  for i, lines in ipairs(data) do
    for j, chars in ipairs(lines) do
      if data[i][j] == "#" then
        squares = squares + search(data, i, j)
      end
    end
  end
  return squares
end

local function part2(data)
  local squares = 0
  for i, lines in ipairs(data) do
    for j, chars in ipairs(lines) do
      if data[i][j] == "#" then
        squares = squares + search2(data, i, j)
      end
    end
  end
  return squares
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

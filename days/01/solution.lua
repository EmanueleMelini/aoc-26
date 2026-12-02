-- Advent of Code — Day 01
--
-- Run with  ./aoc run 1  (or with the IDE shortcut).

local aoc = require("lib.aoc")

-- false = example only. Set it to true once the example gives the right answer:
-- the real input runs too.
local REAL_INPUT = true

-- Turns the input text into the data structure you need.
local function parse(text)
  return aoc.lines(text)
end

local function order_data(data, asc)
  local ids = {}
  for i, f in ipairs(data) do
    ids[f] = (ids[f] or 0) + 1
  end
  local lista = {}
  for k, v in pairs(ids) do
    lista[#lista + 1] = { key = k, n = v}
  end
  table.sort(lista, function(p, q)
    if p.n ~= q.n then
      if asc then return p.n > q.n 
      else return p.n < q.n
      end
    end
    return p.key < q.key
  end)
  return lista
end

local function part1(data)
  local lista = order_data(data, true)
  local top1, top2, top3 = table.unpack(lista)
  return top1.key*top2.key*top3.key
end

local function part2(data)
  local lista = order_data(data, false)
  local top1, top2, top3 = table.unpack(lista)
  return top1.key*top2.key*top3.key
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

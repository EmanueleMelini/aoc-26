# Advent of Code in Lua

My [Advent of Code](https://adventofcode.com/) solutions, written in Lua.

## Requirements

Lua 5.4 or newer (developed with Lua 5.5). LuaJIT won't do: it is stuck at Lua 5.1, without 64-bit integers or `//`.

```bash
brew install lua
lua -v
```

## Usage

All commands run from the project root.

```bash
./aoc new 3     # create days/03/ from the template
./aoc run 3     # run days/03/solution.lua
```

1. Paste the puzzle example into `days/03/example.txt` and your input into `days/03/input.txt`.
2. Write `parse`, `part1` and `part2` in `days/03/solution.lua`.
3. Run it.

Which inputs a day runs on is set at the top of its `solution.lua`:

```lua
local REAL_INPUT = false
```

`false` runs the example only; once it matches the expected answer, switch to `true` to run the real input as well. The output shows each answer and how long it took:

```
Part 1 (example): 142   (0.1 ms)
Part 2 (example): nil   (0.0 ms)
```

`aoc.input("name.txt")` reads a file from the day's folder, so a second example (common in part 2) can go in `example2.txt` with one extra line at the bottom of the solution.

For debugging, `aoc.pp(value)` prints tables with their contents (`print` only shows `table: 0x...`).

## Layout

```
aoc                    runner (new / run / file)
template/solution.lua  template for each day
lib/aoc.lua            plumbing: input, read, lines, chars, pp, dump, time
lib/utils.lua          parsing and data-structure helpers
days/NN/solution.lua   one puzzle per folder
```

Puzzle inputs and examples (`days/**/*.txt`) are not committed: Advent of Code asks not to redistribute them. To run a solution, add your own.

## IntelliJ IDEA

The official JetBrains Lua plugin can't run files, so run them through an External Tool (Settings → Tools → External Tools → +):

- Program: `$ProjectFileDir$/aoc`
- Arguments: `file $FilePath$`
- Working directory: `$ProjectFileDir$`

Then bind it to a shortcut under Settings → Keymap → External Tools.

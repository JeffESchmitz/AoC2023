# Day 6 · Wait For It

## Context and status

- Day/part: Day 6, Parts 1 and 2.
- Status: implemented and verified against both public examples. Parts 1 and 2 are confirmed with personal input.
- Help used: mixed coaching and direct implementation.

## What made the problem clearer

- Goal: for each race, count the whole-millisecond hold times that make the boat travel farther than that race's record. Multiply those counts together. The answer is a single count of ways, with no unit.
- The page's example has three races. Race 1 lasts 7 ms with a 9 mm record. Race 2 lasts 15 ms with a 40 mm record. Race 3 lasts 30 ms with a 200 mm record.
- The rules say holding the button uses up race time, and the boat moves only after release. The speed equals the hold time, in mm per ms.
- Hold time is an integer from `0` through the race duration, inclusive.
- Distance is `holdTime * (raceTime - holdTime)`.
- The result must be strictly greater than the record.

## How the session went

- Understanding came first. The goal and the example trace settled the model before any algorithm was chosen: hold time is the only decision, and it both sets the speed and uses up race time.
- Race 2 was traced by hand. Holding for 12 ms leaves 3 ms of travel at 12 mm per ms, which is 36 mm, short of the 40 mm record. That matches the page's winning range of 4 to 11 ms.
- The Part 2 text was not visible in a signed-out browser, which showed only Part 1. Part 2 stays hidden there until Part 1 is answered from the signed-in account.
- Implementation came after the approach was clear. The counting method is described below.

## The approach

The parsed input stores matching race times and records. Part 1 zips those arrays and multiplies each race's winning hold-time count.

For each race, the lower half of the hold-time range is monotonic: distances increase up to the midpoint and then decrease symmetrically. A binary search finds the first hold time in `0...time/2` whose distance beats the record. The symmetry of
`h * (T - h)` around `T / 2` gives the matching upper hold time as `T - lowerHoldTime`.

The count is therefore:

```text
T - (2 * lowerHoldTime) + 1
```

This is `O(log T)` per race and `O(R)` storage for parsed races, aside from the input lines.

Part 2 removes the number grouping by concatenating the parsed time values and concatenating the parsed record values. It then uses the same binary-search counting helper for the one combined race.

## A useful boundary check

An exact tie does not win. A five-millisecond race with a six-millimeter record has hold-time distances of `0, 4, 6, 6, 4, 0`, so none beat the record and the count is `0`.

## Evidence

- `swift test --filter AoCTests.Day06Tests --skip '_solution'`
- Result: 3 sample tests passed. Part 1 produced `288`; Part 2 produced `71503`; the exact-record boundary produced `0`.
- `swift test --filter AoCTests.Day06Tests/testDay06_part1_solution`
- Result: the personal-input Part 1 test passed with the independently confirmed expected answer `140220`.
- `swift test --filter Day06Tests`: 5 tests passed, including the personal-input Part 1 and Part 2 solution tests. The Part 2 test uses the confirmed expected answer `39570185`.

## Next time

- Recognize a discrete quadratic predicate in a bounded integer range.
- Search for the first threshold instead of enumerating every hold time.
- Use symmetry only after confirming the expression is symmetric, and keep a strict comparison for the record.
- Add exact-tie and zero/full-duration boundary cases before relying on a formula.
- Before coding Part 2, confirm which part the page shows for the signed-in account. A signed-out view can hide it.

Links: [Puzzle](https://adventofcode.com/2023/day/6) · [Solver](../../Sources/Day06.swift) · [Tests](../../Tests/Day06Tests.swift) · [Learning log](README.md)

# Day 6 · Wait For It

## Context and status

- Day/part: Day 6, Part 1 (Part 2 not yet reached).
- Status: exploring. The goal is confirmed in our own words; the example trace is in progress; no code has been written.
- Help used: coaching in learning mode, one question at a time. No hints beyond the questions so far, and no implementation.

## What made the problem clearer

- Goal: for each race, count the whole-millisecond hold times that make the boat travel farther than that race's record. Multiply those counts together. The answer is a single count of ways, with no unit.
- The page's example has three races. Race 1 lasts 7 ms with a 9 mm record. Race 2 lasts 15 ms with a 40 mm record. Race 3 lasts 30 ms with a 200 mm record.
- The rules say holding the button uses up race time, and the boat moves only after release. The speed equals the hold time, in mm per ms.

## Open questions

- In the story, what does the example's product of 288 measure?
- Race 2 at 12 ms: what speed does the boat have when released, and how much time is left to move? Does it beat 40 mm?

## Evidence

- No code or tests have changed yet. `Tests/Day06Tests.swift` still has an empty `testInput`, and `Sources/Day06.swift` still returns `0`.
- Checks run: none.

## Next time

- Confirm the goal reading with the Race 2 trace before choosing an approach.
- Then add the example and its published answer to `Tests/Day06Tests.swift`, and list boundary cases such as the zero-hold and full-hold cases.

Links: [Puzzle](https://adventofcode.com/2023/day/6) · [Solver](../../Sources/Day06.swift) · [Tests](../../Tests/Day06Tests.swift) · [Learning log](README.md)

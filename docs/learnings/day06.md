# Day 6 · Wait For It

## The line to remember

> **Wait For It: a symmetric hill. Find where you first clear the record, mirror it, and count what's between.**

- "Hill" brings back the problem: hold the button longer and the boat goes faster, but has less time left to travel.
- "Clear, mirror, count" brings back the algorithm.
- The general name for the "first clear" step is binary search on a monotonic predicate.

The detailed version: holding the button longer trades travel time for speed, so distance is a symmetric hill, `hold × (time − hold)`. Binary-search the first hold that beats the record on the way up, mirror it to the way down, and count the holds in between. Part 2 is the same hill with one much bigger race.

## Context and status

- Day/part: Day 6, Parts 1 and 2.
- Status: implemented and verified against both public examples. Parts 1 and 2 are confirmed with personal input.
- Help used: mixed coaching and direct implementation. The later refactor was a direct implementation by the assistant, requested after both answers were confirmed.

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

The parsed input becomes a list of races, each with a time and a record. Part 1 multiplies each race's winning hold-time count.

For each race, the lower half of the hold-time range is monotonic: distances increase up to the midpoint and then decrease symmetrically. A binary search finds the first hold time in `0...time/2` whose distance beats the record. The symmetry of
`h * (T - h)` around `T / 2` gives the matching upper hold time as `T - lowerHoldTime`.

The count is therefore:

```text
T - (2 * lowerHoldTime) + 1
```

This is `O(log T)` per race and `O(R)` storage for parsed races, aside from the input lines.

Part 2 removes the spaces from the input before parsing, so each line reads as one number. It then uses the same binary-search count for the one combined race.

## A useful boundary check

An exact tie does not win. A five-millisecond race with a six-millimeter record has hold-time distances of `0, 4, 6, 6, 4, 0`, so none beat the record and the count is `0`.

## The first version and the refactor

The first version solved both parts, and both answers were confirmed before any cleanup. The refactor was a separate step afterwards, with the five passing tests as a safety net. The algorithm did not change: it is still a binary search plus symmetry. What changed is where each piece lives.

### The first version

Everything sat in the `Day06` class (commit `6febba1`):

- Two parallel arrays, `times` and `records`, kept the same length by a precondition.
- Part 1 zipped the arrays and multiplied the counts with `reduce`.
- Part 2 rebuilt each long number by turning the parsed integers back into strings, joining them, and force-unwrapping the result.
- A private `winningHoldTimes(time:record:)` method ran the binary search, then used a `guard` to return `0` when no hold time won.

```swift
func part1() async -> Int {
    zip(times, records).reduce(1) { product, race in
        product * winningHoldTimes(time: race.0, record: race.1)
    }
}

func part2() async -> Int {
    let time = combine(times)
    let record = combine(records)
    return winningHoldTimes(time: time, record: record)
}

private func combine(_ values: [Int]) -> Int {
    Int(values.map(String.init).joined())!
}
```

This was a reasonable place to stop while solving. It follows the order the idea developed in: parse the numbers, count one race, then adapt for Part 2.

### What the refactor changed

1. **A race became a type.** A private `Race` struct holds one `time` and one `record`, so the two values that belong together can no longer drift apart. The parsing moved into `Race.races(in:)` and the counting became a computed property, `waysToWin`. The tuple fields `race.0` and `race.1` are gone.
2. **AoCTools did the multiplying.** `productOf(_:)` takes a key path and multiplies that property across a sequence, so Part 1 is `races.productOf(\.waysToWin)`. No `zip`, no `reduce`, no closure.
3. **Part 2 moved into the parsing.** The puzzle says to ignore the spaces between the digits. The refactor does exactly that to the input text and parses it again, which gives one long race. That removed `combine`, its integer-to-string round trip, and its force unwrap.
4. **The search range absorbed the "no hold wins" case.** The first version searched `0...time / 2` and could end on a hold that did not win, so it needed a check after the loop. The refactor starts `high` at `time / 2 + 1`, a hold that is never tested. Ending there means no hold wins, and `max(0, time - 2 * low + 1)` turns that into `0`.

After the refactor, both parts are the same expression over differently parsed races:

```swift
init(input: String) {
    races = Race.races(in: input)
    racesIgnoringSpaces = Race.races(in: input.replacing(" ", with: ""))
}

func part1() async -> Int {
    races.productOf(\.waysToWin)
}

func part2() async -> Int {
    racesIgnoringSpaces.productOf(\.waysToWin)
}
```

### What it bought, and what it did not

- The file went from 60 lines to 56, so it is barely shorter. The gain is in structure: the `Day06` class went from 52 lines to 18, and the race logic can be read on its own.
- One behaviour changed. The parser now requires exactly two non-empty lines. The first version accepted two or more.
- AoCTools supplied `lines`, `integers()`, and `productOf(_:)`, but it has no binary-search helper, so the loop stays hand-written. swift-algorithms has `partitioningIndex(where:)`, but this target does not declare that package, and adding it would be a dependency change.

## Evidence

- `swift test --filter AoCTests.Day06Tests --skip '_solution'`
- Result: 3 sample tests passed. Part 1 produced `288`; Part 2 produced `71503`; the exact-record boundary produced `0`.
- `swift test --filter AoCTests.Day06Tests/testDay06_part1_solution`
- Result: the personal-input Part 1 test passed with the independently confirmed expected answer `140220`.
- `swift test --filter Day06Tests`: 5 tests passed, including the personal-input Part 1 and Part 2 solution tests. The Part 2 test uses the confirmed expected answer `39570185`.
- After the refactor, `./test 6` (release mode): the same 5 tests passed with no change to the tests or the expected answers.
- After the refactor, `./lint Sources/Day06.swift`: 0 violations.
- The new search was compared with a brute-force count for every race with a time from 0 to 120 and a record from 0 to just above the best possible distance. All 146,274 cases matched. This was a scratch script and is not in the repository.

## Next time

- Recognize a discrete quadratic predicate in a bounded integer range.
- Search for the first threshold instead of enumerating every hold time.
- Use symmetry only after confirming the expression is symmetric, and keep a strict comparison for the record.
- Add exact-tie and zero/full-duration boundary cases before relying on a formula.
- Before coding Part 2, confirm which part the page shows for the signed-in account. A signed-out view can hide it.
- Confirm the answers first, then refactor with the tests as a safety net.
- When two arrays must stay the same length, consider one array of a small type.
- When Part 2 changes how the input is read, try changing the parse before changing the solver.
- Check AoCTools' key-path helpers, `sumOf(_:)` and `productOf(_:)`, before writing a `reduce`.
- When a search needs a check after the loop, try extending the range by one sentinel value, and prove the change against brute force on small cases.

Links: [Puzzle](https://adventofcode.com/2023/day/6) · [Solver](../../Sources/Day06.swift) · [Tests](../../Tests/Day06Tests.swift) · [Learning log](README.md)

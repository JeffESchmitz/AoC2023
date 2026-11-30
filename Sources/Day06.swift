//
// Advent of Code 2023 Day 6
//
// https://adventofcode.com/2023/day/6
//

import AoCTools

private struct Race {
    let time: Int
    let record: Int

    /// Reads a line of race times above a line of record distances.
    static func races(in sheet: String) -> [Race] {
        let rows = sheet.lines.filter { !$0.isEmpty }.map { $0.integers() }
        precondition(rows.count == 2 && rows[0].count == rows[1].count, "Expected one distance per time.")
        return zip(rows[0], rows[1]).map(Race.init)
    }

    /// The number of whole-millisecond hold times that beat the record.
    var waysToWin: Int {
        // Distance rises with hold time up to the midpoint, so binary-search the
        // first winning hold there. Ending on `time / 2 + 1` means no hold wins.
        var low = 0
        var high = time / 2 + 1
        while low < high {
            let hold = (low + high) / 2
            if hold * (time - hold) > record {
                high = hold
            } else {
                low = hold + 1
            }
        }
        // Distance is symmetric around the midpoint: holds low...(time - low) win.
        return max(0, time - 2 * low + 1)
    }
}

final class Day06: AdventOfCodeDay {
    let title = "Wait For It"
    private let races: [Race]
    private let racesIgnoringSpaces: [Race]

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
}

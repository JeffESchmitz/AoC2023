//
// Advent of Code 2023 Day 6
//
// https://adventofcode.com/2023/day/6
//

import AoCTools

final class Day06: AdventOfCodeDay {
    let title = "Wait For It"
    private let times: [Int]
    private let records: [Int]

    init(input: String) {
        let lines = input.lines.filter { !$0.isEmpty }
        precondition(lines.count >= 2, "Expected time and distance lines.")

        times = lines[0].integers()
        records = lines[1].integers()
        precondition(times.count == records.count, "Expected one distance per time.")
    }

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

    private func winningHoldTimes(time: Int, record: Int) -> Int {
        var low = 0
        var high = time / 2

        while low < high {
            let middle = low + (high - low) / 2
            if middle * (time - middle) > record {
                high = middle
            } else {
                low = middle + 1
            }
        }

        guard low <= time / 2,
              low * (time - low) > record
        else {
            return 0
        }

        return time - 2 * low + 1
    }
}

//
// Advent of Code 2023 Day 6 Tests
//

import Testing
@testable import AdventOfCode

fileprivate let testInput = """
Time:      7  15   30
Distance:  9  40  200
"""

// The example tests are skipped until `testInput` is filled in, and the solution
// tests until `./input.sh 6` has downloaded the puzzle input.
// Replace each `nil` with the expected answer. Until then the test fails and
// reports the answer your code computed.
@Suite("Day 6 Tests")
struct Day06Tests {
    @Test("Day 6 Part 1", .tags(.testInput), .enabled(if: !testInput.isEmpty, "no example input yet"))
    func testDay06_part1() async {
        let day = Day06(input: testInput)
        await expectAnswer(day.part1(), 288)
    }

    @Test("Day 6 Strict Record Boundaries")
    func testDay06_strictRecordBoundaries() async {
        let exactRecord = Day06(input: """
        Time: 5
        Distance: 6
        """)
        #expect(await exactRecord.part1() == 0)

        let zeroHoldAndFullTime = Day06(input: """
        Time: 7
        Distance: 9
        """)
        #expect(await zeroHoldAndFullTime.part1() == 4)
    }

    @Test("Day 6 Part 1 Solution", .enabled(if: !Day06.input.isEmpty, "no puzzle input yet"))
    func testDay06_part1_solution() async {
        let day = Day06(input: Day06.input)
        await expectAnswer(day.part1(), 140_220)
    }

    @Test("Day 6 Part 2", .tags(.testInput), .enabled(if: !testInput.isEmpty, "no example input yet"))
    func testDay06_part2() async {
        let day = Day06(input: testInput)
        await expectAnswer(day.part2(), 71_503)
    }

    @Test("Day 6 Part 2 Solution", .enabled(if: !Day06.input.isEmpty, "no puzzle input yet"))
    func testDay06_part2_solution() async {
        let day = Day06(input: Day06.input)
        await expectAnswer(day.part2(), 39_570_185)
    }
}

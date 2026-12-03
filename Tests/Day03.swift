import XCTest
@testable import AdventOfCode

final class Day03Tests: XCTestCase {

    func testPart1() throws {
        XCTAssertEqual(String(describing: Day03(data: """
        #...#
        .....
        .....
        .....
        #...#
        """).part1()), "1")
        XCTAssertEqual(String(describing: Day03(data: """
        .#..#
        .....
        .....
        .#..#
        .....
        """).part1()), "1")
        XCTAssertEqual(String(describing: Day03(data: """
        #...#
        .....
        ..#.#
        .....
        #.#.#
        """).part1()), "2")
        XCTAssertEqual(String(describing: Day03(data: """
        #.#.#
        .....
        #.#.#
        .....
        #.#.#
        """).part1()), "5")
        XCTAssertEqual(String(describing: Day03(data: """
        #####
        #####
        #####
        #####
        #####
        """).part1()), "30")
    }

    func testPart2() throws {
        XCTAssertEqual(String(describing: Day03(data: """
        #...#
        .....
        .....
        .....
        #...#
        """).part2()), "1")
        XCTAssertEqual(String(describing: Day03(data: """
        .#...
        ....#
        .....
        #....
        ...#.
        """).part2()), "1")
        XCTAssertEqual(String(describing: Day03(data: """
        ..#....
        ....#..
        .#....#
        ...#...
        #....#.
        ..#....
        ....#..
        """).part2()), "6")
        XCTAssertEqual(String(describing: Day03(data: """
        #.###
        .##.#
        ##.##
        .#.#.
        .##.#
        """).part2()), "5")
        XCTAssertEqual(String(describing: Day03(data: """
        #######
        #######
        #######
        #######
        #######
        #######
        #######
        """).part2()), "196")
    }
}

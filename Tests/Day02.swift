import XCTest
@testable import AdventOfCode

final class Day02Tests: XCTestCase {

    func testPart1() throws {
        XCTAssertEqual(String(describing: Day02(data: "obbvb").part1()), "16")
        XCTAssertEqual(String(describing: Day02(data: "roygbv").part1()), "11")
        XCTAssertEqual(String(describing: Day02(data: "vbgyor").part1()), "30")
        XCTAssertEqual(String(describing: Day02(data: "vvvvvv").part1()), "35")
    }

    func testPart2() throws {
        XCTAssertEqual(String(describing: Day02(data: "rybryb").part2()), "32")
        XCTAssertEqual(String(describing: Day02(data: "rvvvbg").part2()), "33")
        XCTAssertEqual(String(describing: Day02(data: "groovyyoyo").part2()), "55")
        XCTAssertEqual(String(describing: Day02(data: "roygbvroygbvroygbv").part2()), "103")
    }
}

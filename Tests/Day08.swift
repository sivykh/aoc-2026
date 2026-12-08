import XCTest
@testable import AdventOfCode

final class Day08Tests: XCTestCase {
    let testData = """
    Seed: abcde
    Password start: 60
    Password length: 8
    """

    func testPart1() throws {
        let challenge = Day08(data: testData)
        XCTAssertEqual(String(describing: challenge.part1()), "dceacbed")
    }

    func testPart2() throws {
        let challenge = Day08(data: testData)
        XCTAssertEqual(String(describing: challenge.part2()), "edebcaac")
    }
}

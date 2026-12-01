import XCTest
@testable import AdventOfCode

final class Day01Tests: XCTestCase {
    let testData = """
    57
    57
    55
    57
    76
    78
    57
    45
    43
    78
    43
    76
    43
    78
    57
    45
    57
    76
    43
    43
    76
    """

    func testPart1() throws {
        let challenge = Day01(data: testData)
        XCTAssertEqual(String(describing: challenge.part1()), "186276")
    }

    func testPart2() throws {
        let challenge = Day01(data: testData)
        XCTAssertEqual(String(describing: challenge.part2()), "193050")
    }
}

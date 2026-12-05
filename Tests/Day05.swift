import XCTest
@testable import AdventOfCode

final class Day05Tests: XCTestCase {
    let testData = """
    [9] [*9] [/2] [1->9] [oct] [bksp]
    """

    func testPart1() throws {
        let challenge = Day05(data: testData)
        XCTAssertEqual(String(describing: challenge.part1()), "4268")
    }

    func testPart2() throws {
        let challenge = Day05(data: testData)
        XCTAssertEqual(String(describing: challenge.part2()), "35332647")
    }
}

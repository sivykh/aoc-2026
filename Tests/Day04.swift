import XCTest
@testable import AdventOfCode

final class Day04Tests: XCTestCase {
    let testData = """
    rgbrgbrgbr
    ?rv
    o??v???y
    ??bg?v??
    ??b?????
    ???
    """

    let testData2 = """
    rro??
    ?g
    ?g???
    ??r?????
    ??g?
    ??
    yy?v?o
    ???v
    b?g??
    ?y??v?or
    ????r?o
    ??
    ?????
    ?r??v?r
    """

    func testPart1() throws {
        XCTAssertEqual(String(describing: Day04(data: "rrg").part1()), "3")
        XCTAssertEqual(String(describing: Day04(data: "rgbrgbrgbr").part1()), "3")
        XCTAssertEqual(String(describing: Day04(data: "?rv").part1()), "2")
        XCTAssertEqual(String(describing: Day04(data: "o??v???y").part1()), "5")
        XCTAssertEqual(String(describing: Day04(data: "??bg?v??").part1()), "4")
        XCTAssertEqual(String(describing: Day04(data: "??b?????").part1()), "1")
        XCTAssertEqual(String(describing: Day04(data: "???").part1()), "1")
        XCTAssertEqual(String(describing: Day04(data: "r").part1()), "1")
        XCTAssertEqual(String(describing: Day04(data: "ro").part1()), "2")
        XCTAssertEqual(String(describing: Day04(data: "roygbv").part1()), "6")
        XCTAssertEqual(String(describing: Day04(data: "?r?r").part1()), "1")
        XCTAssertEqual(String(describing: Day04(data: "?o?r").part1()), "3")

        XCTAssertEqual(String(describing: Day04(data: testData).part1()), "16")
    }

    func testPart2() throws {
        let challenge = Day04(data: testData2)
        XCTAssertEqual(String(describing: challenge.part2()), "16")
    }
}

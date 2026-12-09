import Algorithms
import Collections

struct Day09: AdventDay {
    enum Connection {
        case yes, no, unknown
    }

    struct Cell {
        let coordinates: (x: Int, y: Int)
        var pos: Position

        var isComplete: Bool { pos != .damaged }
        /// top right down left
        var connections: [Connection] = [.unknown, .unknown, .unknown, .unknown]
        mutating func complete() -> Bool {
            guard !isComplete else {
                return false
            }
            if (connections[0] == .yes && connections[2] == .yes) || (connections[1] == .no && connections[3] == .no) {
                pos = .vertical
                connections = [.yes, .no, .yes, .no]
            } else if (connections[1] == .yes && connections[3] == .yes) || (connections[0] == .no && connections[2] == .no) {
                pos = .horizontal
                connections = [.no, .yes, .no, .yes]
            } else if (connections[1] == .yes && connections[2] == .yes) || (connections[0] == .no && connections[3] == .no) {
                pos = .belowRight
                connections = [.no, .yes, .yes, .no]
            } else if (connections[2] == .yes && connections[3] == .yes) || (connections[0] == .no && connections[1] == .no) {
                pos = .belowLeft
                connections = [.no, .no, .yes, .yes]
            } else if (connections[0] == .yes && connections[1] == .yes) || (connections[2] == .no && connections[3] == .no) {
                pos = .aboveRight
                connections = [.yes, .yes, .no, .no]
            } else if (connections[0] == .yes && connections[3] == .yes) || (connections[1] == .no && connections[2] == .no) {
                pos = .aboveLeft
                connections = [.yes, .no, .no, .yes]
            } else {
                return false
            }
            return true
        }

        init(coordinates: (x: Int, y: Int), pos: Position) {
            self.coordinates = coordinates
            self.pos = pos
            switch pos {
            case .obstruction: connections  = [.no, .no, .no, .no]
            case .damaged: connections      = [.unknown, .unknown, .unknown, .unknown]
            case .vertical: connections     = [.yes, .no, .yes, .no]
            case .horizontal: connections   = [.no, .yes, .no, .yes]
            case .belowRight: connections   = [.no, .yes, .yes, .no]
            case .belowLeft: connections    = [.no, .no, .yes, .yes]
            case .aboveRight: connections   = [.yes, .yes, .no, .no]
            case .aboveLeft: connections    = [.yes, .no, .no, .yes]
            }
        }
    }

    enum Position: Character {
        case obstruction = "#"
        case damaged = "."
        case vertical = "|"
        case horizontal = "-"
        case belowRight = "F"
        case belowLeft = "7"
        case aboveRight = "L"
        case aboveLeft = "J"

        var printTime: Int {
            switch self {
            case .obstruction, .damaged: 0
            case .vertical: 2
            case .horizontal: 3
            case .belowRight: 5
            case .belowLeft: 7
            case .aboveRight: 11
            case .aboveLeft: 13
            }
        }
    }

    var data: String

    var entities: [[Position]] {
        data.split(separator: "\n").map {
            $0.compactMap { Position(rawValue: $0) }
        }
    }

    func part1() -> Any {
        var grid = makeGrid()
        repeat {
            propagate(&grid)
        } while false
        return printTime(of: grid)
    }

    func part2() -> Any {
        var grid = makeGrid()
        repeat {
            propagate(&grid)
        } while forbidEarlyLoops(&grid)
        return printTime(of: grid)
    }
}

// MARK: - Private func

private extension Day09 {

    func makeGrid() -> [[Cell]] {
        let input = entities
        let m = input.count, n = input[0].count
        var grid = input.enumerated().map { row in
            row.element.enumerated().map { col in
                Cell(coordinates: (x: col.offset, y: row.offset), pos: col.element)
            }
        }

        for i in 0..<m {
            grid[i][0].connections[3] = .no
            grid[i][n - 1].connections[1] = .no
            for j in 0..<n {
                grid[0][j].connections[0] = .no
                grid[m - 1][j].connections[2] = .no

                if i > 0 && grid[i-1][j].connections[2] != .unknown {
                    grid[i][j].connections[0] = grid[i-1][j].connections[2]
                }
                if i < m - 1 && grid[i+1][j].connections[0] != .unknown {
                    grid[i][j].connections[2] = grid[i+1][j].connections[0]
                }
                if j > 0 && grid[i][j-1].connections[1] != .unknown {
                    grid[i][j].connections[3] = grid[i][j-1].connections[1]
                }
                if j < n - 1 && grid[i][j+1].connections[3] != .unknown {
                    grid[i][j].connections[1] = grid[i][j+1].connections[3]
                }
            }
        }

        return grid
    }

    func propagate(_ grid: inout [[Cell]]) {
        let m = grid.count, n = grid[0].count

        var changed = true
        while changed {
            changed = false

            for i in 0..<m {
                for j in 0..<n where grid[i][j].complete() {
                    changed = true

                    if i > 0     { grid[i-1][j].connections[2] = grid[i][j].connections[0] }
                    if i < m - 1 { grid[i+1][j].connections[0] = grid[i][j].connections[2] }
                    if j > 0     { grid[i][j-1].connections[1] = grid[i][j].connections[3] }
                    if j < n - 1 { grid[i][j+1].connections[3] = grid[i][j].connections[1] }
                }
            }
        }
    }

    func forbidEarlyLoops(_ grid: inout [[Cell]]) -> Bool {
        let m = grid.count, n = grid[0].count

        func ufi(_ i: Int, _ j: Int) -> Int {
            i * n + j
        }

        var paths = UnionFind(size: m * n)
        for i in 0..<m {
            for j in 0..<n {
                if j < n - 1, grid[i][j].connections[1] == .yes {
                    paths.join(ufi(i, j), and: ufi(i, j + 1))
                }
                if i < m - 1, grid[i][j].connections[2] == .yes {
                    paths.join(ufi(i, j), and: ufi(i + 1, j))
                }
            }
        }

        var changed = false
        for i in 0..<m {
            for j in 0..<n {
                if j < n - 1, grid[i][j].connections[1] == .unknown, paths.areConnected(ufi(i, j), ufi(i, j + 1)) {
                    grid[i][j].connections[1] = .no
                    grid[i][j + 1].connections[3] = .no
                    changed = true
                }
                if i < m - 1, grid[i][j].connections[2] == .unknown, paths.areConnected(ufi(i, j), ufi(i + 1, j)) {
                    grid[i][j].connections[2] = .no
                    grid[i + 1][j].connections[0] = .no
                    changed = true
                }
            }
        }
        return changed
    }

    func printTime(of grid: [[Cell]]) -> Int {
        grid.joined().reduce(0) { total, cell in
            total + cell.pos.printTime * (1 + cell.coordinates.y + 1000 * cell.coordinates.x)
        }
    }
}

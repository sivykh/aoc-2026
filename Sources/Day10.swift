import Algorithms
import Collections

private let moves = [[1, 0], [-1, 0], [0, 1], [0, -1]]

struct Day10: AdventDay {
    enum Cell: Character {
        case path = "."
        case crystal = "#"
        case robot = "@"
        case shelter = "S"
    }
    struct Map {
        let grid: [[Cell]]
        let robots: [[Int]]
        let shelters: [[Int]]

        func isAvailable(_ i: Int, _ j: Int) -> Bool {
            0..<grid.count ~= i && 0..<grid[0].count ~= j && grid[i][j] != .crystal
        }
    }
    struct Node: Comparable {
        /// positions of all robots
        let state: [Int]

        /// distance from the start
        let g: Int
        /// estimated distance left
        let h: Int
        /// Sum of `g` and `h`
        var f: Int { g + h }

        static func < (lhs: Node, rhs: Node) -> Bool {
            lhs.f < rhs.f
        }

        static func == (lhs: Node, rhs: Node) -> Bool {
            lhs.f == rhs.f
        }
    }

    var data: String
    
    var entities: [Map] {
        var res = [Map]()
        let rawMaps = data.split(separator: "\n\n")
        for rawMap in rawMaps {
            let grid = rawMap.split(separator: "\n").map({ $0.compactMap { Cell(rawValue: $0) } })
            let m = grid.count, n = grid[0].count
            var r = [[Int]](), s = [[Int]]()
            for i in 0..<m {
                for j in 0..<n {
                    if grid[i][j] == .robot {
                        r.append([i, j])
                    } else if grid[i][j] == .shelter {
                        s.append([i, j])
                    }
                }
            }
            res.append(Map(grid: grid, robots: r, shelters: s))
        }
        return res
    }

    func part1() -> Any {
        entities.reduce(1) {
            let (dist, n) = calcDistances($1)
            return $0 * $1.robots.reduce(0) { $0 + dist[$1[0] * n + $1[1]] }
        }
    }

    func part2() -> Any {
        entities.map(astar).reduce(1, *)
    }
}

// MARK: - private

private extension Day10 {
    func calcDistances(_ map: Map) -> (dist: [Int], n: Int) {
        let m = map.grid.count, n = map.grid[0].count
        var dist = [Int](repeating: .max, count: m * n)
        var queue = Deque(map.shelters.map { $0[0] * n + $0[1] })
        for shelter in queue {
            dist[shelter] = 0
        }
        while let cell = queue.popFirst() {
            for move in moves {
                let i = cell / n + move[0], j = cell % n + move[1]
                guard map.isAvailable(i, j), dist[i * n + j] == .max else {
                    continue
                }
                dist[i * n + j] = dist[cell] + 1
                queue.append(i * n + j)
            }
        }
        return (dist, n)
    }

    func astar(_ map: Map) -> Int {
        let (dist, n) = calcDistances(map)

        func heuristic(_ state: [Int]) -> Int {
            state.reduce(0) { max($0, dist[$1]) }
        }

        let start = map.robots.map { $0[0] * n + $0[1] }

        var best = [start: 0]
        var heap: Heap<Node> = [Node(state: start, g: 0, h: heuristic(start))]
        while let node = heap.popMin() {
            guard node.h > 0 else {
                return node.g
            }
            for move in moves {
                let state = node.state.map { cell in
                    let i = cell / n + move[0], j = cell % n + move[1]
                    return map.isAvailable(i, j) ? i * n + j : cell
                }
                let g = node.g + 1
                guard best[state, default: .max] > g else {
                    continue
                }
                best[state] = g
                heap.insert(Node(state: state, g: g, h: heuristic(state)))
            }
        }
        return 0
    }
}

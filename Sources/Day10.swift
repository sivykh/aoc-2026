import Algorithms
import Collections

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
        let moves = [[1, 0], [-1, 0], [0, 1], [0, -1]]
        let input = entities
        var res = [Int]()
        for _map in input {
            var totalSteps = 0
            for robot in _map.robots {
                let shelters = Set(_map.shelters)
                var queue = [(robot, 0)]
                var vis: Set<[Int]> = [robot]

                while let (popped, step) = queue.popLast() {
                    guard shelters.contains(popped) == false else {
                        totalSteps += step
                        break
                    }
                    for move in moves {
                        let next = [popped[0] + move[0], popped[1] + move[1]]
                        guard 0..<_map.grid.count ~= next[0], 0..<_map.grid[0].count ~= next[1], !vis.contains(next) else {
                            continue
                        }
                        guard _map.grid[next[0]][next[1]] != .crystal else {
                            continue
                        }
                        queue.append((next, step + 1))
                        vis.insert(next)
                    }
                }
            }
            res.append(totalSteps)
        }
        return res.reduce(1, *)
    }
    
    func part2() -> Any {
        0
    }
}

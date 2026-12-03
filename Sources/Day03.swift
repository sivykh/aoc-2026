import Algorithms
import Collections

struct Day03: AdventDay {

    var data: String
    
    var entities: ([(Int, Int)], [Bool], Int, Int) {
        let grid = data.split(separator: "\n").map {
            Array($0).map { $0 == "#" }
        }

        let trees = product(grid.indices, grid[0].indices)
            .filter({ grid[$0.0][$0.1] })
            .reduce(into: [(Int, Int)]()) { $0.append($1) }
        let check = product(grid.indices, grid[0].indices)
            .reduce(into: [Bool](repeating: false, count: grid.count * grid[0].count)) {
            $0[$1.0 * grid[$1.0].count + $1.1] = grid[$1.0][$1.1]
        }
        return (trees, check, grid.count, grid[0].count)
    }

    func part1() -> Any {
        let (trees, isTree, m, n) = entities

        var res = 0
        for (r, c) in trees {
            for j in 1..<min(m - r, n - c) {
                if isTree[r * n + c + j] && isTree[(r + j) * n + c] && isTree[(r + j) * n + c + j] {
                    res += 1
                }
            }
        }
        return res
    }

    func part2() -> Any {
        let (trees, isTree, m, n) = entities

        func isGood(position: (Int, Int)) -> Bool {
            let (r, c) = position
            let index = r * n + c
            return 0..<m ~= r && 0..<n ~= c && isTree[index]
        }

        var res = 0
        for i in 0..<trees.count {
            let (r1, c1) = trees[i]

            for j in (i + 1)..<trees.count {
                let (r2, c2) = trees[j]

                let dr = r2 - r1
                let dc = c2 - c1

                guard (dr + dc) % 2 == 0 else {
                    continue
                }

                let a = (r1 + (dr - dc) / 2, c1 + (dc + dr) / 2)
                let b = (r1 + (dr + dc) / 2, c1 + (dc - dr) / 2)

                if isGood(position: a) && isGood(position: b) {
                    res += 1
                }
            }
        }
        return res / 2
    }
}

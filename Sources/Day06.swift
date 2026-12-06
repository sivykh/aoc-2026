import Algorithms
import Collections

struct Day06: AdventDay {
    var data: String
    
    var entities: [Int: [Int]] {
        let rows = data.split(separator: "\n")
        var res = [Int: Set<Int>]()
        for row in rows {
            let comp = row.split(separator: "-")
            guard let n = Int(comp[0]) else {
                continue
            }
            for neighbour in comp[1].split(separator: ",").compactMap({ Int(String($0)) }) {
                res[n, default: []].insert(neighbour)
                res[neighbour, default: []].insert(n)
            }
        }
        return res.mapValues({ $0.map { $0 } })
    }
    
    func part1() -> Any {
        let input = entities
        var queue = Set(input.filter({ $0.value.count < 4 }).map({ $0.key }))
        var visited = queue
        while queue.count > 1 {
            var next: Set<Int> = []
            for node in queue {
                for n in input[node, default: []] where !visited.contains(n) {
                    next.insert(n)
                }
            }
            queue = next
            visited.formUnion(next)
        }
        return queue.randomElement() ?? -1
    }
    
    func part2() -> Any {
        let input = entities

        let corners = Set(input.filter({ $0.value.count == 2 }).map({ $0.key }))
        let sides = Set(input.filter({ $0.value.count == 3 }).map({ $0.key }))
        let border = corners.union(sides)
        let side = (corners.count + sides.count) / 4 + 1
        var grid = [[Int]](repeating: [Int](repeating: -1, count: side), count: side)

        var current = corners.randomElement()!
        grid[0][0] = current
        var visited: Set<Int> = [current]
        var next = (1, 0), steps = [(1, 0), (0, 1), (-1, 0), (0, -1)], si = 0
        while next != (0, 0) {
            let node = Set(input[current]!).intersection(border).subtracting(visited).first!
            visited.insert(node)
            grid[next.0][next.1] = node
            current = node
            if !(0..<side ~= next.0 + steps[si].0) || !(0..<side ~= next.1 + steps[si].1) {
                si += 1
            }
            next = (next.0 + steps[si].0, next.1 + steps[si].1)
        }

        let bsteps = [(0, -1), (1, 0), (0, 1), (-1, 0)]

        let interested = [1, 2, 3, 2026]
        var coordinates = [Int: (Int, Int)]()

        forloop: for j in 1..<side/2 {
            current = Set(input[grid[j - 1][j]]!).intersection(Set(input[grid[j][j - 1]]!)).subtracting(visited).first!
            visited.insert(current)
            grid[j][j] = current
            next = (j + 1, j)
            var bnext = (j + 1, j - 1)
            si = 0

            while next != (j, j) {
                let neighbour = Set(input[grid[bnext.0][bnext.1]]!)
                let node = Set(input[current]!).intersection(neighbour).subtracting(visited).first!
                if interested.contains(node) {
                    coordinates[node] = next
                    if coordinates.count == interested.count {
                        break forloop
                    }
                }
                visited.insert(node)
                grid[next.0][next.1] = node
                current = node

                if !(j..<(side - j) ~= next.0 + steps[si].0) || !(j..<(side - j) ~= next.1 + steps[si].1) {
                    si += 1
                }
                next = (next.0 + steps[si].0, next.1 + steps[si].1)
                bnext = (next.0 + bsteps[si].0, next.1 + bsteps[si].1)
            }
        }

        let known: [Int: (Int, Int)] = [1: (47, 30), 2: (29, 59), 3: (56, 35)]
        let symmetries: [((Int, Int)) -> (Int, Int)] = [
            { ($0.0, $0.1) }, { (-$0.0, $0.1) }, { ($0.0, -$0.1) }, { (-$0.0, -$0.1) },
            { ($0.1, $0.0) }, { (-$0.1, $0.0) }, { ($0.1, -$0.0) }, { (-$0.1, -$0.0) },
        ]
        for symmetry in symmetries {
            let shifts = Set(known.map { id, target in
                let p = symmetry(coordinates[id]!)
                return [target.0 - p.0, target.1 - p.1]
            })
            guard shifts.count == 1, let shift = shifts.first else { continue }
            let p = symmetry(coordinates[2026]!)
            return "\(p.0 + shift[0]),\(p.1 + shift[1])"
        }
        return -1
    }
}

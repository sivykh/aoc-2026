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
        var side = (corners.count + sides.count) / 4 + 1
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

        current = Set(input[grid[0][1]]!).intersection(Set(input[grid[1][0]]!)).first!
        grid[1][1] = current
        next = (2, 1)
        si = 0
        while next != (1, 1) {
            let node = Set(input[current]!).intersection(border).subtracting(visited).first!
            visited.insert(node)
            grid[next.0][next.1] = node
            current = node
            if !(0..<side ~= next.0 + steps[si].0) || !(0..<side ~= next.1 + steps[si].1) {
                si += 1
            }
            next = (next.0 + steps[si].0, next.1 + steps[si].1)
        }


        for i in 0..<side {
            print(grid[i])
        }

        return 0
    }
}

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
        let side = (corners.count + sides.count) / 4
        var grid = [[Int]](repeating: [Int](repeating: -1, count: side), count: side)

        grid[0][0] = corners.randomElement()!
//        var queue



        return 0
    }
}

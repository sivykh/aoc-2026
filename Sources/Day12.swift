import Algorithms
import Collections

struct Day12: AdventDay {
    struct Room {
        var name: Character
        var recursive: [[Character]]
        var mundane: [[Bool]]
    }

    var data: String

    var entities: [Character: Room] {
        var rooms = [Character: Room]()

        for subdata in data.split(separator: "Room \"") {
            let name = subdata.first!
            let lines = Array(subdata.split(separator: "\n").dropFirst())
            let size = lines.count / 2
            rooms[name] = Room(
                name: name,
                recursive: lines[..<size].map { Array($0) },
                mundane: lines[size...].map { $0.map { $0 == "#" } }
            )
        }
        return rooms
    }
    
    /// top right down left
    typealias Distances = [[Int?]]
    typealias Graph = [[(to: Int, weight: Int)]]

    func part1() -> Any {
        let rooms = entities
        var tables = rooms.mapValues(mundaneDistances)

        for _ in 0...8 {
            let previous = tables
            tables = rooms.mapValues { expand($0, tables: previous) }
        }
        return tables["T"]![3][1] ?? -1
    }

    private func mundaneDistances(_ room: Room) -> Distances {
        let step = [(-1, 0), (0, 1), (1, 0), (0, -1)]
        let walls = room.mundane
        let n = walls.count, mid = n / 2
        var graph = Graph(repeating: [], count: n * n)

        for r in 0..<n {
            for c in 0..<n where !walls[r][c] {
                for (dr, dc) in step {
                    let (nr, nc) = (r + dr, c + dc)
                    if 0..<n ~= nr, 0..<n ~= nc, !walls[nr][nc] {
                        graph[r * n + c].append((to: nr * n + nc, weight: 1))
                    }
                }
            }
        }

        let doors = [
            mid,
            mid * n + n - 1,
            (n - 1) * n + mid,
            mid * n
        ]
        return distances(in: graph, between: doors)
    }

    private func expand(_ room: Room, tables: [Character: Distances]) -> Distances {
        let step = [(-1, 0), (0, 1), (1, 0), (0, -1)]
        let names = room.recursive
        let n = names.count, mid = n / 2
        var graph = Graph(repeating: [], count: n * n * 4)

        for r in 0..<n {
            for c in 0..<n {
                let cell = (r * n + c) * 4
                let table = tables[names[r][c]]!
                for side in 0..<4 {
                    for other in 0..<4 where table[side][other] != nil {
                        graph[cell + side].append((to: cell + other, weight: table[side][other]!))
                    }
                    let (nr, nc) = (r + step[side].0, c + step[side].1)
                    if 0..<n ~= nr, 0..<n ~= nc {
                        graph[cell + side].append((to: (nr * n + nc) * 4 + (side + 2) % 4, weight: 1))
                    }
                }
            }
        }

        let doors = [
            mid * 4,
            (mid * n + n - 1) * 4 + 1,
            ((n - 1) * n + mid) * 4 + 2,
            mid * n * 4 + 3,
        ]
        return distances(in: graph, between: doors)
    }

    struct QueueItem: Comparable {
        var dist: Int
        var node: Int
        static func < (a: Self, b: Self) -> Bool { a.dist < b.dist }
    }

    private func distances(in graph: Graph, between doors: [Int]) -> Distances {
        doors.map { door in
            var dist = Array(repeating: Int.max, count: graph.count)
            dist[door] = 0
            var heap: Heap<QueueItem> = [QueueItem(dist: 0, node: door)]

            while let item = heap.popMin() {
                guard item.dist == dist[item.node] else { continue }
                for edge in graph[item.node] {
                    let d = item.dist + edge.weight
                    if d < dist[edge.to] {
                        dist[edge.to] = d
                        heap.insert(QueueItem(dist: d, node: edge.to))
                    }
                }
            }
            return doors.map { dist[$0] == .max ? nil : dist[$0] }
        }
    }

    func part2() -> Any {
        0
    }
}

import Algorithms
import Collections

struct Day01: AdventDay {
    var data: String
    
    var entities: [Int: Int] {
        data.split(separator: "\n").compactMap { Int($0) }.reduce(into: [Int: Int](), { $0[$1, default: 0] += 1 })
    }
    
    func part1() -> Any {
        let sorted = entities.sorted(by: { $0.value > $1.value })
        return sorted[0].key * sorted[1].key * sorted[2].key
    }
    
    func part2() -> Any {
        let sorted = entities.sorted(by: { $0.value < $1.value })
        return sorted[0].key * sorted[1].key * sorted[2].key
    }
}

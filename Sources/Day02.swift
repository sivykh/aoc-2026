import Algorithms
import Collections

struct Day02: AdventDay {
    enum Code: Int, CaseIterable {
        case r, o, y, g, b, v

        init?(char: Character) {
            switch char {
            case "r": self = .r
            case "o": self = .o
            case "y": self = .y
            case "g": self = .g
            case "b": self = .b
            case "v": self = .v
            default: return nil
            }
        }

        func dist(to ch: Code) -> Int {
            if rawValue < ch.rawValue {
                ch.rawValue - rawValue
            } else {
                6 + ch.rawValue - rawValue
            }
        }
    }
    var data: String
    
    var entities: [Code] {
        data.compactMap { Code(char: $0) }
    }
    
    func part1() -> Any {
        let input = entities
        var len = 0, cur = Code.r
        for ch in input {
            len += cur.dist(to: ch)
            cur = ch
        }
        return len
    }
    
    func part2() -> Any {
        var total = 0
        var counter = entities.reduce(into: [Code: Int]()) { $0[$1, default: 0] += 1; total += 1 }
        var len = 0, cur = Code.r
        var all = Code.allCases.filter({ counter[$0, default: 0] > 0 })

        for _ in 0..<total {
            all.sort { cur.dist(to: $0) > cur.dist(to: $1) }
            counter[all[0], default: 0] -= 1
            len += cur.dist(to: all[0])
            cur = all[0]
            if counter[all[0], default: 0] == 0 {
                all.removeFirst()
            }
        }
        return len
    }
}

import Algorithms
import Collections

struct Day04: AdventDay {
    enum Color: Character {
        case r = "r", o = "o", y = "y", g = "g", b = "b", v = "v", any = "?"
    }

    var data: String
    
    var entities: [(colors: [Color], count: Int)] {
        data.split(separator: "\n").map { ($0.compactMap { Color(rawValue: $0) }, Set($0).subtracting("?").count) }
    }

    var entities2: (colors: [Color], count: Int) {
        (data.compactMap { Color(rawValue: $0) }, Set(data).subtracting("?").count)
    }

    func part1() -> Any {
        part(input: entities)
    }
    
    func part2() -> Any {
        part(input: [entities2])
    }

    private func part(input: [(colors: [Color], count: Int)]) -> Any {
        var res = 0

        for (colors, count) in input {
            guard count > 0 else {
                res += 1
                continue
            }
            var pattern = [Color]()
            for len in count...colors.count {
                pattern = Array(colors[0..<len])
                var good = true
                for j in len..<colors.count where colors[j] != .any && colors[j] != pattern[j % len] {
                    if pattern[j % len] == .any {
                        pattern[j % len] = colors[j]
                    } else {
                        good = false
                        break
                    }
                }
                if good {
                    break
                }
            }
            res += max(count, pattern.count)
        }

        return res
    }
}

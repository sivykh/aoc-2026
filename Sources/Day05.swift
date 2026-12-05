import Algorithms
import Collections

struct Day05: AdventDay {
    enum Command: Hashable {
        case add(Int)
        case mul(Int)
        case div(Int)
        case replace(Int, Int)
        case oct
        case bksp

        init?(str: Substring) {
            let str = str.dropLast().dropFirst()
            switch str {
            case "bksp": self = .bksp
            case "oct": self = .oct
            case let x where x.contains("->"):
                let comp = x.components(separatedBy: "->")
                self = .replace(Int(comp[0])!, Int(comp[1])!)
            case let x where x.first == "/": self = .div(Int(x.dropFirst())!)
            case let x where x.first == "*": self = .mul(Int(x.dropFirst())!)
            default:
                guard let n = Int(str) else { return nil }
                self = .add(n)
            }
        }
    }

    var data: String
    
    var entities: [Command] {
        data.split(separator: " ").compactMap(Command.init(str:))
    }
    
    func part1() -> Any {
        let input = entities
        var level: Set<Int> = [0]
        for _ in 0..<3 {
            level = Set(level.flatMap { cur in input.map { perform(cur: cur, command: $0) } })
        }
        return level.reduce(0, +)
    }
    
    func part2() -> Any {
        let input = entities
        let limit = 10_000
        var seen = [Bool](repeating: false, count: limit)
        seen[0] = true
        var stack = [0]
        var res = 0

        while let cur = stack.popLast() {
            for command in input {
                let next = perform(cur: cur, command: command)
                guard next < limit, !seen[next] else {
                    continue
                }
                res += next
                seen[next] = true
                stack.append(next)
            }
        }

        return res
    }

    private func perform(cur: Int, command: Command) -> Int {
        switch command {
        case let .add(x):
            return 10 * cur + x
        case let .mul(x):
            return cur * x
        case let .div(x):
            return cur / x
        case let .replace(x, y):
            guard cur > 0 else { return cur == x ? y : cur }
            var n = cur, result = 0, place = 1
            while n > 0 {
                let d = n % 10
                result += (d == x ? y : d) * place
                n /= 10
                place *= 10
            }
            return result
        case .oct:
            var n = cur, result = 0, place = 1
            while n > 0 {
                result += (n % 8) * place
                n /= 8
                place *= 10
            }
            return result
        case .bksp:
            return cur / 10
        }
    }
}

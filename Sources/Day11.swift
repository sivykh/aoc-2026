import Algorithms
import Collections

struct Day11: AdventDay {
    enum Condition {
        case greater(Int)
        case smaller(Int)
    }
    enum Operation {
        case add(Int, Condition?)
        case sub(Int, Condition?)
    }

    var data: String
    
    var entities: [Operation] {
        data.split(separator: "\n").map { line in
            let side = line.split(separator: " = ").map { String($0) }
            let right = side[1]
            if right.contains(" - acc") {
                let parts = right.split(separator: " - acc")
                guard parts.count > 1 else {
                    return .sub(Int(parts[0])!, nil)
                }
                if parts[1].contains(" > ") {
                    return .sub(Int(parts[0])!, .greater(Int(parts[1].split(separator: " > ")[1])!))
                } else {
                    return .sub(Int(parts[0])!, .smaller(Int(parts[1].split(separator: " < ")[1])!))
                }
            } else {
                let parts = right.split(separator: "acc + ")
                if parts[0].contains(" > ") {
                    return .add(Int(parts[0].split(separator: " if")[0])!, .greater(Int(parts[0].split(separator: " if acc > ")[1])!))
                } else if parts[0].contains(" < ") {
                    return .add(Int(parts[0].split(separator: " if")[0])!, .smaller(Int(parts[0].split(separator: " if acc < ")[1])!))
                } else {
                    return .add(Int(parts[0])!, nil)
                }
            }
        }
    }
    
    func part1() -> Any {
        let input = entities
        var acc = 2026
        for op in input {
            switch op {
            case let .add(x, c):
                switch c {
                case .greater(let y) where acc > y: fallthrough
                case .smaller(let y) where acc < y: fallthrough
                case .none:
                    acc += x
                default:
                    break
                }
            case let .sub(x, c):
                switch c {
                case .greater(let y) where acc > y: fallthrough
                case .smaller(let y) where acc < y: fallthrough
                case .none:
                    acc = x - acc
                default:
                    break
                }
            }
        }
        return acc
    }
    
    func part2() -> Any {
        let input = entities.reversed()
        var ranges = [2026...2026]

        for op in input {
            var next = [ClosedRange<Int>]()
            for range in ranges {
                switch op {
                case let .add(x, c):
                    let shifted = (range.lowerBound - x)...(range.upperBound - x)
                    switch c {
                    case .greater(let y):
                        next.append(contentsOf: [clip(range, max: y), clip(shifted, min: y + 1)].compactMap({ $0 }))
                    case .smaller(let y):
                        next.append(contentsOf: [clip(range, min: y), clip(shifted, max: y - 1)].compactMap({ $0 }))
                    case .none:
                        next.append(shifted)
                    }
                case let .sub(x, c):
                    let shifted = (x - range.upperBound)...(x - range.lowerBound)
                    switch c {
                    case .greater(let y):
                        next.append(contentsOf: [clip(range, max: y), clip(shifted, min: y + 1)].compactMap({ $0 }))
                    case .smaller(let y):
                        next.append(contentsOf: [clip(range, min: y), clip(shifted, max: y - 1)].compactMap({ $0 }))
                    case .none:
                        next.append(shifted)
                    }
                }
            }
            ranges = next
        }

        return ranges.reduce(0, { $0 + $1.count })
    }

    private func clip(_ r: ClosedRange<Int>, min lo: Int = .min, max hi: Int = .max) -> ClosedRange<Int>? {
        let a = max(r.lowerBound, lo), b = min(r.upperBound, hi)
        return a <= b ? a...b : nil
    }
}

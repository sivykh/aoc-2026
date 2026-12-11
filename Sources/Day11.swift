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
    struct CountedRange {
        var range: ClosedRange<Int>
        var count: Int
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
        let input = entities
        let limit = 1 << 50
        var ranges = [CountedRange(range: -limit...limit, count: 1)]

        for op in input {
            var next = [CountedRange]()
            for cr in ranges {
                switch op {
                case let .add(x, c):
                    switch c {
                    case .greater(let y):
                        if let r = clip(cr.range, max: y) {
                            next.append(CountedRange(range: r, count: cr.count))
                        }
                        if let r = clip(cr.range, min: y + 1) {
                            next.append(CountedRange(range: (r.lowerBound + x)...(r.upperBound + x), count: cr.count))
                        }
                    case .smaller(let y):
                        if let r = clip(cr.range, min: y) {
                            next.append(CountedRange(range: r, count: cr.count))
                        }
                        if let r = clip(cr.range, max: y - 1) {
                            next.append(CountedRange(range: (r.lowerBound + x)...(r.upperBound + x), count: cr.count))
                        }
                    case .none:
                        next.append(CountedRange(range: (cr.range.lowerBound + x)...(cr.range.upperBound + x),
                                                   count: cr.count))
                    }
                case let .sub(x, c):
                    switch c {
                    case .greater(let y):
                        if let r = clip(cr.range, max: y) {
                            next.append(CountedRange(range: r, count: cr.count))
                        }
                        if let r = clip(cr.range, min: y + 1) {
                            next.append(CountedRange(range: (x - r.upperBound)...(x - r.lowerBound), count: cr.count))
                        }
                    case .smaller(let y):
                        if let r = clip(cr.range, min: y) {
                            next.append(CountedRange(range: r, count: cr.count))
                        }
                        if let r = clip(cr.range, max: y - 1) {
                            next.append(CountedRange(range: (x - r.upperBound)...(x - r.lowerBound), count: cr.count))
                        }
                    case .none:
                        next.append(CountedRange(range: (x - cr.range.upperBound)...(x - cr.range.lowerBound),
                                                   count: cr.count))
                    }
                }
            }
            ranges = merge(ranges: next)
        }

        return ranges.first(where: { $0.range.contains(2026) })?.count ?? 0
    }

    private func merge(ranges: [CountedRange]) -> [CountedRange] {
        var counts = [Int: Int]()
        for cr in ranges {
            counts[cr.range.lowerBound, default: 0] += cr.count
            counts[cr.range.upperBound + 1, default: 0] -= cr.count
        }
        var res = [CountedRange]()
        let keys = counts.filter { $0.value != 0 }.keys.sorted()
        var node = keys[0]
        var current = counts[node]!
        for j in 1..<keys.count {
            res.append(CountedRange(range: node...(keys[j] - 1), count: current))
            node = keys[j]
            current += counts[node]!
        }
        return res
    }

    private func clip(_ r: ClosedRange<Int>, min lo: Int = .min, max hi: Int = .max) -> ClosedRange<Int>? {
        let a = max(r.lowerBound, lo), b = min(r.upperBound, hi)
        return a <= b ? a...b : nil
    }
}

import Algorithms
import Collections

struct Day07: AdventDay {

    enum LocationInstruction {
        case exact(x: Int, y: Int)
        case shift(x: Int, y: Int, from: String)
        case between(left: String, right: String)

        init?(str: String) {
            guard str.count > 0 else {
                return nil
            }
            if str.contains(" is at ") {
                let comp = str.split(separator: " is at ")
                let loc = comp[1].split(separator: ",").compactMap({ Int($0) })
                self = .exact(x: loc[0], y: loc[1])
            } else if str.contains(" is between ") {
                let comp = str.split(separator: " is between ")
                let loc = comp[1].split(separator: " and ").map({ String($0) })
                self = .between(left: loc[0], right: loc[1])
            } else {
                let comp = str.split(separator: " is ")
                let comp2 = String(comp[1]).split(separator: " from ")
                let fromName = String(comp2[1])
                let shiftComp = String(comp2[0]).split(separator: ",")
                var (x, y) = (String(shiftComp[0]), String(shiftComp[1]))
                let xsign = x.removeFirst(), ysign = y.removeFirst()
                self = .shift(
                    x: (xsign == "-" ? -1 : 1) * Int(x)!,
                    y: (ysign == "-" ? -1 : 1) * Int(y)!,
                    from: fromName
                )
            }
        }
    }

    var data: String
    
    var instructions: [(name: String, instruction: LocationInstruction)] {
        data.split(separator: "\n").compactMap { substr in
            let str = String(substr)
            guard let instruction = LocationInstruction(str: str) else { return nil }
            return (String(str.split(separator: " ")[0]), instruction)
        }
    }

    var entities: [String: LocationInstruction] {
        instructions.reduce(into: [String: LocationInstruction]()) { $0[$1.name] = $1.instruction }
    }
    
    func part1() -> Any {
        let input = entities
        var known = [String: (Int, Int)]()

        func dfs(name: String) -> (x: Int, y: Int) {
            if let exact = known[name] {
                return exact
            }

            switch input[name] {
            case let .exact(x, y):
                known[name] = (x, y)
                return (x, y)
            case let .shift(x, y, from):
                let fromxy = dfs(name: from)
                let loc = (x + fromxy.x, y + fromxy.y)
                known[name] = loc
                return loc
            case let .between(left, right):
                let leftxy = dfs(name: left)
                let rightxy = dfs(name: right)
                let loc = ((leftxy.x + rightxy.x) / 2, (leftxy.y + rightxy.y) / 2)
                known[name] = loc
                return loc
            default: fatalError()
            }
        }

        let res = dfs(name: "SHOVEL")
        return "\(res.x),\(res.y)"
    }
    
    func part2() -> Any {
        struct Row {
            var coef: [String: Double]
            var x: Double
            var y: Double

            func subtracting(_ pivot: Row, factor: Double) -> Row {
                var coefCopy = coef
                for (name, value) in pivot.coef {
                    let updated = coefCopy[name, default: 0] - factor * value
                    coefCopy[name] = abs(updated) < 1e-9 ? nil : updated
                }
                return Row(coef: coefCopy, x: x - factor * pivot.x, y: y - factor * pivot.y)
            }
        }

        var rows = [Row]()
        for (A, instruction) in instructions {
            switch instruction {
            case let .exact(x, y):
                rows.append(Row(coef: [A: 1], x: Double(x), y: Double(y))) // A = (x,y)
            case let .shift(x, y, B):
                rows.append(Row(coef: [A: 1, B: -1], x: Double(x), y: Double(y))) // A - B = (x,y)
            case let .between(B, C):
                rows.append(Row(coef: [A: 2.0, B: -1, C: -1], x: 0, y: 0)) // 2 * A - B - C = (0, 0)
            }
        }

        var pivots = [String: Row]()
        for row in rows {
            var newPivot = row
            while let name = newPivot.coef.keys.first(where: { pivots[$0] != nil }) {
                newPivot = newPivot.subtracting(pivots[name]!, factor: newPivot.coef[name]!)
            }
            guard let name = newPivot.coef.keys.first, let lead = newPivot.coef[name] else {
                continue
            }
            for key in newPivot.coef.keys {
                newPivot.coef[key]! /= lead
            }
            newPivot.x /= lead
            newPivot.y /= lead

            for kv in pivots where kv.value.coef[name] != nil {
                pivots[kv.key] = kv.value.subtracting(newPivot, factor: kv.value.coef[name]!)
            }
            pivots[name] = newPivot
        }

        return "\(Int(pivots["X"]!.x)),\(Int(pivots["X"]!.y))"
    }
}

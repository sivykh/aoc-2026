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
    
    var entities: [String: LocationInstruction] {
        data.split(separator: "\n").reduce(into: [String: LocationInstruction]()) { partialResult, substr in
            let str = String(substr)
            let name = String(str.split(separator: " ")[0])
            let instruction = LocationInstruction(str: str)
            partialResult[name] = instruction
        }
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
        let input = entities
        var known = [String: (x: Int, y: Int)]()
        var remains = Set<String>()

        for kv in input {
            if case let LocationInstruction.exact(x, y) = kv.value {
                known[kv.key] = (x, y)
            } else {
                remains.insert(kv.key)
            }
        }

        var changed = true
        while changed {
            print(known.count)
            changed = false
            var next = Set<String>()

            for key in remains {
                let value = input[key]!
                if case let LocationInstruction.shift(x, y, from) = value, let fromxy = known[from] {
                    known[key] = (x + fromxy.x, y + fromxy.y)
                    changed = true
                } else if case let LocationInstruction.between(left, right) = value, let leftxy = known[left], let rightxy = known[right] {
                    known[key] = ((leftxy.x + rightxy.x) / 2, (leftxy.y + rightxy.y) / 2)
                    changed = true
                } else {
                    next.insert(key)
                }
            }

            remains = next
        }
        print()
        print("remains \(remains.count) keys")

        print()
        for kv in known.sorted(by: { $0.key < $1.key }) where kv.key.count == 1 {
            print("\(kv.key): \(kv.value)")
        }

        return 0
    }
}

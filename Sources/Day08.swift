import Algorithms
import Collections

struct Day08: AdventDay {
    var data: String
    
    var entities: (seed: [Character], start: Int, len: Int) {
        let splitted = data.split(separator: "\n").map { String($0) }
        let seed = Array(String(splitted[0].split(separator: ": ")[1]))
        let start = Int(String(splitted[1].split(separator: ": ")[1]))!
        let len = Int(String(splitted[2].split(separator: ": ")[1]))!
        return (seed, start, len)
    }
    
    func part1() -> Any {
        let (seed, start, len) = entities
        var full = seed, n = 1
        while full.count < start + len {
            for ni in 0..<n {
                let j = n - 1 - ni
                let i = n - 1 + j
                full.append(full[i])
            }
            n += 1
        }
        return String(full[(start-1)..<(start+len-1)])
    }
    
    func part2() -> Any {
        let offset = 100_000_000_000_000
        let (seed, readStart, len) = entities
        let start = readStart + offset

        // 1, 2, 3, ... n-1 = n(n - 1) / 2
        // n(n - 1) / 2 ..< n(n - 1) / 2 + n
        // (n^2 - n)/2 = i; n^2 - n - 2i = 0
        // n = (1 +- sqrt(1 + 8i)) / 2

        var res = [Character](repeating: " ", count: len)

        for k in 0..<len {
            var i = start - 1 + k
            while i >= seed.count {
                let n = (1 + Int(Double(1 + 8 * (i - seed.count)).squareRoot())) / 2
                let ni = (i - seed.count) - n * (n - 1) / 2
                let j = n - 1 - ni
                i = n - 1 + j
            }
            res[k] = seed[i]
        }

        return String(res)
    }
}

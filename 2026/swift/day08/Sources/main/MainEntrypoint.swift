// The Swift Programming Language
// https://docs.swift.org/swift-book
import Foundation

@main
struct main {
    static func main() {
        let input = try! String(
            contentsOfFile: "../inputs/day08.txt",
            encoding: .utf8
        )
        let input_lines = input.split(separator: "\n").map(String.init)
        let seed = input_lines[0].components(separatedBy: ": ")[1]
        var start = Int(input_lines[1].components(separatedBy: ": ")[1]) ?? 0
        let end = Int(input_lines[2].components(separatedBy: ": ")[1]) ?? 0
        print("Seed:", seed)
        print("Start:", start)
        print("End:", end)

        var index = 0
        var count = 0
        var ext_seed = seed
        while true {
            let s = ext_seed.index(ext_seed.startIndex, offsetBy: index)
            let e = ext_seed.index(ext_seed.startIndex, offsetBy: index + count)
            let copy = ext_seed[s...e]
            for c in copy.reversed() {
                ext_seed.append(c)
            }
            index += 1
            count += 1
            // print(ext_seed)

            if ext_seed.count >= (start + end) {
                let start_i = ext_seed.index(ext_seed.startIndex, offsetBy: start - 1)
                let end_i = ext_seed.index(ext_seed.startIndex, offsetBy: ((start - 1) + end) - 1)
                // print("-----")
                // print("abcdeacbedccaedebcaecdebcaaccdebcdeaccdebbedeaccdeacbedeaccdceacbedeacc")
                print("Part One:", ext_seed[start_i...end_i])
                // print("Should be", "dceacbed")
                break
            }

        }
        start = start + 100_000_000_000_000
        index = 0
        count = 0
        ext_seed = seed
        while true {
            let s = ext_seed.index(ext_seed.startIndex, offsetBy: index)
            let e = ext_seed.index(ext_seed.startIndex, offsetBy: index + count)
            let copy = ext_seed[s...e]
            for c in copy.reversed() {
                ext_seed.append(c)
            }
            index += 1
            count += 1
            print("\(ext_seed.count) - \(count)")
            if ext_seed.count > 80 {
                print(ext_seed)
                break
            }

            if ext_seed.count >= (start + end) {
                let start_i = ext_seed.index(ext_seed.startIndex, offsetBy: start - 1)
                let end_i = ext_seed.index(ext_seed.startIndex, offsetBy: ((start - 1) + end) - 1)
                print("Part Two:", ext_seed[start_i...end_i])
                break
            }

        }
    }
}

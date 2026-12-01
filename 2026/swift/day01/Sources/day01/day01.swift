// The Swift Programming Language
// https://docs.swift.org/swift-book
import Foundation

@main
struct day01 {
    static func main() {
        print("Hello, world!")
        let input = try! String(
            contentsOfFile: "../inputs/day01.txt",
            encoding: .utf8
        )
        let lines = input.split(separator: "\n").map(String.init)
        find_gizmos(puzzle: lines)
    }
}

func find_gizmos(puzzle: [String]) {
    var IDs: [String: Int] = [:]
    for id in puzzle {
        if let id_value = IDs[id] {
            IDs[id] = id_value + 1
        } else {
            IDs[id] = 1
        }
    }
    print(IDs)
    let most_used = IDs.sorted { $0.value > $1.value }
    let gizmos = Int(most_used[0].key) ?? 0
    let contraptions = Int(most_used[1].key) ?? 0
    let apparatuses = Int(most_used[2].key) ?? 0

    let least_used = IDs.sorted { $0.value < $1.value }
    let thingamabobs = Int(least_used[0].key) ?? 0
    let thingamajigs = Int(least_used[1].key) ?? 0
    let screws = Int(least_used[2].key) ?? 0
    print("Result 1:", Int(gizmos * contraptions * apparatuses))
    print("Result 2:", Int(thingamabobs * thingamajigs * screws))
}

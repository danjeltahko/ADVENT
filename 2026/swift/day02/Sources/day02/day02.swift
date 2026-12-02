// The Swift Programming Language
// https://docs.swift.org/swift-book
import Foundation

@main
struct day02 {
    static func main() {
        let input = try! String(
            contentsOfFile: "../inputs/day02.txt",
            encoding: .utf8
        )
        // let input = "groovyyoyo"

        var distance = 0
        var position = 0
        for program in input {
            let res = logic(program: String(program), position: position)
            position = res.0
            distance += res.1
        }
        print("Result 1:", distance)

        let optimal = ["r", "v", "b", "g", "y", "o"]
        var part_two_distance = 0
        var part_two_position = 0
        for c in optimal {
            let count = input.count(where: { $0 == Character(c) })
            part_two_distance += (count) * 6
            if c != "r" && count > 0 {
                let res = logic(program: c, position: part_two_position)
                part_two_position = res.0
                part_two_distance += res.1
                part_two_distance -= 6  // remove the first move
            }
        }
        print("Result 2:", part_two_distance)
    }
}

func logic(program: String, position: Int) -> (Int, Int) {
    let waypoints = ["r", "o", "y", "g", "b", "v"]
    let next_pos = waypoints.firstIndex(of: String(program)) ?? 0
    if next_pos == position {
        // same waypoint, move 6
        return (position, 6)
    } else if next_pos > position {
        // move to next waypoint
        let next_program = next_pos - position
        return (next_pos, next_program)
    } else if next_pos < position {
        //move to next waypoint (backward)
        let next_program = (6 - position) + next_pos
        return (next_pos, next_program)
    } else {
        print("ERROR")
        return (0, 0)
    }
}

// The Swift Programming Language
// https://docs.swift.org/swift-book
import Foundation

@main
struct day03 {
    static func main() {
        let input = try! String(
            contentsOfFile: "../inputs/day03.txt",
            encoding: .utf8
        )
        let map: [[Character]] =
            input
            .split(separator: "\n").map { Array($0) }
        analyze_map(map: map)
    }
}

func find_squares_part_one(map: [[Character]], pos: (Int, Int)) -> Int {
    var found_squares = 0
    for (i, c) in map[pos.0][pos.1 + 1...map[pos.0].count - 1].enumerated() {
        if c == "#" {
            let steps = i + 1
            if map.count - 1 >= (pos.0 + steps) && map[0].count - 1 >= (pos.1 + steps) {

                if map[pos.0 + steps][pos.1] == "#" && map[pos.0 + steps][pos.1 + steps] == "#" {
                    found_squares += 1
                }
            }
        }
    }
    return found_squares
}

func find_squares_part_two(map: [[Character]], pos: (Int, Int)) -> Int {
    var found_squares = 0
    let map_lenght = map[0].count - 1
    for row in pos.0...(map[0].count - 1) {
        for (i, c) in map[row][pos.1 + 1...map[pos.0].count - 1].enumerated() {
            if c == "#" {
                // steps to next #
                let y_steps = i + 1
                let x_steps = row - pos.0

                // current #
                let x = pos.0 + x_steps
                let y = pos.1 + y_steps

                // thrid #
                let x1 = x + y_steps
                let y1 = y - x_steps

                // last #
                let x2 = x1 - x_steps
                let y2 = y1 - y_steps

                if (x1 <= map_lenght && y1 <= map_lenght) && (x2 <= map_lenght && y2 >= 0) {
                    if map[x1][y1] == "#"
                        && map[x2][y2] == "#"
                    {
                        // print("found # on ", row, pos.1 + i + 1)
                        // print("next square:", x1, y1, "and", x2, y2)
                        // print("Found Sqaure")
                        found_squares += 1
                    }

                }
            }
        }
    }
    return found_squares
}

func analyze_map(map: [[Character]]) {

    for line in 0...map.count - 1 {
        print(map[line])
    }
    var squares_part_one = 0
    var squares_part_two = 0
    for x in 0...map.count - 2 {  // skip last row
        for y in 0...map[x].count - 2 {  // skip last col
            if map[x][y] == "#" {
                squares_part_one += find_squares_part_one(map: map, pos: (x, y))
                squares_part_two += find_squares_part_two(map: map, pos: (x, y))
            }
        }
    }
    print("Found squares:", squares_part_one)
    print("Found squares:", squares_part_two)

}

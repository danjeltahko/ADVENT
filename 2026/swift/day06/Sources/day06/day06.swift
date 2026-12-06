// The Swift Programming Language
// https://docs.swift.org/swift-book
import Foundation

@main
struct day06 {
    static func main() {
        let input = try! String(
            contentsOfFile: "../inputs/day06.txt",
            encoding: .utf8
        )
        let raw_instructions = input.split(separator: "\n").map(String.init)
        let instructions = create_connected_map(raw_instructions: raw_instructions)
        let sorted = instructions.sorted { $0.value.count < $1.value.count }
        var corners: [String] = []
        for i in 0...3 {
            corners.append(sorted[i].key)
        }
        // print(corners)
        // ["4", "7", "2", "3"]
        let outer_map = outer_map(map: instructions, corners: corners)
        print(outer_map)
        // ["4", "1", "3", "8", "7", "5", "2", "9"]
        var border_length = 1
        for i in 1...outer_map.count {
            border_length += 1
            if corners.contains(outer_map[i]) {
                break
            }
        }

        // PART TWO
        var light_grid: [[String]] = []
        for _ in 1...border_length {
            var row: [String] = []
            for _ in 1...border_length {
                row.append("#")
            }
            light_grid.append(row)

        }
        // for i in light_grid {
        //     print(i)
        // }

        var index = 0
        var first_row: [String] = []
        // Set top row
        for i in 0...border_length - 1 {
            first_row.append(outer_map[i])
            index += 1
        }
        light_grid[0] = first_row
        // Set right row
        for i in 1...border_length - 1 {
            light_grid[i][border_length - 1] = outer_map[index]
            index += 1

        }
        // Set bottom row
        for i in (0...(border_length - 2)).reversed() {
            light_grid[border_length - 1][i] = outer_map[index]
            index += 1
        }
        // Set right row
        for i in (1...border_length - 2).reversed() {
            light_grid[i][0] = outer_map[index]
            index += 1

        }
        // for i in light_grid {
        //     print(i)
        // }
        /* outer border filled with correct value
        - - - - -
        | # # # |
        | # # # |
        | # # # |
        - - - - -
        */

        // ------------------------------
        print("border len:", border_length)
        let middle_index = ((1 + border_length) / 2) - 1
        print("middle index:", middle_index)
        let second_index = middle_index * 5
        let start = outer_map[middle_index]
        print("start:", start)
        let end = outer_map[second_index]
        print("end:", end)

        let path = find_center(start: start, end: end, map: instructions)
        print("Part one:", path[middle_index])

        /* iterate through each row that only have start and end ID
        - - - - -
        | - - - |
        | - - - |
        | - - - |
        - - - - -
        */
        for row in 1...border_length - 2 {
            let start = light_grid[row][0]
            let end = light_grid[row][border_length - 1]
            let path = find_center(start: start, end: end, map: instructions)
            light_grid[row] = path
        }

        if verify(grid: light_grid) {
            print("Part Two!!!")
        } else {
            for _ in 1...3 {
                light_grid = rotate(grid: light_grid)
                if verify(grid: light_grid) {
                    print("PART TWO!!")
                    break
                }
            }
            // rotate didn't wokrk, needs to flip
            var flipped_grid: [[String]] = []
            for row in 0...light_grid.count - 1 {
                var flipped_row: [String] = []
                for i in (0...light_grid.count - 1).reversed() {
                    flipped_row.append(light_grid[row][i])
                }
                flipped_grid.append(flipped_row)
            }
            if verify(grid: flipped_grid) {
                print("PART TWO!!")
            } else {
                for _ in 1...3 {
                    flipped_grid = rotate(grid: flipped_grid)
                    if verify(grid: light_grid) {
                        print("PART TWO!!")
                        break
                    }
                }
            }
        }
    }
}
func rotate(grid: [[String]]) -> [[String]] {
    var rotated_grid: [[String]] = []
    for i in 0...grid.count - 1 {
        var rotated_row: [String] = []
        for row in (0...grid.count - 1).reversed() {
            rotated_row.append(grid[row][i])
        }
        rotated_grid.append(rotated_row)
    }
    return rotated_grid
}

func verify(grid: [[String]]) -> Bool {
    var id1: (Int, Int) = (0, 0)
    var id2: (Int, Int) = (0, 0)
    var id3: (Int, Int) = (0, 0)
    var goal: (Int, Int) = (0, 0)
    // find each coordinate
    for (x, row) in grid.enumerated() {
        for (y, c) in row.enumerated() {
            if c == "1" {
                id1 = (x, y)
            } else if c == "2" {
                id2 = (x, y)
            } else if c == "3" {
                id3 = (x, y)
            } else if c == "2026" {
                goal = (x, y)
            }
        }
    }

    /*
        The light with ID 1 goes at coordinates 47,30.
        The light with ID 2 goes at coordinates 29,59.
        The light with ID 3 goes at coordinates 56,35.


        1 -> 2 (x=-18 | y=29)
        1 -> 3 (x=+3  | y=+5)
        2 -> 3 (x=+29 | y=-24)

        1 = (27, 4) = (20, 26)
        1 = (4, 13) = (43, 17)
    */
    // compare light ID 1 -> ID 2
    let should_be_1 = ((id1.0 - 18), (id1.1 + 29))
    if should_be_1 == id2 {
        print("Light ID 2 is positioned correctly against ID 1")
        print("PART TWO: ", (((47 - id1.0) + goal.0), (30 - id1.1) + goal.1))
        return true
    } else {
        print("Incorrect ID2 \(id2) should be \(should_be_1)")
    }
    // print("1:", id1)
    // print("2:", id2)
    // print("3:", id3)
    // print(goal)
    // if correct == 3 {
    //     return true
    // }
    return false
    // (10,24) wrong | (30,50)

}

func find_center(start: String, end: String, map: [String: [String]]) -> [String] {
    var queue: [String] = [start]
    var visited: [String] = []
    var parent: [String: String] = [:]

    while queue.count != 0 {
        let id = queue.removeFirst()
        if id == end {
            break
        }
        if let values = map[id] {
            for n in values {
                if visited.contains(n) != true {
                    visited.append(n)
                    parent[n] = id
                    queue.append(n)
                }

            }
        }
    }
    var path: [String] = []
    var step: String = end
    while true {
        path.append(step)
        if step == start {
            break
        }
        step = parent[step] ?? "sumba"
    }

    return path

}

func outer_map(map: [String: [String]], corners: [String]) -> [String] {
    var outer: [String] = []  // 3
    var queue: [String] = [corners[0]]  // 1
    var found_corners = 1  // 2
    while queue.count != 0 {
        let key = queue.removeFirst()  // 3
        outer.append(key)
        if let values = map[key] {  // 1, 8
            for k in values {
                if outer.contains(k) != true {
                    if map[k]?.count == 3 {
                        // outer line
                        queue.append(k)
                        break

                    } else if map[k]?.count == 2 {
                        // corner
                        queue.append(k)
                        break
                    }
                }
            }
        }
    }
    return outer
}

func fill_map(
    instructions: [String: [String]],
    key: String,
    key_values: [String]
) -> [String: [String]] {
    var instructions = instructions
    // key = "5" | key_value = ["7", "6", "2"]
    if var values = instructions[key] {
        for v in key_values {
            if values.contains(v) {
                continue
            }
            values.append(v)
        }
        instructions[key] = values
    } else {
        instructions[key] = key_values
    }
    return instructions
}

func create_connected_map(raw_instructions: [String]) -> [String: [String]] {
    var instructions: [String: [String]] = [:]
    for ins in raw_instructions {
        // print(ins)
        // ins = "5-7,6,2"
        let separated_instruction = ins.split(separator: "-")
        let key = String(separated_instruction[0])
        var key_values: [String] = []
        if separated_instruction[1].contains(Character(",")) {
            key_values = separated_instruction[1]
                .split(separator: ",")
                .map(String.init)
        } else {
            key_values = [String(separated_instruction[1])]
        }
        // add every value to key, and then add key to every value(key)
        instructions = fill_map(instructions: instructions, key: key, key_values: key_values)
        for v in key_values {
            instructions = fill_map(instructions: instructions, key: v, key_values: [key])
        }
    }
    return instructions
}

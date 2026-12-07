// The Swift Programming Language
// https://docs.swift.org/swift-book
import Foundation

@main
struct main {
    static func main() {
        let input = try! String(
            contentsOfFile: "../inputs/day07.txt",
            encoding: .utf8
        )
        let raw_instructions = input.split(separator: "\n").map(String.init)
        part_one(raw_instructions: raw_instructions)

    }
}

func part_one(raw_instructions: [String]) {

    var raw_instructions = raw_instructions
    var available_instructions: [String] = []
    for ins in raw_instructions {
        let split = ins.split(separator: " ")
        available_instructions.append(String(split[0]))
    }

    // print(available_instructions)
    var instructions: [String: (Int, Int)] = [:]
    while raw_instructions.count > 0 {
        // print("Instructions< ", raw_instructions.count)

        for inst in raw_instructions {
            // get location for point
            if inst.contains("is at") {
                let split = inst.components(separatedBy: " is at ")
                let loc = split[0]
                let pos_raw = split[1]
                let pos = pos_raw.split(separator: ",")
                instructions[loc] = (Int(pos[0]) ?? 0, Int(pos[1]) ?? 0)
                raw_instructions.removeAll(where: { $0 == inst })
                // print("Added and removed \(loc)")
            }
            // get location between two points
            else if inst.contains("is between") {
                // inst == "D is between E and B"
                let split = inst.components(separatedBy: " is between ")
                let loc = split[0]  // "D"
                let pos_raw = split[1]  // "E and B"
                let pos = pos_raw.components(separatedBy: " and ")
                // check that comparing locations are available
                if available_instructions.contains(String(pos[0]))
                    && available_instructions.contains(String(pos[1]))
                {

                    // check if we already know the position of comparing locations
                    // otherwise, skip and check again next iteration
                    if let pos1 = instructions[pos[0]], let pos2 = instructions[pos[1]] {
                        let x1 = pos1.0
                        let x2 = pos2.0
                        let y1 = pos1.1
                        let y2 = pos2.1

                        let x = (x1 + x2) / 2
                        let y = (y1 + y2) / 2
                        instructions[loc] = (x, y)
                        raw_instructions.removeAll(where: { $0 == inst })
                        // print("Added and removed \(loc)")
                    } else {
                        print("Location \(pos[0]),\(pos[1]) not knows yet")
                    }
                } else {
                    raw_instructions.removeAll(where: { $0 == inst })
                    // print("Removed \(loc)")
                }
            }
            // get location for this from other
            else if inst.contains("is") && inst.contains("from") {
                let split = inst.components(separatedBy: " is ")
                // split == ["B", "+17,-161 from A"]
                let loc = split[0]  // "B"
                let split2 = split[1].components(separatedBy: " from ")
                // split2 == [+17,-161", "A"]
                let start_loc = split2[1]  // "A"
                // check if even the comparing location exists
                if available_instructions.contains(start_loc) {

                    // check if we already know the position of comparing location
                    // otherwise, skip and check again next iteration
                    if let start_pos = instructions[start_loc] {
                        var x = 0
                        var y = 0
                        let raw_x: String = String(split2[0].split(separator: ",")[0])  // "+17"
                        let raw_y: String = String(split2[0].split(separator: ",")[1])  // "-161"

                        var i = raw_x.index(raw_x.startIndex, offsetBy: 1)
                        let x_string = raw_x[i...]
                        if raw_x[raw_x.index(raw_x.startIndex, offsetBy: 0)] == "+" {
                            x = start_pos.0 + (Int(x_string) ?? 0)
                        } else {
                            x = start_pos.0 - (Int(x_string) ?? 0)

                        }

                        i = raw_y.index(raw_y.startIndex, offsetBy: 1)
                        let y_string = raw_y[i...]
                        if raw_y[raw_y.index(raw_y.startIndex, offsetBy: 0)] == "+" {
                            y = start_pos.1 + (Int(y_string) ?? 0)
                        } else {
                            y = start_pos.1 - (Int(y_string) ?? 0)

                        }
                        instructions[loc] = (x, y)
                        raw_instructions.removeAll(where: { $0 == inst })
                    } else {
                        print("Location \(start_loc) not knows yet")
                    }
                } else {
                    // remove this extra unrelated instructions
                    raw_instructions.removeAll(where: { $0 == inst })
                }
            } else {
                print("UNKNOW: \(inst)")
            }
        }
        // break
        if let result = instructions["SHOVEL"] {
            print("Part I:", result)
            break
        }
    }
}

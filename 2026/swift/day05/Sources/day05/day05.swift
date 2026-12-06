// The Swift Programming Language
// https://docs.swift.org/swift-book
import Foundation

/*
[1->9] [0->7] [bksp] [*6] [*9] [9] [2] [oct] [/3]

[0->7] ([*6], [*9], [9], [2], [okt], [/3])
[9]    ([*6], [*9], [9], [2], [okt], [/3])
[2]    ([*6], [*9], [9], [2], [okt], [/3])
*/

@main
struct day05 {
    static func main() {
        var input = try! String(
            contentsOfFile: "../inputs/day05.txt",
            encoding: .utf8
        ).trimmingCharacters(in: .newlines)
        let text: Set<Character> = ["[", "]"]
        input.removeAll(where: { text.contains($0) })
        let instructions = input.split(separator: " ").map(String.init)

        // PART I
        var part_one_instructions: [[String]] = []
        for instruction in instructions {
            part_one_instructions.append([instruction])
            part_one_instructions += create(
                instructions: instructions,
                instruction: [instruction],
                patterns: [],
                count: 0,
                limit: 3
            )
        }
        var part_one_sum = 0
        for v in calculate(instructions: part_one_instructions, part: false) {
            part_one_sum += Int(v) ?? 0
        }
        print("Part One:", part_one_sum)

        // PART II
        let sum = part_two(instructions: instructions)
        print("Part Two:", sum)
    }
}

func part_two(instructions: [String]) -> Int {

    var seen_values: [String] = []
    var queue: [String] = ["0"]

    while queue.count != 0 {
        // print(queue)
        let value: String = queue.removeFirst()
        if seen_values.contains(value) != true {
            // print("in first if")
            seen_values.append(value)
            for instruction in instructions {
                // print(instruction)
                let new_value = get_next_value(value: value, instruction: instruction)
                // print(new_value)
                if new_value.count > 4 {
                    continue
                }
                if seen_values.contains(new_value) != true {
                    queue.append(new_value)
                }
            }
        }
    }
    var sum = 0
    for v in seen_values {
        sum += Int(v) ?? 0
    }
    return sum
}

func get_next_value(value: String, instruction: String) -> String {
    if instruction.contains(Character("*")) {
        // [*A] - multiplies
        if value == "0" {
            return "0"
        }
        var i = instruction
        i.removeAll(where: { $0 == Character("*") })
        if let v = Int(value), let i = Int(i) {
            return String(v * i)
        }

    } else if instruction.contains(Character("/")) {
        // [/A] - divides
        if value == "0" {
            return "0"
        }
        var i = instruction
        i.removeAll(where: { $0 == Character("/") })
        if let v = Int(value), let i = Int(i) {
            return String(v / i)
        }

    } else if instruction.contains("->") {
        let from_to: [String] = instruction.components(separatedBy: "->")
        if value.contains(from_to[0]) {
            var new_value = ""
            for c in value {
                if c == Character(from_to[0]) {
                    new_value.append(from_to[1])
                } else {
                    new_value.append(c)
                }
            }
            return new_value
        }
        return value

    } else if instruction == "oct" {
        // thank you stackoverflow <3
        if let decimal = Int(String(Int(value) ?? 0, radix: 8)) {
            return String(decimal)
        }
    } else if instruction == "bksp" {
        // [bksp] - backspace
        if value.count == 1 {
            return "0"
        }
        var tmp = value
        _ = tmp.popLast()
        return tmp

    } else {
        // [A] - append
        if value == "0" {
            return instruction
        }
        var tmp = value
        tmp.append(instruction)
        return tmp
    }
    return "0"
}

func create(
    instructions: [String],
    instruction: [String],
    patterns: [[String]],
    count: Int,
    limit: Int
) -> [[String]] {

    let count = count + 1
    var patterns = patterns
    if count >= limit {
        return patterns
    }

    for i in 0...instructions.count - 1 {
        var new_instruction = instruction
        new_instruction.append(instructions[i])
        patterns.append(new_instruction)
        patterns = create(
            instructions: instructions,
            instruction: new_instruction,
            patterns: patterns,
            count: count,
            limit: limit
        )
    }
    return patterns
}

func calculate(instructions: [[String]], part: Bool) -> [String] {
    var all_values: [String] = []
    for instruction in instructions {
        var value = "0"
        // print(instruction)
        for button in instruction {

            if button.contains(Character("*")) {
                // [*A] - multiplies
                if value == "0" {
                    continue
                }

                var tmp_button = button
                tmp_button.removeAll(where: { $0 == Character("*") })
                if let v = Int(value), let b = Int(tmp_button) {
                    let tmp_value = String(v * b)
                    if part && tmp_value.count > 4 {
                        continue
                    }
                    value = tmp_value
                }

            } else if button.contains(Character("/")) {
                // [/A] - divides
                if value == "0" {
                    continue
                }
                var tmp_button = button
                tmp_button.removeAll(where: { $0 == Character("/") })
                if let v = Int(value), let b = Int(tmp_button) {
                    value = String(v / b)
                }
            } else if button.contains("->") {
                let from_to: [String] = button.components(separatedBy: "->")
                if value.contains(from_to[0]) {
                    var new_value = ""
                    for c in value {
                        if c == Character(from_to[0]) {
                            new_value.append(from_to[1])
                        } else {
                            new_value.append(c)
                        }
                    }
                    value = new_value
                }
                continue

            } else if button == "oct" {
                // thank you stackoverflow <3
                if let decimal = Int(String(Int(value) ?? 0, radix: 8)) {
                    let tmp_value = String(decimal)
                    if part && tmp_value.count > 4 {
                        continue
                    }
                    value = tmp_value
                }
            } else if button == "bksp" {
                // [bksp] - backspace
                if value.count == 1 {
                    value = "0"
                    continue
                }
                _ = value.popLast()

            } else {
                // [A] - append
                if value == "0" {
                    value = button
                    continue
                }
                if part && value.count == 4 {
                    continue
                }
                value.append(button)
            }
        }
        if all_values.contains(value) != true {
            all_values.append(value)
        }
    }
    return all_values
}
// 35332647
// 9769490
// 1530240
// 1530240
// 4547340
// 18375074
// 46305974

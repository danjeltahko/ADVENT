// The Swift Programming Language
// https://docs.swift.org/swift-book
import Foundation

@main
struct day04 {
    static func main() {
        let input = try! String(
            contentsOfFile: "../inputs/day04.txt",
            encoding: .utf8
        )
        let lines = input.split(separator: "\n").map(String.init)
        var total_cost = 0
        for line in lines {
            total_cost += barcode_printer(line: line)
        }
        print("Total Cost part I:", total_cost)

        var complete_barcode = ""
        for line in lines {
            complete_barcode.append(line)
        }
        let real_cost = part_two(line: complete_barcode)
        print("Total Cost part II:", real_cost)
    }
}

func compare_chunks(chunks: [String], pattern: String) -> Bool {

    var t_pattern = pattern
    for ch in chunks {
        for (i, c) in ch.enumerated() {
            let pattern_index = t_pattern.index(t_pattern.startIndex, offsetBy: i)

            if c == "?" {
                continue
            }

            if t_pattern[pattern_index] == "?" {
                // replace pattern ? to c character
                t_pattern.replaceSubrange(
                    pattern_index...pattern_index, with: String(c))
                continue
            }

            if t_pattern[pattern_index] == c {
                continue
            }

            return false

        }
        // print("Chunk \(ch) matches pattern \(pattern)")
    }
    return true
}

func part_two(line: String) -> Int {

    // print(line.count, line)
    var pattern = ""
    // print("Line length:", line.count)
    for c in line {
        pattern.append(c)
        let chunk = pattern.count
        var chunks: [String] = []
        var temp_c_chunk = ""
        if chunk != line.count {

            for i in chunk...line.count - 1 {
                temp_c_chunk.append(line[line.index(line.startIndex, offsetBy: i)])
                if temp_c_chunk.count >= chunk {
                    chunks.append(temp_c_chunk)
                    temp_c_chunk = ""
                }
            }
            // append remaining chunk
            chunks.append(temp_c_chunk)

            // print("---------------")
            // print("Pattern:", pattern.count)
            // print("Chunks:", chunks.count)

            if compare_chunks(chunks: chunks, pattern: pattern) {
                return pattern.count
            }

        }

    }
    return 0
}

func build_barcode(pattern: String, line_length: Int) -> String {
    var barcode = ""
    while true {
        barcode.append(pattern)
        if barcode.count >= line_length {
            if barcode.count > line_length {
                let trim = barcode.count - line_length
                barcode = String(barcode.dropLast(trim))
            }
            break
        }
    }
    return barcode
}

func transform_unknown_colors(line: String, barcode: String) -> String {

    var transformed_barcode = String()
    for (i, c) in line.enumerated() {
        if c == "?" {
            transformed_barcode.append(
                barcode[barcode.index(barcode.startIndex, offsetBy: i)])
        } else {
            transformed_barcode.append(c)
        }
    }
    return transformed_barcode
}

/*
[r] [g] [b]

[r,r] [r,g] [r,b] [g,r]..

[r,r,r] [r,g,r] []

*/

func create_color_pattern(color_patterns: [[String]]) -> [[String]] {
    let colors = ["r", "g", "b", "o", "y", "v"]
    var color_patterns = color_patterns
    if color_patterns.count <= 0 {
        for color in colors {
            color_patterns.append([color])
        }
        return color_patterns
    }
    var added_colors: [[String]] = []
    for p in color_patterns {
        for color in colors {
            var pattern = p
            pattern.append(color)
            added_colors.append(pattern)
        }
    }
    return added_colors
}

func barcode_printer(line: String) -> Int {
    print("! ", line)
    let colors = ["r", "g", "b", "o", "y", "v"]
    let line_length = line.count
    var pattern = ""
    for c in line {
        pattern.append(c)
        var barcode = ""

        if pattern.contains("?") {
            // find all ? indexes
            var unknown_color_indexes: [Int] = []
            for (i, c) in pattern.enumerated() {
                if c == "?" {
                    unknown_color_indexes.append(i)
                }
            }

            var color_patterns: [[String]] = []
            for _ in 1...unknown_color_indexes.count {
                color_patterns = create_color_pattern(color_patterns: color_patterns)
            }

            for color in color_patterns {
                // print(color)
                var new_pattern = ""
                var counter = 0
                for c in pattern {
                    if c == "?" {
                        new_pattern.append(color[counter])
                        counter += 1
                    } else {
                        new_pattern.append(c)
                    }
                }
                barcode = build_barcode(pattern: new_pattern, line_length: line_length)
                let transformed_barcode = transform_unknown_colors(line: line, barcode: barcode)
                if transformed_barcode == barcode {
                    // print("Pattern \(new_pattern) works and costs \(new_pattern.count)")
                    return new_pattern.count
                }

            }

        } else {
            barcode = build_barcode(pattern: pattern, line_length: line_length)
            let transformed_barcode = transform_unknown_colors(line: line, barcode: barcode)
            if transformed_barcode == barcode {
                // print("Pattern \(pattern) works and costs \(pattern.count)")
                return pattern.count
            }
        }

    }
    return 0
}

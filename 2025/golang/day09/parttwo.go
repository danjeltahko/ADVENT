package main

import (
	"fmt"
)

// func add_line(puzzle [][]int, matrix [][]string, i, j int) [][]string {
// 	if puzzle[i][0] == puzzle[j][0] {
// 		// if x coordinate is same, move y axis
// 		x := puzzle[i][0]
// 		y1 := puzzle[i][1]
// 		y2 := puzzle[j][1]
// 		if y1 < y2 {
// 			// loop regularly
// 			for i := y1; i <= y2; i++ {
// 				matrix[i][x] = "#"
// 			}
// 		} else {
// 			// loop reverse
// 			for i := y2; i <= y1; i++ {
// 				matrix[i][x] = "#"
// 			}
// 		}
// 	} else if puzzle[i][1] == puzzle[j][1] {
// 		// if y coordinate is same, move x axis
// 		x := puzzle[i][1]
// 		y1 := puzzle[i][0]
// 		y2 := puzzle[j][0]
// 		if y1 < y2 {
// 			// loop regularly
// 			for i := y1; i <= y2; i++ {
// 				matrix[x][i] = "#"
// 			}
// 		} else {
// 			// loop reverse
// 			for i := y2; i <= y1; i++ {
// 				matrix[x][i] = "#"
// 			}
// 		}
// 	}
// 	return matrix
// }

// func if_matrix(m map[string]map[int][]int, key string) {
// 	var val map[int][]int
// 	val, exists := m[key]
// 	if !exists {
// 		val = make(map[string]int)
// 		m[key] = val
// 	}
// }

func add_line(matrix map[string]map[int][]int, p1, p2 []int) {
	if p1[0] == p2[0] {
		// if x coordinate is same, move y axis
		x := p1[0]
		y1 := p1[1]
		y2 := p2[1]
		if y1 < y2 {
			// loop regularly
			var array []int = matrix["y"][x]
			for i := y1; i <= y2; i++ {
				array = append(array, i)
			}
			matrix["x"][x] = array
		} else {
			// loop reverse
			var array []int = matrix["y"][x]
			for i := y2; i <= y1; i++ {
				array = append(array, i)
			}
			matrix["x"][x] = array
		}
	} else if p1[1] == p2[1] {
		// if y coordinate is same, move x axis
		x := p1[1]
		y1 := p1[0]
		y2 := p2[0]
		if y1 < y2 {
			// loop regularly
			var array []int = matrix["y"][x]
			for i := y1; i <= y2; i++ {
				array = append(array, i)
			}
			matrix["y"][x] = array
		} else {
			// loop reverse
			var array []int = matrix["y"][x]
			for i := y2; i <= y1; i++ {
				array = append(array, i)
			}
			matrix["y"][x] = array
		}
	}
}

func create_map(puzzle [][]int) map[string]map[int][]int {

	// var max_x_len int = 0
	// var max_y_len int = 0

	// x_map := make(map[int][]int)
	// y_map := make(map[int][]int)

	matrix := make(map[string]map[int][]int)
	matrix["x"] = make(map[int][]int)
	matrix["y"] = make(map[int][]int)

	for i := range len(puzzle) {
		// fmt.Println(puzzle[i])
		if i+1 == len(puzzle) {
			add_line(matrix, puzzle[i], puzzle[0])
			break
		}
		add_line(matrix, puzzle[i], puzzle[i+1])
	}

	fmt.Println("Map Created")

	// fmt.Println(matrix)

	// // add length of coordinates
	// for _, line := range puzzle {
	// 	if line[0] > max_x_len {
	// 		max_x_len = line[0]
	// 	}
	// 	if line[1] > max_y_len {
	// 		max_y_len = line[1]
	// 	}
	// }
	// fmt.Println("Added the max length of matrix")
	//
	// // create empty map
	// matrix := make([][]string, max_y_len)
	// for i := range matrix {
	// 	// for i := 0; i <= max_y_len; i++ {
	// 	row := make([]string, max_x_len)
	// 	for j := range row {
	// 		row[j] = "."
	// 	}
	// 	matrix[i] = row
	// }
	// fmt.Println("Created empty matrix")

	// 	func BenchmarkStack(b *testing.B) {
	//     for N := 0; N < b.N; N++ {
	//         s := make([]int, 5)
	//         for i := range s {
	//             s[i] = 42
	//         }
	//     }
	// }

	// add border around
	// for i := range len(puzzle) {
	// 	if i+1 == len(puzzle) {
	// 		matrix = add_line(puzzle, matrix, i, 0)
	// 		break
	// 	}
	// 	matrix = add_line(puzzle, matrix, i, i+1)
	// }
	// fmt.Println("Added the boarder around all points")
	//
	// fmt.Println()
	// fmt.Println()
	// // add all the green tile lines to map
	// // print out the matrix
	// for _, line := range matrix {
	// 	fmt.Println(line)
	// }

}

func part_two(puzzle [][]int) {
	var max_area int = 0

	m := create_map(puzzle)

	// iterate through each line of the puzzle
	// and skip last line, because it will be
	// compared with j index (i, j := i+1)
	for i := 0; i < len(puzzle)-1; i++ {
		// compare with not yet compared (j := i + 1)
		for j := i + 1; j < len(puzzle); j++ {

			if puzzle[i][0] < puzzle[j][0] && puzzle[i][1] < puzzle[j][1] {
				// if first pos is left top, and second pos is right bottom

				right_top := {puzzle[j][0], puzzle[i][1]}
				left_bottom := {puzzle[i][0], puzzle[j][1]}


				pos1 := ((puzzle[j][0] - puzzle[i][0]) + 1)
				pos2 := ((puzzle[j][1] - puzzle[i][1]) + 1)

				// example
				// [7, 1] & [11, 7]
				//
				// [11, 1]

				// [7, 1] - [11, 1]
				// [7, 7] - [11, 7]
				//
				// = 5 , 7
				area := (y * x)
				// fmt.Println(puzzle[i], puzzle[j], " | Area:", area)
				if area > max_area {
					max_area = area
				}

			} else if puzzle[i][0] < puzzle[j][0] && puzzle[i][1] > puzzle[j][1] {
				// if first pos is left bottom
				area := (((puzzle[j][0] - puzzle[i][0]) + 1) * ((puzzle[i][1] - puzzle[j][1]) + 1))
				// fmt.Println(puzzle[i], puzzle[j], " | Area:", area)
				if area > max_area {
					max_area = area
				}

			} else if puzzle[i][0] > puzzle[j][0] && puzzle[i][1] < puzzle[j][1] {
				// if first pos is right top
				area := (((puzzle[i][0] - puzzle[j][0]) + 1) * ((puzzle[j][1] - puzzle[i][1]) + 1))
				// fmt.Println(puzzle[i], puzzle[j], " | Area:", area)
				if area > max_area {
					max_area = area
				}

			} else if puzzle[i][0] > puzzle[j][0] && puzzle[i][1] > puzzle[j][1] {
				// if first pos is right bottom
				area := (((puzzle[i][0] - puzzle[j][0]) + 1) * ((puzzle[i][1] - puzzle[j][1]) + 1))
				// fmt.Println(puzzle[i], puzzle[j], " | Area:", area)
				if area > max_area {
					max_area = area
				}

			}
			// not checking straigth line
		}
	}

	fmt.Println("Max area:", max_area)
}

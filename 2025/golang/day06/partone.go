package main

import (
	"fmt"
	"strconv"
	// "strconv"
	// "strings"
)

func part_one(puzzle [][]string) {

	var total_sum int = 0
	for x := range len(puzzle[0]) {
		var col_sum int = 0
		if string(puzzle[len(puzzle)-1][x]) == "*" {
			col_sum = 1
		}
		for y := range len(puzzle) - 1 {
			// fmt.Println(puzzle[y][x])
			// fmt.Println(puzzle[len(puzzle)-1][x])
			if string(puzzle[len(puzzle)-1][x]) == "*" {
				int_value, _ := strconv.Atoi(puzzle[y][x])
				col_sum *= int_value
			} else if string(puzzle[len(puzzle)-1][x]) == "+" {
				int_value, _ := strconv.Atoi(puzzle[y][x])
				col_sum += int_value
			} else {
				fmt.Println("??", puzzle[y][x])
			}
		}
		total_sum += col_sum
	}
	fmt.Println("Total:", total_sum)
}

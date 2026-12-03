package day03

import "core:fmt"
import "core:slice"


load_data :: proc() -> Mat {
    raw := #load("../../data/2026/day03/input", []u8)

    rows := slice.count(raw, '\n')
    cols, ok := slice.linear_search(raw, '\n')
    if !ok do return {}

    mat := mat_make(rows, cols)

    r, c := 0, 0
    for char in raw {
        if char == '\n' {
            r += 1
            c = 0
        } else {
            mat_set(mat, r, c, char == '#')
            c += 1
        }
    }
    return mat
}

one :: proc(mat: Mat) -> int {
    count := 0
    for row in 0..<mat.rows {
        for col in 0..<mat.cols {
            if !mat_get(mat, row, col) do continue
            for diff in 1..< min(mat.cols - col, mat.rows - row) {
                if mat_get(mat, row, col+diff) && mat_get(mat, row+diff, col) && mat_get(mat, row+diff, col+diff) {
                    count += 1
                }

            }
        }
    }
    return count
}


two :: proc(mat: Mat) -> int {
    count := 0
    for row in 0..<mat.rows {
        for col in 0..<mat.cols {
            if !mat_get(mat, row, col) do continue
            for dx in 1..<(mat.cols - col) {
                for dy in 0..<(mat.rows - row) {
                    a : [2]int = { col          , row           }
                    b : [2]int = { col + dx     , row + dy      }
                    c : [2]int = { col + dx - dy, row + dx + dy }
                    d : [2]int = { col - dy     , row + dx      }

                    if b.x >= mat.cols || c.y >= mat.rows || d.x < 0 do continue

                    if mat_get(mat, a.y, a.x) && mat_get(mat, b.y, b.x) && mat_get(mat, c.y, c.x) && mat_get(mat, d.y, d.x) {
                        count += 1
                    }
                }
            }
        }
    }
    return count
}


main :: proc() {
    mat := load_data()

    fmt.println("Total inline squares:", one(mat))  // 336
    fmt.println("Total rotate squares:", two(mat))  // 1548
}

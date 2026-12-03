package day03

import "core:fmt"


Mat :: struct {
    rows: int,
    cols: int,
    data: []bool,
}

mat_make :: proc(rows: int, cols: int) -> Mat {
    return Mat {
        rows,
        cols,
        make([]bool, cols*rows),
    }
}

mat_get :: proc(mat: Mat, row: int, col: int) -> bool { 
    return mat.data[row*mat.cols + col]
}

mat_set :: proc(mat: Mat, row: int, col: int, value: bool) { 
    mat.data[row*mat.cols + col] = value
}

mat_print :: proc(mat: Mat) {
    for r in 0..<mat.rows {
        for c in 0..<mat.cols {
            fmt.print("# " if mat_get(mat, r, c) else "• ")
        }
        fmt.print('\n')
    }
}


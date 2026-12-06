package day04


import "core:fmt"
import "core:bytes"


load :: proc() -> []u8 {
    return #load("../../data/2026/day04/input", []u8)
}


one :: proc(data: []u8) -> int {
    lines := bytes.split(data, {'\n'})

    total := 0
    buf := make([dynamic]u8)
    defer delete(buf)

    for line in lines[:len(lines)-1] {
        append(&buf, ..line)
        total += solve_line(line, buf[:])
        clear(&buf)
    }

    return total
}


two :: proc(data: []u8) -> int {
    line, _ := bytes.replace_all(data, {'\n'}, {})

    buf := bytes.clone(line)
    defer delete(buf)

    return solve_line(line, buf)
}


solve_line :: proc(line, buffer: []u8) -> int {
    stride := 1
    for i := 0 ; i < len(line) ; i += 1 {
        if line[i] == '?' {
            continue
        } else if buffer[i % stride] == '?' {
            buffer[i % stride] = line[i]
        } else if line[i] == buffer[i % stride] {
            continue
        } else {
            // TODO: don't be lazy
            // stride = i + 1
            stride += 1
            i = 1
            copy(buffer, line)
        }
    }
    return stride

}


main :: proc() {
    data := load()
    fmt.println("Short barcodres:", one(data))
    fmt.println("Long barcode:", two(data))
}

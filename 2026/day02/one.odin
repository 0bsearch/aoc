package day02_1

import "core:fmt"
import "core:os"


read_input :: proc() -> []u8 {
    // path := fmt.tprintf("%v/../../data/2026/day02/input", #directory)
    // data := os.read_entire_file(path, context.allocator) or_else nil
    data := #load("../../data/2026/day02/input")
    return data[:len(data)-1]
}

MOD :: 6
POS := [?]int{
    'r' = 0,
    'o' = 1,
    'y' = 2,
    'g' = 3,
    'b' = 4,
    'v' = 5,
} 


main :: proc() {
    waypoints := read_input()
    //waypoints := transmute([]u8)string("vvvvvv")
    current_pos := POS['r']
    steps := 0
    for waypoint in waypoints {
        next_pos := POS[waypoint]
        diff := (next_pos - current_pos) %% MOD
        steps += diff if diff > 0 else MOD
        current_pos = next_pos
    }

    fmt.println("Total steps:", steps)  // 3914
}

package day02

import "core:fmt"
import "core:os"
import "core:slice"


read_input :: proc() -> []u8 {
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


naive :: proc() {
    waypoints := read_input()
    // waypoints := transmute([]u8)string("roygbvroygbvroygbv")
    counts := make(map[int]int)
    steps := 0
    prev_pos := POS['r']

    for waypoint in waypoints do counts[POS[waypoint]] += 1
    counts[POS['r']] += 1  // red has headstart

    for target in "rvbgyo" {
        pos := POS[target]
        if counts[pos] > 0 {
            // go to new waypoint
            steps += (pos - prev_pos) %% MOD
            counts[pos] -= 1
            prev_pos = pos

            // cycle on same point
            steps += counts[pos] * MOD
        } 
    }
    fmt.println("Total steps reordered:", steps)
}


analytical :: proc() {
    // As we're grouping waypoints, every group will produce 6 steps per waypoint within group.
    // So total is N×MOD + <last id> - MOD?

    last : u8 = 'r'
    waypoints := read_input()
    for target in transmute([]u8)string("oygbvr") {
        if slice.contains(waypoints, target) {
            last = target
            break
        }
    }
    steps := len(waypoints) * MOD + POS[last] - MOD
    fmt.println("Total steps reordered, analytical:", steps)
}


main :: proc() {
    naive()      // 6451
    analytical() // 6451
}

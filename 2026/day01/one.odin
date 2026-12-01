// This code runs with `odin run ... -file`, so #directory is fine.
// Also not much care for mem management, it's short-running script.

package day01_1

import "core:fmt"
import "core:os"
import "core:path/filepath"
import "core:strings"
import "core:slice"
import "core:strconv"

main :: proc() {
    path := fmt.tprintf("%v/../../data/2026/day01/input", #directory)

    data, file_err := os.read_entire_file(path, context.allocator)
    if file_err != nil {
        fmt.println("Got error <%v> when opening file %v", file_err, path)
        os.exit(1)
    }

    text := string(data)
    counts := make(map[int]int)

    for s in strings.split_lines_iterator(&text) {
        number := strconv.parse_int(s) or_break
        counts[number] += 1
    }


    by_value :: proc(a, b: slice.Map_Entry(int, int)) -> bool {
        return a.value < b.value
    }

    entries, err := slice.map_entries(counts) 
    if err != nil do os.exit(1)


    slice.reverse_sort_by(entries, by_value)
    fmt.println(entries[0].key * entries[1].key * entries[2].key)

    slice.reverse(entries)
    fmt.println(entries[0].key * entries[1].key * entries[2].key)
}

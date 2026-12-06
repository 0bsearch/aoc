package day05


import fmt  "core:fmt"
import math "core:math"
import os   "core:os"
import s    "core:strings"
import sc   "core:strconv"


Scalar :: struct { val: uint }
Mul    :: struct { val: uint }
Div    :: struct { val: uint }
Swap   :: struct { from: uint, to: uint }
Oct    :: struct { }
Bksp   :: struct { }

Arg :: union { Scalar, Mul, Div, Swap, Oct, Bksp }


parse_input :: proc() -> (value: []Arg, ok: bool) {
    raw := #load("../../data/2026/day05/input", string)
    raw = s.trim(raw, "\n")
    i := 0
    args := make([]Arg, s.count(raw, "["))

    for raw_cmd in s.split_iterator(&raw, " ") {
        cmd := s.trim(raw_cmd, "[]")

        if cmd == "oct" {
            args[i] = Oct {}
        } else if cmd == "bksp" {
            args[i] = Bksp {}
        } else if s.starts_with(cmd, "*") {
            args[i] = Mul { val = sc.parse_uint(cmd[1:]) or_return }
        } else if s.starts_with(cmd, "/") {
            args[i] = Div { val = sc.parse_uint(cmd[1:]) or_return }
        } else {
            nums := s.split(cmd, "->")
            switch len(nums) {
            case 1:
                args[i] = Scalar { 
                    val = sc.parse_uint(nums[0]) or_return
                }
            case 2:
                args[i] = Swap { from = sc.parse_uint(nums[0]) or_return, to = sc.parse_uint(nums[1]) or_return }
            }
        }
        i += 1
    }
    return args, true
}


press :: proc(head: uint, arg: Arg) -> (res: uint) {
    switch a in arg {
    case Scalar:
        res = head * 10 + a.val
    case Mul:
        res = head * a.val
    case Div:
        res = head / a.val
    case Swap:
        BASE :: 10
        head := head
        remainder : uint = 0
        order : uint = 1
        for {
            head, remainder = math.divmod(head, BASE)
            res += (a.to if remainder == a.from else remainder) * order
            order *= 10
            if head == 0 do break
        }
    case Oct:
        BASE :: 8
        head := head
        remainder : uint = 0
        order : uint = 1
        for head > 0 {
            head, remainder = math.divmod(head, BASE)
            res += remainder * order
            order *= 10
        }
    case Bksp:
        res = head / 10
    }
    return
}


one :: proc() -> (res: uint, ok: bool) {
    args := parse_input() or_return

    results := make(map[uint]struct{})
    base, i, j, k : uint = 0, 0, 0, 0
    results[base] = {}

    // fmt.println("Value\tseen\targs")
    for i_arg in args {
        i = press(base, i_arg)
        // fmt.println(i, "\t", i in results, "\t", i_arg, sep="")
        results[i] = {}

        for j_arg in args {
            j = press(i, j_arg)
            // fmt.println(j, "\t", j in results, "\t", i_arg, j_arg, sep="")
            results[k] = {}

            for k_arg in args {
                k = press(j, k_arg)
                // fmt.println(k, "\t", k in results, "\t", i_arg, j_arg, k_arg, sep="")
                results[k] = {}
            }
        }
    }

    for combo in results do res += combo
    return res, true
}


two :: proc() -> (res: uint, ok: bool) {
    args := parse_input() or_return

    seen := [9999+1]bool{}
    queue := make([dynamic]uint, 0, 1000)
    append(&queue, 0)

    for {
        current, ok := pop_safe(&queue)
        if !ok do break
        seen[current] = true

        for arg in args {
            next := press(current, arg)
            if next < 10_000 && !seen[next] do append(&queue, next)
        }
    }

    for seen, idx in seen {
        val := uint(idx)
        if seen do res += val
    }
    return res, true
}


main :: proc() {
    fmt.println("Total possible 3-combos:", one() or_else 0)  // 21660
    fmt.println("Total possible XXXX combos:", two() or_else 0)  // 41762945
}

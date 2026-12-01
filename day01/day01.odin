package main

import "core:fmt"
import "core:strconv"
import "core:slice"
import "core:strings"
import "core:os"

main :: proc() {
        m := read_file(os.args[1])
        v := find_top_three_values(m)
        v2 := find_bottom_three_values(m)
        sum := v.x * v.y * v.z
        sum2 := v2.x * v2.y * v2.z
        fmt.println(sum)
        fmt.println(sum2)

}

read_file :: proc(filepath: string) -> map[string]int {
        data, err := os.read_entire_file(filepath, context.allocator)
        if err != nil {
                return nil
        }
        defer delete(data, context.allocator)

        m:= make(map[string]int)

        it := string(data)
        for line in strings.split_lines_after_iterator(&it) {
                if line in m {
                        m[line] += 1
                } else {
                        m[strings.clone(line)] = 1
                }
        }
        return m
}

Entry :: struct {
        key: string,
        value: int
}

find_top_three_values :: proc(m: map[string]int) -> Vector3 {
        entries := make([dynamic]Entry, 0, len(m))
        defer delete (entries)
        for k, v in m {
                append(&entries, Entry{k,v})
        }
        slice.sort_by(entries[:], proc(a, b: Entry) -> bool {
                return a.value > b.value
        })
        i : int = 0
        v: [3]int
        for entry in entries {
                if i < 3 {
                        fmt.println(entry.key)
                        n, ok := strconv.parse_int(entry.key)
                        v[i] = n
                        i = i  + 1
                } else {
                        break
                }
        }
        return Vector3(v)
}

find_bottom_three_values :: proc(m: map[string]int) -> Vector3 {
        entries := make([dynamic]Entry, 0, len(m))
        defer delete (entries)
        for k, v in m {
                append(&entries, Entry{k,v})
        }
        slice.sort_by(entries[:], proc(a, b: Entry) -> bool {
                return a.value < b.value
        })
        i : int = 0
        v: [3]int
        for entry in entries {
                if i < 3 {
                        fmt.println(entry.key)
                        n, ok := strconv.parse_int(entry.key)
                        v[i] = n
                        i = i  + 1
                } else {
                        break
                }
        }
        return Vector3(v)
}

Vector3:: distinct [3]int

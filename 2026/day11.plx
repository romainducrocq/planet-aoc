import "libaoc"
use "stdlib"
use "string"

pub fn part_1(none) string {
    acc: i64 = 2026
    loop i: i32 = 0 while i < input_lines() .. ++i {
        s: string = input_text()[i] + 6
        oper: char = ' '
        x: i64 = 0
        if strncmp(s, "acc + ", 6) == 0 {
            s += 6
            x = parse_num(@s)
            oper = '+'
        }
        else {
            x = parse_num(@s)
            s += 6
            oper = '-'
        }
        cond: bool = true
        if strncmp(s, " if acc ", 8) == 0 {
            s += 8
            mode: char = s[]
            if mode == '<' or mode == '>' {
                s += 2
            }
            c: i64 = parse_num(@s)
            if mode == '<' {
                cond = acc < c
            }
            else {
                cond = acc > c
            }
        }
        if s[] ~= nil {
            return nil
        }
        if cond {
            if oper == '+' {
                acc += x
            }
            else {
                acc = x - acc
            }
        }
    }
    return submit(acc)
}

type struc range_t(from: i64, to: i64, next: *struc range_t)

fn insert_range(ref_range: **struc range_t, f: i64, t: i64) none {
    if f > t {
        return none
    }
    loop while ref_range[] ~= nil .. ref_range = @ref_range[][].next {
        if t < ref_range[][].from - 1 {
            break
        }
        if f <= ref_range[][].to + 1 and ref_range[][].from - 1 <= t {
            if f < ref_range[][].from {
                ref_range[][].from = f
            }
            if ref_range[][].to < t {
                ref_range[][].to = t
            }
            loop while ref_range[][].next ~= nil and ref_range[][].next[].from - 1 <= t {
                if ref_range[][].to < ref_range[][].next[].to {
                    ref_range[][].to = ref_range[][].next[].to
                }
                ref_range[][].next = ref_range[][].next[].next
            }
            return none
        }
    }
    range: *struc range_t = cast<*struc range_t>(malloc(sizeof<struc range_t>))
    range[].from = f
    range[].to = t
    range[].next = ref_range[]
    ref_range[] = range
}

pub fn part_2(none) string {
    ranges: *struc range_t = nil
    insert_range(@ranges, 2026, 2026)
    loop i: i32 = input_lines() - 1 while i >= 0 .. --i {
        s: string = input_text()[i] + 6
        oper: char = ' '
        x: i64 = 0
        if strncmp(s, "acc + ", 6) == 0 {
            s += 6
            x = parse_num(@s)
            oper = '+'
        }
        else {
            x = parse_num(@s)
            s += 6
            oper = '-'
        }
        c: i64 = 0
        cond: char = ' '
        if strncmp(s, " if acc ", 8) == 0 {
            s += 8
            cond = s[]
            if cond == '<' or cond == '>' {
                s += 2
            }
            c = parse_num(@s)
        }
        if oper == '+' {
            if cond == ' ' {
                loop item: *struc range_t = ranges while item ~= nil .. item = item[].next {
                    item[].from -= x
                    item[].to -= x
                }
            }
            elif cond == '<' {
                new_ranges: *struc range_t = nil
                loop item: *struc range_t = ranges while item ~= nil .. item = item[].next {
                    new_from: i64 = item[].from - x
                    new_to: i64 = item[].to - x
                    if new_from < c {
                        insert_range(@new_ranges, new_from, ? new_to <= c - 1 then new_to else c - 1)
                    }
                    if c <= item[].to {
                        insert_range(@new_ranges, ? item[].from < c then c else item[].from, item[].to)
                    }
                }
                ranges = new_ranges
            }
            else {
                new_ranges: *struc range_t = nil
                loop item: *struc range_t = ranges while item ~= nil .. item = item[].next {
                    new_from: i64 = item[].from - x
                    new_to: i64 = item[].to - x
                    if c < new_to {
                        insert_range(@new_ranges, ? c + 1 <= new_from then new_from else c + 1, new_to)
                    }
                    if item[].from <= c {
                        insert_range(@new_ranges, item[].from, ? item[].to < c then item[].to else c)
                    }
                }
                ranges = new_ranges
            }
        }
        else {
            if cond == ' ' {
                new_ranges: *struc range_t = nil
                loop item: *struc range_t = ranges while item ~= nil .. item = item[].next {
                    insert_range(@new_ranges, x - item[].to, x - item[].from)
                }
                ranges = new_ranges
            }
            elif cond == '<' {
                new_ranges: *struc range_t = nil
                loop item: *struc range_t = ranges while item ~= nil .. item = item[].next {
                    new_from: i64 = x - item[].to
                    new_to: i64 = x - item[].from
                    if new_from < c {
                        insert_range(@new_ranges, new_from, ? new_to <= c - 1 then new_to else c - 1)
                    }
                    if c <= item[].to {
                        insert_range(@new_ranges, ? item[].from < c then c else item[].from, item[].to)
                    }
                }
                ranges = new_ranges
            }
            else {
                new_ranges: *struc range_t = nil
                loop item: *struc range_t = ranges while item ~= nil .. item = item[].next {
                    new_from: i64 = x - item[].to
                    new_to: i64 = x - item[].from
                    if c < new_to {
                        insert_range(@new_ranges, ? c + 1 <= new_from then new_from else c + 1, new_to)
                    }
                    if item[].from <= c {
                        insert_range(@new_ranges, item[].from, ? item[].to < c then item[].to else c)
                    }
                }
                ranges = new_ranges
            }
        }
    }
    count: i64 = 0
    loop item: *struc range_t = ranges while item ~= nil .. item = item[].next {
        count += item[].to - item[].from + 1
    }
    loop next_range: *struc range_t = ranges while next_range ~= nil .. next_range = next_range[].next {
        prev_range: *struc range_t = next_range
        next_range = next_range[].next
        free(prev_range)
    }
    return submit(count)
}

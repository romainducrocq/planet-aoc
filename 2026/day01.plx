import "libaoc"

pub fn part_1(none) string {
    count: [1000]i32;
    loop i: i32 = 0 while i < 1000 .. ++i {
        count[i] = 0
    }
    loop i: i32 = 0 while i < input_lines() .. ++i {
        s: string = input_text()[i]
        nr: i32 = parse_num(@s)
        count[nr]++
    }
    highest: [3]i64;
    highest_i: [3]i64;
    nr: i32 = 0
    loop i: i32 = 0 while i < 1000 .. ++i {
        c: i32 = count[i]
        hi: i32 = i
        loop j: i32 = 0 while j < nr .. ++j {
            if c > highest[j] {
                h: i32 = highest[j]
                highest[j] = c
                c = h
                h = highest_i[j]
                highest_i[j] = hi
                hi = h
            }
        }
        if nr < 3 {
            highest[nr] = c
            highest_i[nr] = hi
            nr++
        }
    }
    result: i64 = 1
    loop i: i32 = 0 while i < nr .. ++i {
        result *= highest_i[i]
    }
    return submit(result)
}

pub fn part_2(none) string {
    count: [1000]i32;
    loop i: i32 = 0 while i < 1000 .. ++i {
        count[i] = 0
    }
    loop i: i32 = 0 while i < input_lines() .. ++i {
        s: string = input_text()[i]
        nr: i32 = parse_num(@s)
        count[nr]++
    }
    lowest: [3]i64;
    lowest_i: [3]i64;
    nr: i32 = 0
    loop i: i32 = 0 while i < 1000 .. ++i {
        c: i32 = count[i]
        if c ~= 0 {
            hi: i32 = i
            loop j: i32 = 0 while j < nr .. ++j {
                if c < lowest[j] {
                    h: i32 = lowest[j]
                    lowest[j] = c
                    c = h
                    h = lowest_i[j]
                    lowest_i[j] = hi
                    hi = h
                }
            }
            if nr < 3 {
                lowest[nr] = c
                lowest_i[nr] = hi
                nr++
            }
        }
    }
    result: i64 = 1
    loop i: i32 = 0 while i < nr .. ++i {
        result *= lowest_i[i]
    }
    return submit(result)
}

import "libaoc"

pub fn part_1(none) string {
    p: string = "roygbv"
    pos: i64 = 0
    loop s: string = input_text()[0] while s[] ~= nil .. ++s {
        pos++
        loop while p[pos % 6] ~= s[] {
            pos++
        }
    }
    return submit(pos)
}

pub fn part_2(none) string {
    pos: i64 = 0
    last: i32 = 0
    loop i: i32 = 0 while i < 6 .. ++i {
        loop s: string = input_text()[0] while s[] ~= nil .. ++s {
            if s[] == "rvbgyo"[i] {
                pos += 6 - (i - last)
                last = i
            }
        }
    }
    return submit(pos)
}

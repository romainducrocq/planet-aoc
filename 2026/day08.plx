import "libaoc"
use "string"

passw: [2000]char;

pub fn part_1(none) string {
    strcpy(passw, strstr(input_text()[0], ": ") + 2)
    s: string = strstr(input_text()[1], ": ") + 2
    start: i32 = parse_num(@s)
    s = strstr(input_text()[2], ": ") + 2
    length: i32 = parse_num(@s)
    l: i32 = strlen(passw)
    j: i32 = l
    step: i32 = 1
    loop while l < start + length {
        loop k: i32 = 0 while k < step .. ++k {
            passw[j++] = passw[2 * step - k - 2]
        }
        passw[j] = nil
        l += step
        step++
    }
    return submit_text(@passw[start - 1], length)
}

fn isqrt(v: i64) i64 {
    d: i64 = 1
    loop while v >= d {
        d <<= 2
    }
    d >>= 2
    result: i64 = 0
    loop while d ~= 0 .. d >>= 2 {
        if v >= result + d {
            v -= result + d
            result += 2 * d
        }
        result >>= 1
    }
    return result
}

pub fn part_2(none) string {
    strcpy(passw, strstr(input_text()[0], ": ") + 2)
    s: string = strstr(input_text()[1], ": ") + 2
    start: i64 = parse_num(@s) + 100000000000000l
    s = strstr(input_text()[2], ": ") + 2
    length: i64 = parse_num(@s)
    passw_len: i64 = strlen(passw)
    passw2: [100]char;
    loop i: i64 = 0 while i < length .. ++i {
        j: i64 = start + i - 1
        loop while j >= passw_len {
            s: i64 = (isqrt(8 * (j - passw_len) + 1) - 1) / 2
            p: i64 = passw_len + s * (s + 1) / 2
            j = 2 * s - (j - p)
        }
        passw2[i] = passw[j]
    }
    return submit_text(passw2, length)
}

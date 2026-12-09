import "libaoc"
use "ctype"
use "stdio"
use "stdlib"
use "string"
use "time"

# Submit solution ======================================================================================================

m4_define(`SOLUTION_LEN', `128')m4_dnl
solution: [SOLUTION_LEN]char = $(0)

pub fn submit(val: i64) string {
    ltostr(solution, val)
    return solution
}

pub fn submit_coord(x: i32, y: i32) string {
    strx: [32]char = $(0)
    stry: [32]char = $(0)
    ltostr(strx, x)
    ltostr(stry, y)
    snprint(solution, SOLUTION_LEN, fmt3(strx, ",", stry))
    return solution
}

pub fn submit_text(str: string, len: u32) string {
    len = ? len == 0 or len >= SOLUTION_LEN then SOLUTION_LEN else len + 1
    snprint(solution, len, str)
    return solution
}

pub fn you_saved_christmas(none) none {
    rawtime: u64;
    timeinfo: *struc tm = nil
    timebuf: [80]char = $(nil)

    time(@rawtime)
    timeinfo = localtime(@rawtime)
    strftime(timebuf, 80, "%x at %I:%M%p", timeinfo)
    print(fmt3("You saved Christmas on ", timebuf, "!\n"))

    exit(0)
}

# Read puzzle input ====================================================================================================

type struc PuzzleInput(lines: i32, width: i32, buf: string, text: *string)
input: struc PuzzleInput = $(nil)

pub fn input_lines(none) i32 { return input.lines }
pub fn input_width(none) i32 { return input.width }
pub fn input_text(none) *string { return input.text }
pub fn input_dd(i: i32, j: i32) char {
    return ? i >= 0 and i < input.lines and j >= 0 and j < input.width then input.text[i][j] else ' '
}

pub fn puzzle_close(none) none {
    input.lines = 0
    input.width = 0
    if input.text {
        free(input.text)
        input.text = nil
    }
    if input.buf {
        free(input.buf)
        input.buf = nil
    }
}

pub fn puzzle_read(filename: string) i32 {
    puzzle_close()
    file: *struc FILE = fopen(filename, "r")
    if file == nil {
        return 1
    }
    fseek(file, 0, get_SEEK_END())
    len: i32 = ftell(file)
    fseek(file, 0, get_SEEK_SET())
    input.buf = cast<string>(malloc(sizeof<char> * len + 1))
    fread(input.buf, 1, len, file)
    fclose(file)
    input.buf[len] = nil
    loop i: i32 = 0 while i < len .. ++i {
        if input.buf[i] == '\n' {
            input.lines++
        }
    }
    input.text = cast<*string>(malloc(input.lines * sizeof<string>))
    str: string = input.buf
    loop i: i32 = 0 while i < input.lines .. ++i {
        input.text[i] = str
        j: i32 = 0
        loop while str[] ~= '\n' {
            if str[] == '\r' {
                str[] = nil
            }
            else {
                j++
            }
            str++
        }
        if j > input.width {
            input.width = j
        }
        str++[] = nil
    }
    return 0
}

# Helpers ==============================================================================================================

pub fn gcd(a: i64, b: i64) i64 {
    loop while a ~= 0 {
        c: i64 = b % a
        b = a
        a = c
    }
    return b
}

pub fn octal(i: i32) i64 {
    v: i64 = 0
    p10: i64 = 1
    loop while i ~= 0 {
        v += (i % 8) * p10
        p10 *= 10
        i /= 8
    }
    return v
}

pub fn parse_num(str: *string) i64 {
    sign: i32 = 1
    if str[][] == '-' {
        sign = -1
        (str[])++
    }
    value: i64 = 0
    loop while isdigit(str[][]) .. ++(str[]) {
        value = 10 * value + str[][] - '0'
    }
    return sign * value
}

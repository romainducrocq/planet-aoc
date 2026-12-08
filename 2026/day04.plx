import "libaoc"
use "string"

pub fn part_1(none) string {
    count: i32 = 0
    loop i: i32 = 0 while i < input_lines() .. ++i {
        s: string = input_text()[i]
        l: i32 = strlen(s)
        loop j: i32 = 1 while j <= l .. ++j {
            good: bool = true
            pattern: [8]char;
            loop k: i32 = 0 while k < j .. ++k {
                pattern[k] = '?'
            }
            loop k: i32 = 0 while k < l .. ++k {
                if s[k] == '?';
                elif pattern[k % j] == '?' {
                    pattern[k % j] = s[k]
                }
                elif pattern[k % j] ~= s[k] {
                    good = false
                    break
                }
            }
            if good {
                count += j
                break
            }
        }
    }
    return submit(count)
}

pub fn part_2(none) string {
    k: i32 = 0
    in: [20000]char;
    loop i: i32 = 0 while i < input_lines() .. ++i {
        loop s: string = input_text()[i] while s[] ~= nil .. ++s {
            in[k++] = s[]
        }
    }
    loop j: i32 = 1 while j <= 20000 .. ++j {
        good: i32 = true
        pattern: [20000]char;
        loop k: i32 = 0 while k < j .. ++k {
            pattern[k] = '?'
        }
        loop k: i32 = 0 while k < 20000 .. ++k {
            if in[k] == '?';
            elif pattern[k % j] == '?' {
                pattern[k % j] = in[k]
            }
            elif pattern[k % j] ~= in[k] {
                good = false
                break
            }
        }
        if good {
            return submit(j)
        }
    }
    return nil
}

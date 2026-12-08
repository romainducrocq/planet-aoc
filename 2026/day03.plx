import "libaoc"

pub fn part_1(none) string {
    count: i64 = 0
    loop i: i32 = 0 while i < input_lines() .. ++i {
        loop j: i32 = 0 while j < input_width() .. ++j {
            if input_text()[i][j] == '#' {
                loop k: i32 = 1 while i + k < input_lines() and j + k < input_width() .. ++k {
                    if (input_text()[i + k][j] == '#' and input_text()[i][j + k] == '#'
                        and input_text()[i + k][j + k] == '#') {
                        count++
                    }
                }
            }
        }
    }
    return submit(count)
}

pub fn part_2(none) string {
    count: i64 = 0
    loop i: i32 = 0 while i < input_lines() .. ++i {
        loop j: i32 = 0 while j < input_width() .. ++j {
            loop k: i32 = 1 while i + k < input_lines() and j + k < input_width() .. ++k {
                loop l: i32 = 0 while l < k .. ++l {
                    if (input_text()[i + l][j] == '#' and input_text()[i + k][j + l] == '#'
                        and input_text()[i + k - l][j + k] == '#' and input_text()[i][j + k - l] == '#') {
                        count++
                    }
                }
            }
        }
    }
    return submit(count)
}

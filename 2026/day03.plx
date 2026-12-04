import "libaoc"

pub fn part_1(none) i64 {
    count: i64 = 0
    loop i: i32 = 0 while i < input.lines .. ++i {
        loop j: i32 = 0 while j < input.width .. ++j {
            if input.text[i][j] == '#' {
                loop k: i32 = 1 while i + k < input.lines and j + k < input.width .. ++k {
                    if input.text[i + k][j] == '#' and input.text[i][j + k] == '#' and input.text[i + k][j + k] == '#' {
                        count++
                    }
                }
            }
        }
    }
    return count
}

pub fn part_2(none) i64 {
    count: i64 = 0
    loop i: i32 = 0 while i < input.lines .. ++i {
        loop j: i32 = 0 while j < input.width .. ++j {
            loop k: i32 = 1 while i + k < input.lines and j + k < input.width .. ++k {
                loop l: i32 = 0 while l < k .. ++l {
                    if (input.text[i + l][j] == '#' and input.text[i + k][j + l] == '#'
                        and input.text[i + k - l][j + k] == '#' and input.text[i][j + k - l] == '#') {
                        count++
                    }
                }
            }
        }
    }
    return count
}

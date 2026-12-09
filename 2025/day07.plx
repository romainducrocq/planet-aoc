
import "libaoc"

pub fn part_1(none) string {
    count: i64 = 0
    loop j: i32 = 0 while j < input_width() .. ++j {
        if input_text()[0][j] == 'S' {
            input_text()[1][j] = '|'
            break
        }
    }
    loop i: i32 = 1 while i + 1 < input_lines() .. ++i {
        loop j: i32 = 1 while j + 1 < input_width() .. ++j {
            if input_text()[i][j] == '|' {
                if input_text()[i + 1][j] == '^' {
                    count++
                    input_text()[i + 1][j - 1] = '|'
                    input_text()[i + 1][j + 1] = '|'
                }
                else {
                    input_text()[i + 1][j] = '|'
                }
            }
        }
    }
    return submit(count)
}

pub fn part_2(none) string {
    beams: [200]i64;
    loop j: i32 = 0 while j < input_width() .. ++j {
        beams[j] = 0
    }
    loop j: i32 = 0 while j < input_width() .. ++j {
        if input_text()[0][j] == 'S' {
            beams[j] = 1
            break
        }
    }
    count: i64;
    loop i: i32 = 2 while i < input_lines() .. i += 2 {
        next_beams: [200]i64;
        loop j: i32 = 0 while j < input_width() .. ++j {
            next_beams[j] = 0
        }
        loop j: i32 = 0 while j < input_width() .. ++j {
            if beams[j] > 0 {
                if input_text()[i][j] == '^' {
                    next_beams[j - 1] += beams[j]
                    next_beams[j + 1] += beams[j]
                }
                else {
                    next_beams[j] += beams[j]
                }
            }
        }
        loop j: i32 = 0 while j < input_width() .. ++j {
            beams[j] = next_beams[j]
        }
        count = 0
        loop j: i32 = 0 while j < input_width() .. ++j {
            count += beams[j]
        }
    }
    return submit(count)
}

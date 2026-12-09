import "libaoc"

pub fn part_1(none) string {
    removable: i32 = 0
    loop i: i32 = 0 while i < input_lines() .. ++i {
        loop j: i32 = 0 while j < input_width() .. ++j {
            if input_text()[i][j] == '@' {
                count: i32 = 0
                loop i1: i32 = -1 while i1 <= 1 .. ++i1 {
                    loop j1: i32 = -1 while j1 <= 1 .. ++j1 {
                        if input_dd(i + i1, j + j1) == '@' {
                            count++
                        }
                    }
                }
                if count < 5 {
                    removable++
                }
            }
        }
    }
    return submit(removable)
}

pub fn part_2(none) string {
    removable: i32 = 0
    loop go: bool = true while go {
        go = false
        loop i: i32 = 0 while i < input_lines() .. ++i {
            loop j: i32 = 0 while j < input_width() .. ++j {
                if input_text()[i][j] == '@' {
                    count: i32 = 0
                    loop i1: i32 = -1 while i1 <= 1 .. ++i1 {
                        loop j1: i32 = -1 while j1 <= 1 .. ++j1 {
                            if input_dd(i + i1, j + j1) == '@' {
                                count++
                            }
                        }
                    }
                    if count < 5 {
                        go = true
                        input_text()[i][j] = 'x'
                        removable++
                    }
                }
            }
        }
    }
    return submit(removable)
}

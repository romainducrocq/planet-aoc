import "libaoc"
use "stdlib"

fn calculate(none) i64 {
    cost: i64 = 0
    loop i: i32 = 0 while i < input_lines() .. ++i {
        loop j: i32 = 0 while j < input_width() .. ++j {
            factor: i64 = 1 + i + j * 1000
            match input_text()[i][j] {
                -> '|' {
                    cost += factor * 2
                    break
                }
                -> '-' {
                    cost += factor * 3
                    break
                }
                -> 'F' {
                    cost += factor * 5
                    break
                }
                -> '7' {
                    cost += factor * 7
                    break
                }
                -> 'L' {
                    cost += factor * 11
                    break
                }
                -> 'J' {
                    cost += factor * 13
                    break
                }
            }
        }
    }
    return cost
}

pub fn part_1(none) string {
    loop more: bool = true while more {
        more = false
        loop i: i32 = 0 while i < input_lines() .. ++i {
            loop j: i32 = 0 while j < input_width() .. ++j {
                if input_text()[i][j] == '.' {
                    t: char = ? i == 0 then '#' else input_text()[i - 1][j]
                    a: char = (? t == 'L' or t == 'J' or t == '-' or t == '#'
                        then '#' else ? t == '7' or t == 'F' or t == '|' then '|' else '.')
                    t = ? j == input_width() - 1 then '#' else input_text()[i][j + 1]
                    r: char = (? t == 'F' or t == 'L' or t == '|' or t == '#'
                        then '#' else ? t == 'J' or t == '7' or t == '-' then '-' else '.')
                    t = ? i == input_lines() - 1 then '#' else input_text()[i + 1][j]
                    b: char = (? t == '7' or t == 'F' or t == '-' or t == '#'
                        then '#' else ? t == 'L' or t == 'J' or t == '|' then '|' else '.')
                    t = ? j == 0 then '#' else input_text()[i][j - 1]
                    l: char = (? t == 'J' or t == '7' or t == '|' or t == '#'
                        then '#' else ? t == 'F' or t == 'L' or t == '-' then '-' else '.')
                    if a == '#' and r ~= '#' and b ~= '#' and l == '#' {
                        input_text()[i][j] = 'F'
                        more = true
                    }
                    elif a == '#' and r == '#' and b ~= '#' and l ~= '#' {
                        input_text()[i][j] = '7'
                        more = true
                    }
                    elif a ~= '#' and r == '#' and b == '#' and l ~= '#' {
                        input_text()[i][j] = 'J'
                        more = true
                    }
                    elif a ~= '#' and r ~= '#' and b == '#' and l == '#' {
                        input_text()[i][j] = 'L'
                        more = true
                    }
                    elif a == '#' and r ~= '#' and b == '#' and l ~= '#' {
                        input_text()[i][j] = '-'
                        more = true
                    }
                    elif a ~= '#' and r == '#' and b ~= '#' and l == '#' {
                        input_text()[i][j] = '|'
                        more = true
                    }
                    elif b == '|' and r == '-' {
                        input_text()[i][j] = 'F'
                        more = true
                    }
                    elif l == '-' and b == '|' {
                        input_text()[i][j] = '7'
                        more = true
                    }
                    elif a == '|' and l == '-' {
                        input_text()[i][j] = 'J'
                        more = true
                    }
                    elif r == '-' and a == '|' {
                        input_text()[i][j] = 'L'
                        more = true
                    }
                    elif r == '-' and l == '-' {
                        input_text()[i][j] = '-'
                        more = true
                    }
                    elif a == '|' and b == '|' {
                        input_text()[i][j] = '|'
                        more = true
                    }
                }
            }
        }
    }
    return submit(calculate())
}

cost: i64 = 0
next: i32 = 0
v: [141][140]i32;
matched: [4900]i32;

fn resolve(i: i32) i32 {
    loop while matched[i] ~= i {
        i = matched[i]
    }
    return i
}

fn find(i: i32, j: i32, vl: i32) none {
    if ++j == input_width() {
        j = 0
        vl = -1
        if ++i == input_lines() {
            cost = calculate()
            return none
        }
    }
    if i == input_lines() - 1 and j == input_width() - 1 {
        cost = calculate()
        return none
    }
    t: char = ? i == 0 then '#' else input_text()[i - 1][j]
    a: char = (? t == 'L' or t == 'J' or t == '-' or t == '#'
        then '#' else ? t == '7' or t == 'F' or t == '|' then '|' else '.')
    t = ? j == 0 then '#' else input_text()[i][j - 1]
    l: char = (? t == 'J' or t == '7' or t == '|' or t == '#'
        then '#' else ? t == 'F' or t == 'L' or t == '-' then '-' else '.')
    if a == '.' or (a == '#') ~= (v[i][j] == -1) or l == '.' or (l == '#') ~= (vl == -1) {
        exit(1)
    }
    if input_text()[i][j] == '#' {
        v[i + 1][j] = -1
        find(i, j, -1)
        return none
    }
    if input_text()[i][j] == 'F' {
        matched[next] = next
        v[i + 1][j] = next
        vl = next
        next++
        find(i, j, vl)
        next--
        return none
    }
    if input_text()[i][j] == '7' {
        v[i + 1][j] = vl
        find(i, j, -1)
        return none
    }
    if input_text()[i][j] == '-' {
        v[i + 1][j] = -1
        find(i, j, vl)
        return none
    }
    if input_text()[i][j] == '|' {
        v[i + 1][j] = v[i][j]
        find(i, j, -1)
        return none
    }
    if input_text()[i][j] == 'L' {
        v[i + 1][j] = -1
        find(i, j, v[i][j])
        return none
    }
    if input_text()[i][j] == 'J' {
        v[i + 1][j] = -1
        rvl: i32 = resolve(vl)
        rva: i32 = resolve(v[i][j])
        if rvl < rva {
            matched[rva] = rvl
            find(i, j, -1)
            matched[rva] = rva
        }
        elif rva < rvl {
            matched[rvl] = rva
            find(i, j, -1)
            matched[rvl] = rvl
        }
        return none
    }
    t = ? j == input_width() - 1 then '#' else input_text()[i][j + 1]
    r: char = (? t == 'F' or t == 'L' or t == '|' or t == '#'
        then '#' else ? t == 'J' or t == '7' or t == '-' then '-' else '.')
    t = ? i == input_lines() - 1 then '#' else input_text()[i + 1][j]
    b: char = (? t == '7' or t == 'F' or t == '-' or t == '#'
        then '#' else ? t == 'L' or t == 'J' or t == '|' then '|' else '.')
    if vl == -1 {
        if v[i][j] == -1 {
            if r ~= '#' and b ~= '#' {
                input_text()[i][j] = 'F'
                matched[next] = next
                v[i + 1][j] = next
                vl = next
                next++
                find(i, j, vl)
                next--
            }
        }
        else {
            if b ~= '#' and r ~= '-' {
                input_text()[i][j] = '|'
                v[i + 1][j] = v[i][j]
                find(i, j, -1)
            }
            if b ~= '|' and r ~= '#' {
                input_text()[i][j] = 'L'
                v[i + 1][j] = -1
                find(i, j, v[i][j])
            }
        }
    }
    else {
        if v[i][j] == -1 {
            if b ~= '#' and r ~= '-' {
                input_text()[i][j] = '7'
                v[i + 1][j] = vl
                find(i, j, -1)
            }
            if b ~= '|' and r ~= '#' {
                input_text()[i][j] = '-'
                v[i + 1][j] = -1
                find(i, j, vl)
            }
        }
        else {
            if r ~= '-' and b ~= '|' {
                input_text()[i][j] = 'J'
                v[i + 1][j] = -1
                rvl: i32 = resolve(vl)
                rva: i32 = resolve(v[i][j])
                if rvl < rva {
                    matched[rva] = rvl
                    find(i, j, -1)
                    matched[rva] = rva
                }
                elif rva < rvl {
                    matched[rvl] = rva
                    find(i, j, -1)
                    matched[rvl] = rvl
                }
            }
        }
    }
    input_text()[i][j] = '.'
}

pub fn part_2(none) string {
    loop j: i32 = 0 while j < input_width() .. ++j {
        v[0][j] = -1
    }
    find(-1, input_width() - 1, -1)
    return submit(cost)
}

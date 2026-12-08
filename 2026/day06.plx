import "libaoc"

type struc vertex_t(to: [4]i32, nr_to: i32, used: bool)

square: [41][41]i32;
vertex: [2027]struc vertex_t;

fn have_edge(v1: i32, v2: i32) bool {
    loop i: i32 = 0 while i < vertex[v1].nr_to .. ++i {
        if vertex[v1].to[i] == v2 {
            return true
        }
    }
    return false
}

pub fn part_1(none) string {
    loop i: i32 = 0 while i < 2027 .. ++i {
        vertex[i].nr_to = 0
    }
    loop i: i32 = 0 while i < input_lines() .. ++i {
        s: string = input_text()[i]
        v1: i32 = parse_num(@s)
        loop while s[] == '-' or s[] == ',' {
            s++
            v2: i32 = parse_num(@s)
            vertex[v1].to[vertex[v1].nr_to++] = v2
            vertex[v2].to[vertex[v2].nr_to++] = v1
        }
    }

    loop i: i32 = 0 while i < 2027 .. ++i {
        vertex[i].used = false
    }
    loop v: i32 = 0 while v < 2027 .. ++v {
        if vertex[v].nr_to == 2 {
            square[0][0] = v
            vertex[v].used = true
            break
        }
    }
    loop j: i32 = 1 while j < 41 .. ++j {
        loop v: i32 = 0 while v < 2027 .. ++v {
            if vertex[v].nr_to == (? j == 40 then 2 else 3) and not vertex[v].used and have_edge(v, square[0][j - 1]) {
                square[0][j] = v
                vertex[v].used = true
                break
            }
        }
    }
    loop i: i32 = 1 while i < 41 .. ++i {
        loop j: i32 = 0 while j < 41 .. ++j {
            loop v: i32 = 0 while v < 2027 .. ++v {
                if not vertex[v].used and have_edge(v, square[i - 1][j]) {
                    square[i][j] = v
                    vertex[v].used = true
                    break
                }
            }
        }
    }

    return submit(square[20][20])
}

pub fn part_2(none) string {
    p_x: [4]i32;
    p_y: [4]i32;
    loop x: i32 = 0 while x < 41 .. ++x {
        loop y: i32 = 0 while y < 41 .. ++y {
            id: i32 = square[x][y]
            if id == 2026 {
                p_x[0] = x
                p_y[0] = y
            }
            elif 0 < id and id < 4 {
                p_x[id] = x
                p_y[id] = y
            }
        }
    }
    dx_1_2: i32 = 29 - 47
    dy_1_2: i32 = 59 - 30
    dx_1_3: i32 = 56 - 47
    dy_1_3: i32 = 35 - 30
    dx: i32 = dx_1_2 / (p_x[2] - p_x[1])
    dy: i32 = dy_1_3 / (p_y[3] - p_y[1])
    if (dx * (p_x[2] - p_x[1]) == dx_1_2 and dy * (p_y[2] - p_y[1]) == dy_1_2 and dx * (p_x[3] - p_x[1]) == dx_1_3
        and dy * (p_y[3] - p_y[1]) == dy_1_3) {
        return submit_coord(47 + dx * (p_x[0] - p_x[1]), 30 + dy * (p_y[0] - p_y[1]))
    }
    dx = dx_1_2 / (p_y[2] - p_y[1])
    dy = dy_1_3 / (p_x[3] - p_x[1])
    if (dx * (p_y[2] - p_y[1]) == dx_1_2 and dy * (p_x[2] - p_x[1]) == dy_1_2 and dx * (p_y[3] - p_y[1]) == dx_1_3
        and dy * (p_x[3] - p_x[1]) == dy_1_3) {
        return submit_coord(47 + dx * (p_y[0] - p_y[1]), 30 + dy * (p_x[0] - p_x[1]))
    }
    return nil
}

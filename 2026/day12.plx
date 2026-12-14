import "libaoc"
use "string"

pub fn part_1(none) string {
    size: i32 = strlen(input_text()[2])
    h: i32 = 5 + 2 * size
    nr_rooms: i32 = (input_lines() + 2) / h
    lookup: [128]i32;
    loop i: i32 = 0 while i < 128 .. ++i {
        lookup[i] = -1
    }
    loop i: i32 = 0 while i < nr_rooms .. ++i {
        lookup[cast<i32>(input_text()[h * i][6])] = i
    }
    mundane: [40][4][4]i64;
    loop r: i32 = 0 while r < nr_rooms .. ++r {
        loop k: i32 = 0 while k < 4 .. ++k {
            field: [21][21]char;
            dist: [21][21]i32;
            loop x: i32 = 0 while x < size + 2 .. ++x {
                loop y: i32 = 0 while y < size + 2 .. ++y {
                    field[x][y] = '#'
                    dist[x][y] = 10000
                }
            }
            offset: i32 = 3 + size + r * h
            loop x: i32 = 0 while x < size .. ++x {
                loop y: i32 = 0 while y < size .. ++y {
                    field[x + 1][y + 1] = input_text()[offset + y][x]
                }
            }
            if k == 0 { dist[1][1 + size / 2] = 0 }
            elif k == 1 { dist[size][1 + size / 2] = 0 }
            elif k == 2 { dist[1 + size / 2][1] = 0 }
            elif k == 3 { dist[1 + size / 2][size] = 0 }
            loop more: bool = true while more {
                more = false
                loop x: i32 = 1 while x < size + 1 .. ++x {
                    loop y: i32 = 1 while y < size + 1 .. ++y {
                        if field[x][y] == '.' {
                            min: i32 = dist[x][y]
                            v: i32;
                            v = dist[x + 1][y] + 1
                            if v < min {
                                min = v
                                more = true
                            }
                            v = dist[x - 1][y] + 1
                            if v < min {
                                min = v
                                more = true
                            }
                            v = dist[x][y + 1] + 1
                            if v < min {
                                min = v
                                more = true
                            }
                            v = dist[x][y - 1] + 1
                            if v < min {
                                min = v
                                more = true
                            }
                            dist[x][y] = min
                        }
                    }
                }
            }
            mundane[r][k][0] = 1 + dist[1][1 + size / 2]
            mundane[r][k][1] = 1 + dist[size][1 + size / 2]
            mundane[r][k][2] = 1 + dist[1 + size / 2][1]
            mundane[r][k][3] = 1 + dist[1 + size / 2][size]
        }
    }
    cur: [40][4][4]i64;
    loop r: i32 = 0 while r < nr_rooms .. ++r {
        loop i: i32 = 0 while i < 4 .. ++i {
            loop j: i32 = 0 while j < 4 .. ++j {
                cur[r][i][j] = ? mundane[r][i][j] >= 10000 then -1 else mundane[r][i][j] - 1
            }
        }
    }
    loop l: i32 = 0 while l <= 8 .. ++l {
        next: [40][4][4]i64;
        loop r: i32 = 0 while r < nr_rooms .. ++r {
            loop k: i32 = 0 while k < 4 .. ++k {
                dh: [22][22]i64;
                dv: [22][22]i64;
                loop x: i32 = 0 while x < 22 .. ++x {
                    loop y: i32 = 0 while y < 22 .. ++y {
                        dh[x][y] = dv[x][y] = -1
                    }
                }
                if k == 0 { dh[0][size / 2] = 0 }
                elif k == 1 { dh[size][size / 2] = 0 }
                elif k == 2 { dv[size / 2][0] = 0 }
                elif k == 3 { dv[size / 2][size] = 0 }
                loop more: bool = true while more {
                    more = false
                    loop y: i32 = 0 while y < size .. ++y {
                        loop x: i32 = 0 while x < size .. ++x {
                            o: i32 = lookup[cast<i32>(input_text()[h * r + 2 + y][x])]
                            loop f: i32 = 0 while f < 4 .. ++f {
                                df: *i64 = (? f == 0 then @dh[x][y]
                                    else ? f == 1 then @dh[x + 1][y]
                                        else ? f == 2 then @dv[x][y]
                                            else @dv[x][y + 1])
                                if df[] ~= -1 {
                                    loop t: i32 = 0 while t < 4 .. ++t {
                                        if f ~= t {
                                            dt: *i64 = (? t == 0 then @dh[x][y]
                                                else ? t == 1 then @dh[x + 1][y]
                                                    else ? t == 2 then @dv[x][y]
                                                        else @dv[x][y + 1])
                                            v: i64 = cur[o][t][f]
                                            if v ~= -1 and (dt[] == -1 or v + df[] + 1 < dt[]) {
                                                dt[] = v + df[] + 1
                                                more = true
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                next[r][k][0] = dh[0][size / 2]
                next[r][k][1] = dh[size][size / 2]
                next[r][k][2] = dv[size / 2][0]
                next[r][k][3] = dv[size / 2][size]
            }
        }
        loop r: i32 = 0 while r < nr_rooms .. ++r {
            loop i: i32 = 0 while i < 4 .. ++i {
                loop j: i32 = 0 while j < 4 .. ++j {
                    cur[r][i][j] = ? next[r][i][j] == -1 then -1 else next[r][i][j] - 1
                }
            }
        }
    }
    t_r: i32 = lookup['T']
    return submit(cur[t_r][0][1])
}

pub fn part_2(none) string {
    you_saved_christmas()
    return nil
}

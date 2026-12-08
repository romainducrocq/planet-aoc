import "libaoc"
use "stdlib"
use "string"

fn coordfor(name: string, x: *i32, y: *i32) none {
    len: i32 = strlen(name)
    loop i: i32 = 0 while i < input_lines() .. ++i {
        s: string = input_text()[i]
        if s[len] == ' ' and strncmp(s, name, len) == 0 {
            s += len + 4
            if strncmp(s, "between ", 8) == 0 {
                s += 8
                fname: [20]char;
                i: i32 = 0
                loop while 'A' <= s[] and s[] <= 'Z' {
                    fname[i++] = s++[]
                }
                fname[i] = nil
                fx: i32;
                fy: i32;
                coordfor(fname, @fx, @fy)
                s += 5
                sname: [20]char;
                i = 0
                loop while 'A' <= s[] and s[] <= 'Z' {
                    sname[i++] = s++[]
                }
                sname[i] = nil
                sx: i32;
                sy: i32;
                coordfor(sname, @sx, @sy)
                x[] = (fx + sx) / 2
                y[] = (fy + sy) / 2
            }
            elif s[] == '+' or s[] == '-' {
                if s[] == '+' {
                    s++
                }
                dx: i32 = parse_num(@s)
                s++
                if s[] == '+' {
                    s++
                }
                dy: i32 = parse_num(@s)
                s += 6
                fname: [20]char;
                i: i32 = 0
                loop while 'A' <= s[] and s[] <= 'Z' {
                    fname[i++] = s++[]
                }
                fname[i] = nil
                fx: i32;
                fy: i32;
                coordfor(fname, @fx, @fy)
                x[] = dx + fx
                y[] = dy + fy
            }
            elif strncmp(s, "at ", 3) == 0 {
                s += 3
                x[] = parse_num(@s)
                s++
                y[] = parse_num(@s)
            }
            else {
                exit(1)
            }
            return none
        }
    }
    exit(1)
}

pub fn part_1(none) string {
    x: i32;
    y: i32;
    coordfor("SHOVEL", @x, @y)
    return submit_coord(x, y)
}

nr_vars: i32 = 0
vars: [2000][20]char;

fn varnr(name: string) i32 {
    loop i: i32 = 0 while i < nr_vars .. ++i {
        if strcmp(vars[i], name) == 0 {
            return i
        }
    }
    strcpy(vars[nr_vars++], name)
    return nr_vars - 1
}

fn parse_var(ref_s: *string, x: *i64, y: *i64) i32 {
    s: string = ref_s[]
    name: [20]char;
    i: i32 = 0
    loop while 'A' <= s[] and s[] <= 'Z' {
        name[i++] = s++[]
    }
    name[i] = nil
    ref_s[] = s
    return varnr(name)
}

fn mgcd(a: i64, b: i64) i64 {
    if a < 0 {
        a = -a
    }
    if b < 0 {
        b = -b
    }
    if a == 0 {
        return b
    }
    if b == 0 {
        return a
    }
    return gcd(a, b)
}

pub fn part_2(none) string {
    mat: [1000][1000]i64;
    c_x: [1000]i64;
    c_y: [1000]i64;
    cleared: [1000]i32;
    loop e: i32 = 0 while e < 1000 .. ++e {
        loop v: i32 = 0 while v < 1000 .. ++v {
            mat[e][v] = 0
        }
        c_x[e] = 0
        c_y[e] = 0
        cleared[e] = 0
    }
    varnr("X")
    nr_equations: i32 = 0
    loop i: i32 = 0 while i < input_lines() .. ++i {
        s: string = input_text()[i]
        x1: i64;
        y1: i64;
        v1: i32 = parse_var(@s, @x1, @y1)
        s += 4
        if strncmp(s, "between ", 8) == 0 {
            s += 8
            x2: i64;
            y2: i64;
            v2: i32 = parse_var(@s, @x2, @y2)
            s += 5
            x3: i64;
            y3: i64;
            v3: i32 = parse_var(@s, @x3, @y3)
            if v1 ~= -1 or v2 ~= -1 or v3 ~= -1 {
                if v1 ~= -1 {
                    mat[nr_equations][v1] = -2
                }
                else {
                    c_x[nr_equations] -= 2 * x1
                    c_y[nr_equations] -= 2 * y1
                }
                if v2 ~= -1 {
                    mat[nr_equations][v2] = 1
                }
                else {
                    c_x[nr_equations] += x2
                    c_y[nr_equations] += y2
                }
                if v3 ~= -1 {
                    mat[nr_equations][v3] = 1
                }
                else {
                    c_x[nr_equations] += x2
                    c_y[nr_equations] += y2
                }
                nr_equations++
            }
        }
        elif s[] == '+' or s[] == '-' {
            if s[] == '+' {
                s++
            }
            dx: i32 = parse_num(@s)
            s++
            if s[] == '+' {
                s++
            }
            dy: i32 = parse_num(@s)
            s += 6
            x2: i64;
            y2: i64;
            v2: i32 = parse_var(@s, @x2, @y2)
            if v1 ~= -1 and v2 ~= -1 {
                mat[nr_equations][v1] = -1
                mat[nr_equations][v2] = 1
                c_x[nr_equations] = -dx
                c_y[nr_equations] = -dy
                nr_equations++
            }
        }
        elif strncmp(s, "at ", 3) == 0 {
            s += 3
            x: i32 = parse_num(@s)
            s++
            y: i32 = parse_num(@s)
            mat[nr_equations][v1] = 1
            c_x[nr_equations] = x
            c_y[nr_equations] = y
            nr_equations++
        }
        if s[] ~= 0 {
            exit(1)
        }
    }
    loop v: i32 = 0 while v < nr_vars .. ++v {
        loop e1: i32 = 0 while e1 < nr_equations .. ++e1 {
            if not cleared[e1] and mat[e1][v] ~= 0 {
                cleared[e1] = 1
                loop e2: i32 = 0 while e2 < nr_equations .. ++e2 {
                    if e1 ~= e2 and mat[e2][v] ~= 0 {
                        a: i64 = mat[e1][v]
                        b: i64 = mat[e2][v]
                        g: i64 = 0
                        loop v1: i32 = 0 while v1 < nr_vars .. ++v1 {
                            mat[e2][v1] = a * mat[e2][v1] - b * mat[e1][v1]
                            g = mgcd(g, mat[e2][v1])
                        }
                        c_x[e2] = a * c_x[e2] - b * c_x[e1]
                        g = mgcd(g, c_x[e2])
                        c_y[e2] = a * c_y[e2] - b * c_y[e1]
                        g = mgcd(g, c_y[e2])
                        if g > 1 {
                            loop v1: i32 = 0 while v1 < nr_vars .. ++v1 {
                                mat[e2][v1] /= g
                            }
                            c_x[e2] /= g
                            c_y[e2] /= g
                        }
                    }
                }
                break
            }
        }
    }
    loop e: i32 = 0 while e < nr_equations .. ++e {
        if mat[e][0] ~= 0 {
            return submit_coord(c_x[e] / mat[e][0], c_y[e] / mat[e][0])
        }
    }
    return nil
}

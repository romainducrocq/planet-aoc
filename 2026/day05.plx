import "libaoc"
use "stdio"
use "stdlib"
use "string"

nr_com: i32 = 0
nr_numbers: i32 = 0
com: [20]string;
numbers: [10000]i32;

fn findnr(i: i32, v: i32) none {
    if i == 3 {
        loop k: i32 = 0 while k < nr_numbers .. ++k {
            if numbers[k] == v {
                return none
            }
        }
        numbers[nr_numbers++] = v
        return none
    }
    i++
    loop j: i32 = 0 while j < nr_com .. ++j {
        c: string = com[j]
        if '0' <= c[] and c[] <= '9' and c[1] == nil {
            findnr(i, v * 10 + c[] - '0')
        }
        elif c[] == '*' and '0' <= c[1] and c[1] <= '9' {
            findnr(i, v * (c[1] - '0'))
        }
        elif c[] == '/' and '0' <= c[1] and c[1] <= '9' {
            findnr(i, v / (c[1] - '0'))
        }
        elif '0' <= c[] and c[] <= '9' and c[1] == '-' and c[2] == '>' and '0' <= c[3] and c[3] <= '9' {
            buf: [32]char = $(0)
            ltostr(buf, v)
            nv: i32 = 0
            loop s: string = buf while s[] ~= nil .. ++s {
                nv = 10 * nv + (? s[] == c[] then c[3] else s[]) - '0'
            }
            findnr(i, nv)
        }
        elif strcmp(c, "oct") == 0 {
            buf: [32]char = $(0)
            ltostr(buf, octal(v))
            nv: i32 = 0
            loop s: string = buf while s[] ~= nil .. ++s {
                nv = 10 * nv + s[] - '0'
            }
            findnr(i, nv)
        }
        elif strcmp(c, "bksp") == 0 {
            findnr(i, v / 10)
        }
        else {
            fprint(get_stderr(), fmt3("Unknown command ", c, "\n"))
            exit(1)
        }
    }
}

pub fn part_1(none) string {
    s: string = input_text()[0]
    loop {
        if s[] ~= '[' {
            break
        }
        s++
        com[nr_com++] = s
        loop while s[] ~= nil and s[] ~= ']' {
            s++
        }
        s[] = nil
        s++
        if s[] ~= ' ' {
            break
        }
        s++
    }
    findnr(0, 0)
    sum: i32 = 0
    loop i: i32 = 0 while i < nr_numbers .. ++i {
        sum += numbers[i]
    }
    return submit(sum)
}

fn findall(v: i32) none {
    if v > 9999 {
        return none
    }
    loop k: i32 = 0 while k < nr_numbers .. ++k {
        if numbers[k] == v {
            return none
        }
    }
    numbers[nr_numbers++] = v
    loop j: i32 = 0 while j < nr_com .. ++j {
        c: string = com[j]
        if '0' <= c[] and c[] <= '9' and c[1] == nil {
            findall(v * 10 + c[] - '0')
        }
        elif c[] == '*' and '0' <= c[1] and c[1] <= '9' {
            findall(v * (c[1] - '0'))
        }
        elif c[] == '/' and '0' <= c[1] and c[1] <= '9' {
            findall(v / (c[1] - '0'))
        }
        elif '0' <= c[] and c[] <= '9' and c[1] == '-' and c[2] == '>' and '0' <= c[3] and c[3] <= '9' {
            buf: [32]char = $(0)
            ltostr(buf, v)
            nv: i32 = 0
            loop s: string = buf while s[] ~= nil .. ++s {
                nv = 10 * nv + (? s[] == c[] then c[3] else s[]) - '0'
            }
            findall(nv)
        }
        elif strcmp(c, "oct") == 0 {
            buf: [32]char = $(0)
            ltostr(buf, octal(v))
            nv: i32 = 0
            loop s: string = buf while s[] ~= nil .. ++s {
                nv = 10 * nv + s[] - '0'
            }
            findall(nv)
        }
        elif strcmp(c, "bksp") == 0 {
            findall(v / 10)
        }
        else {
            fprint(get_stderr(), fmt3("Unknown command ", c, "\n"))
            exit(1)
        }
    }
}

pub fn part_2(none) string {
    nr_numbers = 0
    findall(0)
    sum: i32 = 0
    loop i: i32 = 0 while i < nr_numbers .. ++i {
        sum += numbers[i]
    }
    return submit(sum)
}

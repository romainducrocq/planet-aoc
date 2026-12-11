import "libaoc"
use "stdlib"
use "string"

pub fn part_1(none) string {
    product: i64 = 1
    dist: [100][100]i32;
    loop i: i32 = 0 while i < input_lines() {
        sum: i64 = 0
        h: i32 = 0
        loop while i + h < input_lines() and input_text()[i + h][0] == '#' {
            h++
        }
        total_width: i32 = strlen(input_text()[i])
        nr_robots: i32 = 0
        loop j: i32 = 0 while j < input_width() .. ++j {
            if input_text()[i + 1][j] == '@' {
                nr_robots++
            }
        }
        w: i32 = total_width / nr_robots
        loop r: i32 = 0 while r < nr_robots .. ++r {
            loop j: i32 = 0 while j < h .. ++j {
                loop k: i32 = 0 while k < w + 1 .. ++k {
                    dist[j][k] = 10000
                }
            }
            dist[1][1] = 0
            loop more: bool = true while more {
                more = false
                loop j: i32 = 0 while j < h .. ++j {
                    loop k: i32 = 0 while k < w + 1 .. ++k {
                        if input_text()[j + i][k + r * w] ~= '#' {
                            min: i32 = 1000
                            if dist[j + 1][k] < min {
                                min = dist[j + 1][k]
                            }
                            if dist[j - 1][k] < min {
                                min = dist[j - 1][k]
                            }
                            if dist[j][k + 1] < min {
                                min = dist[j][k + 1]
                            }
                            if dist[j][k - 1] < min {
                                min = dist[j][k - 1]
                            }
                            min++
                            if min < dist[j][k] {
                                more = true
                                dist[j][k] = min
                            }
                        }
                    }
                }
            }
            sum += dist[h - 2][w - 1]
        }
        i += h + 1
        product *= sum
    }
    return submit(product)
}

type struc state_t(length: i32, min_dist: i32, min_left: i32, x: [12]char, y: [12]char, next: *struc state_t)

free_states: *struc state_t = nil

fn alloc_state(none) *struc state_t {
    if free_states ~= nil {
        state: *struc state_t = free_states
        free_states = state[].next
        state[].next = nil
        return state
    }
    state: *struc state_t = cast<*struc state_t>(malloc(sizeof<struc state_t>))
    memset(state, 0, sizeof<struc state_t>)
    state[].next = nil
    return state
}

fn free_state(state: *struc state_t) none {
    state[].next = free_states
    free_states = state
}

pub fn part_2(none) string {
    product: i64 = 1
    dist: [12][100][100]i32;
    loop i: i32 = 0 while i < input_lines() {
        h: i32 = 0
        loop while i + h < input_lines() and input_text()[i + h][0] == '#' {
            h++
        }
        total_width: i32 = strlen(input_text()[i])
        nr_robots: i32 = 0
        loop j: i32 = 0 while j < input_width() .. ++j {
            if input_text()[i + 1][j] == '@' {
                nr_robots++
            }
        }
        w: i32 = total_width / nr_robots
        loop r: i32 = 0 while r < nr_robots .. ++r {
            loop j: i32 = 0 while j < h .. ++j {
                loop k: i32 = 0 while k < w + 1 .. ++k {
                    dist[r][j][k] = 10000
                }
            }
            dist[r][h - 2][w - 1] = 0
            loop more: bool = 1 while more {
                more = false
                loop j: i32 = 0 while j < h .. ++j {
                    loop k: i32 = 0 while k < w + 1 .. ++k {
                        if input_text()[j + i][k + r * w] ~= '#' {
                            min: i32 = 1000
                            if dist[r][j + 1][k] < min {
                                min = dist[r][j + 1][k]
                            }
                            if dist[r][j - 1][k] < min {
                                min = dist[r][j - 1][k]
                            }
                            if dist[r][j][k + 1] < min {
                                min = dist[r][j][k + 1]
                            }
                            if dist[r][j][k - 1] < min {
                                min = dist[r][j][k - 1]
                            }
                            min++
                            if min < dist[r][j][k] {
                                more = true
                                dist[r][j][k] = min
                            }
                        }
                    }
                }
            }
        }
        states: *struc state_t = alloc_state()
        loop r: i32 = 0 while r < nr_robots .. ++r {
            states[].x[r] = 1
            states[].y[r] = 1
            if dist[r][1][1] > states[].min_dist {
                states[].min_dist = dist[r][1][1]
            }
        }
        min_length: i32 = -1
        loop state: *struc state_t = states while state ~= nil and min_length == -1 .. state = state[].next {
            loop dir: i32 = 0 while dir < 4 .. ++dir {
                dx: char = 0
                dy: char = 0
                if dir == 0 { dx = 1 }
                elif dir == 1 { dx = -1 }
                elif dir == 2 { dy = 1 }
                elif dir == 3 { dy = -1 }
                new_state: *struc state_t = alloc_state()
                new_state[].length = state[].length + 1
                min_left: i32 = 0
                loop r: i32 = 0 while r < nr_robots .. ++r {
                    x: i32 = state[].x[r]
                    y: i32 = state[].y[r]
                    old_left: i32 = dist[r][x][y]
                    new_left: i32 = dist[r][x + dx][y + dy]
                    if new_left == 10000 {
                        new_state[].x[r] = x
                        new_state[].y[r] = y
                        new_left = old_left
                    }
                    else {
                        new_state[].x[r] = x + dx
                        new_state[].y[r] = y + dy
                    }
                    if new_left > min_left {
                        min_left = new_left
                    }
                }
                if min_left == 0 {
                    min_length = new_state[].length
                    break
                }
                {
                    new_state[].min_left = min_left
                    new_state[].min_dist = new_state[].length + min_left
                    ref_state: **struc state_t = @states
                    loop while ref_state[] ~= nil .. ref_state = @ref_state[][].next {
                        if ref_state[][].min_left == new_state[].min_left {
                            equal: bool = true
                            loop r: i32 = 0 while r < nr_robots .. ++r {
                                if ref_state[][].x[r] ~= new_state[].x[r] or ref_state[][].y[r] ~= new_state[].y[r] {
                                    equal = false
                                    break
                                }
                            }
                            if equal {
                                if ref_state[][].length > new_state[].length {
                                    old_state: *struc state_t = ref_state[]
                                    ref_state[] = old_state[].next
                                    free_state(old_state)
                                }
                                else {
                                    free_state(new_state)
                                    new_state = nil
                                }
                                break
                            }
                        }
                    }
                    if new_state ~= nil {
                        ref_state = @state[].next
                        loop while (ref_state[] ~= nil
                            and (ref_state[][].min_dist < new_state[].min_dist
                                or (ref_state[][].min_dist == new_state[].min_dist
                                    and ref_state[][].length >= new_state[].length))) {
                            ref_state = @ref_state[][].next
                        }
                        new_state[].next = ref_state[]
                        ref_state[] = new_state
                    }
                }
            }
        }
        product *= min_length
        i += h + 1
    }
    loop next_state: *struc state_t = free_states while next_state ~= nil {
        prev_state: *struc state_t = next_state
        next_state = next_state[].next
        free(prev_state)
    }
    return submit(product)
}

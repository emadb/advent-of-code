use std::sync::Arc;

use advent_of_code::utils::read_input;

const DAY: u8 = 11;
#[derive(Debug)]
enum Instructions {
    Add(bool, i64),
    Sub(bool, i64),
    AddIfLess(bool, i64, i64),
    AddIfGreater(bool, i64, i64),
    SubIfLess(bool, i64, i64),
    SubIfGreater(bool, i64, i64),
}

pub fn part_one(input: &str) -> i64 {
    let lines: Vec<&str> = input.lines().collect();
    let instructions = lines.iter().map(|l| build_instruction(l));

    let mut acc = 2026;
    for i in instructions {
        acc = execute(acc, i);
    }

    acc
}

fn execute(acc: i64, i: Instructions) -> i64 {
    match i {
        Instructions::Add(op_type, number) => {
            if op_type {
                acc + number
            } else {
                number + acc
            }
        }
        Instructions::Sub(op_type, number) => {
            if op_type {
                acc - number
            } else {
                number - acc
            }
        }
        Instructions::AddIfLess(op_type, number, comp) => {
            if op_type {
                if acc < comp { acc + number } else { acc }
            } else {
                if acc < comp { number + acc } else { acc }
            }
        }
        Instructions::AddIfGreater(op_type, number, comp) => {
            if op_type {
                if acc > comp { acc + number } else { acc }
            } else {
                if acc > comp { number + acc } else { acc }
            }
        }
        Instructions::SubIfLess(op_type, number, comp) => {
            if op_type {
                if acc < comp { acc - number } else { acc }
            } else {
                if acc < comp { number - acc } else { acc }
            }
        }
        Instructions::SubIfGreater(op_type, number, comp) => {
            if op_type {
                if acc > comp { acc - number } else { acc }
            } else {
                if acc > comp { number - acc } else { acc }
            }
        }
    }
}

fn build_instruction(line: &str) -> Instructions {
    let parts: Vec<&str> = line.split(" ").collect();
    let operator = parts[3];
    let op_type;
    let number = if parts[2] == "acc" {
        op_type = true;
        parts[4].parse::<i64>().unwrap()
    } else {
        op_type = false;
        parts[2].parse::<i64>().unwrap()
    };

    match operator {
        "+" => {
            if line.contains(">") {
                Instructions::AddIfGreater(op_type, number, parts[8].parse::<i64>().unwrap())
            } else if line.contains("<") {
                Instructions::AddIfLess(op_type, number, parts[8].parse::<i64>().unwrap())
            } else {
                Instructions::Add(op_type, number)
            }
        }
        _ => {
            if line.contains(">") {
                Instructions::SubIfGreater(op_type, number, parts[8].parse::<i64>().unwrap())
            } else if line.contains("<") {
                Instructions::SubIfLess(op_type, number, parts[8].parse::<i64>().unwrap())
            } else {
                Instructions::Sub(op_type, number)
            }
        }
    }
}
pub fn part_two(_input: &str) -> u64 {
    todo!()
}

fn main() {
    let input = read_input(DAY);
    println!("Part 1: {}", part_one(&input));
    println!("Part 2: {}", part_two(&input));
}

#[cfg(test)]
mod tests {
    use super::*;

    const EXAMPLE: &str = "\
acc = acc + 48 if acc < 460
acc = 1538 - acc
acc = 2109 - acc if acc > 1055
acc = acc + 513
acc = acc + -8 if acc > 1554
acc = 3937 - acc
acc = 4773 - acc if acc > 2385
acc = acc + 1 if acc > 2380
acc = 4765 - acc if acc < 2382
acc = acc + -1 if acc < 2384
acc = 4769 - acc if acc < 2385
acc = acc + -359";

    #[test]
    fn part_one_example() {
        assert_eq!(part_one(EXAMPLE), 3545);
    }

    #[test]
    fn part_one_real() {
        assert_eq!(part_one(&read_input(DAY)), 72868401);
    }
    //
    //     #[test]
    //     fn part_two_example() {
    //         assert_eq!(part_two(EXAMPLE), 0);
    //     }
    //
    //     #[test]
    //     fn part_two_real() {
    //         assert_eq!(part_two(&read_input(DAY)), 0);
    //     }
}

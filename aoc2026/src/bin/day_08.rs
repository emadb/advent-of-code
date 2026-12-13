use advent_of_code::utils::read_input;

const DAY: u8 = 8;

pub fn part_one(input: &str) -> String {
    let lines: Vec<&str> = input.lines().collect();
    let seed = get_value(lines[0]);
    let start: usize = get_value(lines[1]).parse().unwrap();
    let length: usize = get_value(lines[2]).parse().unwrap();

    let first = start - 1;
    let end = first + length;

    let mut password: Vec<char> = seed.chars().collect();
    let mut step = 0;
    while password.len() < end {
        let mut chunk = password[step..=(2 * step)].to_vec();
        chunk.reverse();
        password.extend(chunk);
        step += 1;
    }

    password[first..end].iter().collect()
}

fn get_value(line: &str) -> &str {
    let (_, value) = line.split_once(": ").unwrap();
    value.trim()
}

pub fn part_two(input: &str) -> String {
    let lines: Vec<&str> = input.lines().collect();
    let seed: Vec<char> = get_value(lines[0]).chars().collect();
    let start: u64 = get_value(lines[1]).parse::<u64>().unwrap() + 100_000_000_000_000;
    let length: u64 = get_value(lines[2]).parse().unwrap();

    (start - 1..start - 1 + length)
        .map(|index| password_char(&seed, index))
        .collect()
}

fn password_char(seed: &[char], mut index: u64) -> char {
    let seed_length = seed.len() as u64;
    while index >= seed_length {
        let m = index - seed_length;
        let n = ((1 + 8 * m).isqrt() - 1) / 2;
        index = n * (n + 5) / 2 - m;
    }
    seed[index as usize]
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
Seed: abcde
Password start: 60
Password length: 8
    ";

    #[test]
    fn part_one_example() {
        assert_eq!(part_one(EXAMPLE), "dceacbed");
    }

    #[test]
    fn part_one_real() {
        assert_eq!(part_one(&read_input(DAY)), "ckscvtksgnvtkwks");
    }

    #[test]
    fn part_two_example() {
        assert_eq!(part_two(EXAMPLE), "edebcaac");
    }

    #[test]
    fn part_two_real() {
        assert_eq!(part_two(&read_input(DAY)), "");
    }
}

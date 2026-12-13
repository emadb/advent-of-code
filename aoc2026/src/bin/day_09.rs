use advent_of_code::utils::read_input;

const DAY: u8 = 9;

pub fn part_one(_input: &str) -> u64 {
    todo!()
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

    const EXAMPLE: &str = "";

    #[test]
    fn part_one_example() {
        assert_eq!(part_one(EXAMPLE), 0);
    }

    #[test]
    fn part_one_real() {
        assert_eq!(part_one(&read_input(DAY)), 0);
    }

    #[test]
    fn part_two_example() {
        assert_eq!(part_two(EXAMPLE), 0);
    }

    #[test]
    fn part_two_real() {
        assert_eq!(part_two(&read_input(DAY)), 0);
    }
}

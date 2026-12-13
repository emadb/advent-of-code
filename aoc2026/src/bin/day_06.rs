use std::collections::{HashMap, HashSet, VecDeque};

use advent_of_code::utils::read_input;

const DAY: u8 = 6;

pub fn part_one(input: &str) -> u32 {
    let mut nodes: HashMap<u32, HashSet<u32>> = HashMap::new();

    for line in input.lines() {
        let (node, connections) = line.split_once('-').unwrap();
        let node: u32 = node.parse().unwrap();

        for c in connections.split(',') {
            let c: u32 = c.parse().unwrap();
            nodes.entry(node).or_default().insert(c);
            nodes.entry(c).or_default().insert(node);
        }
    }

    let (corner_id, _) = nodes.iter().find(|(_, n)| n.len() == 2).unwrap();

    let size = nodes.len().isqrt();
    let center = size / 2;

    println!("> {size} {center}");

    let mut current = *corner_id;
    let mut neighbours = nodes[&current].clone();

    for _ in 0..center {
        let (&diagonal, diagonal_neighbours) = nodes
            .iter()
            .find(|&(&id, connections)| {
                id != current && connections.intersection(&neighbours).count() == 2
            })
            .unwrap();

        neighbours = diagonal_neighbours - &neighbours;
        current = diagonal;
    }

    println!("{current} {neighbours:?}");
    current
}

pub fn part_two(input: &str) -> u64 {
    let mut nodes: HashMap<u32, HashSet<u32>> = HashMap::new();

    for line in input.lines() {
        let (node, connections) = line.split_once('-').unwrap();
        let node: u32 = node.parse().unwrap();

        for c in connections.split(',') {
            let c: u32 = c.parse().unwrap();
            nodes.entry(node).or_default().insert(c);
            nodes.entry(c).or_default().insert(node);
        }
    }
    0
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
7-8
6-9,8
1-4,6
5-7,6,2
9-2,4
3-1
8-3";

    #[test]
    fn part_one_example() {
        assert_eq!(part_one(EXAMPLE), 6);
    }

    #[test]
    fn part_one_real() {
        assert_eq!(part_one(&read_input(DAY)), 1582);
    }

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

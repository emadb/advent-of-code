use std::{
    collections::{HashMap, HashSet},
    ops::Div,
};

use advent_of_code::utils::read_input;

const DAY: u8 = 7;

pub fn part_one(input: &str) -> String {
    let lines: HashMap<String, Position> = input.lines().map(|l| parse_line(l)).collect();

    let mut ats: HashMap<&String, Position> = lines
        .iter()
        .filter_map(|(name, pos)| match pos {
            Position::At(coord) => Some((name, Position::At(coord.clone()))),
            _ => None,
        })
        .collect();

    let mut shovel: Option<(&String, Position)> = None;

    while shovel.is_none() {
        shovel = ats
            .iter()
            .find(|(na, _)| **na == "SHOVEL")
            .map(|(na, pos)| (*na, pos.clone()));

        if shovel.is_some() {
            break;
        }
        for (name, pos) in &lines {
            if let Position::From(offset, reference) = pos {
                if let Some(Position::At(coord)) = ats.get(reference) {
                    let coord = parse_coord(coord);
                    let offset = parse_coord(offset);
                    ats.insert(
                        name,
                        Position::At(format!("{},{}", coord.0 + offset.0, coord.1 + offset.1)),
                    );
                }
            }

            if let Position::Between(ref1, ref2) = pos {
                if let Some(Position::At(coord1)) = ats.get(ref1)
                    && let Some(Position::At(coord2)) = ats.get(ref2)
                {
                    let coord1 = parse_coord(coord1);
                    let coord2 = parse_coord(coord2);
                    let dest_x = (coord1.0 + coord2.0).div(2.0);
                    let dest_y = (coord1.1 + coord2.1).div(2.0);
                    ats.insert(name, Position::At(format!("{},{}", dest_x, dest_y)));
                }
            }
        }
    }

    if let (_, Position::At(c)) = shovel.unwrap() {
        return c;
    }

    String::from("None")
}

#[derive(Debug)]
struct Line {
    name: String,
    position: Position,
}

#[derive(Debug, Clone)]
enum Position {
    At(String),              // "10606,13707"
    From(String, String),    // "+17,-161", "A"
    Between(String, String), // "F", "C"
}

fn parse_line(line: &str) -> (String, Position) {
    let parts = line.split_whitespace().collect::<Vec<_>>();
    let location = parts[0].to_string();
    if parts.len() == 4 {
        (location, Position::At(parts[3].to_string()))
    } else if parts.len() == 5 {
        (
            location,
            Position::From(parts[2].to_string(), parts[4].to_string()),
        )
    } else {
        (
            location,
            Position::Between(parts[3].to_string(), parts[5].to_string()),
        )
    }
}
fn parse_coord(s: &str) -> (f32, f32) {
    let parts = s.split_once(',').unwrap();
    (parts.0.parse().unwrap(), parts.1.parse().unwrap())
}

pub fn part_two(input: &str) {}

fn main() {
    let input = read_input(DAY);
    println!("Part 1: {}", part_one(&input));
    part_two(&input);
}

#[cfg(test)]
mod tests {
    use super::*;

    const EXAMPLE: &str = "\
A is at 10606,13707
B is +17,-161 from A
C is -91,+60 from D
E is at 10379,13888
G is +0,-0 from H
SHOVEL is between F and C
F is at 9960,13817
D is between E and B";

    #[test]
    fn part_one_example() {
        assert_eq!(part_one(EXAMPLE), "10185,13797");
    }

    #[test]
    fn part_one_real() {
        assert_eq!(part_one(&read_input(DAY)), "10475,11012");
    }

    //     #[test]
    //     fn part_two_example() {
    //         assert_eq!(part_two(EXAMPLE), 0);
    //     }
    //
    #[test]
    fn part_two_real() {
        part_two(&read_input(DAY));
    }
}

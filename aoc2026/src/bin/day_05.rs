use std::{collections::{HashSet, VecDeque}, ops::Div};

use advent_of_code::utils::read_input;
use lazy_regex::{regex_captures};


const DAY: u8 = 5;

pub fn part_one(input: &str) -> i32 {

    let instructions: Vec<&str> = input.split_whitespace().collect();
    let len = instructions.len();

    let mut results: HashSet<i32> = HashSet::new();
    for a in 0..len {
        for b in 0..len {
            for c in 0..len {
                let i1 = instructions[a];
                let i2 = instructions[b];
                let i3 = instructions[c];

                let res = execute(i1, i2, i3, "0");
                results.insert(res.parse::<i32>().unwrap());
            }
        }
    }

    results.iter().sum()

}


pub fn part_two(input: &str) -> i32 {
    let buttons: Vec<&str> = input.split_whitespace().collect();

       let mut seen: HashSet<i32> = HashSet::from([0]);
       let mut queue: VecDeque<i32> = VecDeque::from([0]);

       while let Some(value) = queue.pop_front() {
           for button in &buttons {
               let result = execute_one(button, &value.to_string());
               let next = result.parse::<i32>().unwrap();

               if next.to_string().len() > 4 {
                   continue;
               }
               if seen.insert(next) {
                   queue.push_back(next);
               }
           }
       }

       seen.iter().sum()
}


fn execute(i1: &str, i2: &str, i3: &str, current_value: &str) -> String {

    let t1 = execute_one(i1, current_value);
    let t2 = execute_one(i2, &t1);
    let t3 = execute_one(i3, &t2);

    t3
}

fn execute_one(i: &str, current_value: &str) -> String {
    if let Some(v) = execute_append(i, current_value) {
        return v;
    }
    if let Some(v) = parse_miltiply(i, current_value) {
        return v;
    }
    if let Some(v) = parse_divide(i, current_value){
         return v;
    }
    if let Some(v) = parse_replace(i, current_value){
        return v;
    }
    if let Some(v) = parse_oct(i, current_value){
         return v;
    }
    if let Some(v) = parse_bksp(i, current_value){
         return v;
    }
    return current_value.to_string();
}



fn execute_append(instruction: &str, current_value: &str) -> Option<String> {
    let r = regex_captures!(r"\[(\d+)\]", instruction);
    if let Some((_, i)) = r {
         if i == "0" {
             return Some(current_value.to_string())
         } else {
             return Some(format!("{current_value}{i}"));
         }
     }
     None
}

fn parse_miltiply(instruction: &str, current_value: &str) -> Option<String> {
    let r = regex_captures!(r"\[\*(\d+)\]", instruction);
    if let Some((_, i)) = r {
        let result = i.parse::<i32>().unwrap() * current_value.parse::<i32>().unwrap();
        return Some(result.to_string());
    }
    None
}

fn parse_divide(instruction: &str, current_value: &str) -> Option<String> {
    let r = regex_captures!(r"\[\/(\d+)\]", instruction);
    if let Some((_, i)) = r {
         let result = current_value.parse::<i32>().unwrap().div(i.parse::<i32>().unwrap());
         return Some(result.to_string());
    }
    None
}

fn parse_replace(instruction: &str, current_value: &str) -> Option<String> {
    let r = regex_captures!(r"\[(\d+)\->(\d+)\]", instruction);
    if let Some((_, f, t)) = r {
        let result = current_value.replace(f, t);
        return Some(result);
    }
    None
}

fn parse_oct(instruction: &str, current_value: &str) -> Option<String> {
    if instruction == "[oct]" {
        let value = current_value.parse::<i32>().unwrap();
        let result = format!("{:o}", value);
        return Some(result)
    }

    None
}

fn parse_bksp(instruction: &str, current_value: &str) -> Option<String> {
    if instruction == "[bksp]" {
        if current_value.len() == 1 {
            return Some("0".to_string())
        } else {
            let shifted = &current_value[0..current_value.len()-1];
            return Some(shifted.to_string())
        }
    }
    None
}

fn main() {
    let input = read_input(DAY);
    println!("Part 1: {}", part_one(&input));
    println!("Part 2: {}", part_two(&input));
}

#[cfg(test)]
mod tests {
    use super::*;

    const EXAMPLE: &str = "[9] [*9] [/2] [1->9] [oct] [bksp]";

    #[test]
    fn part_one_example() {
        assert_eq!(part_one(EXAMPLE), 4268);
    }

    #[test]
    fn part_one_real() {
        assert_eq!(part_one(&read_input(DAY)), 18997);
    }

    #[test]
    fn part_two_example() {

        assert_eq!(part_two(EXAMPLE), 35332647);
    }

    #[test]
    fn part_two_real() {
        assert_eq!(part_two(&read_input(DAY)), 41593922);
    }
}

# Advent of Code

My solutions to [Advent of Code](https://adventofcode.com), 2019–2026, one directory per year.

| Year | Language | Directory | 
|------|----------|-----------|
| 2019 | Elixir | [`aoc2019`](aoc2019) |
| 2020 | Elixir | [`aoc2020`](aoc2020) |
| 2021 | Elixir | [`aoc2021`](aoc2021) |
| 2022 | Elixir | [`aoc2022`](aoc2022) |
| 2023 | Elixir | [`aoc2023`](aoc2023) |
| 2024 | Elixir | [`aoc2024`](aoc2024) |
| 2025 | Rust | [`aoc2025`](aoc2025) |
| 2026 | Rust | [`aoc2026`](aoc2026) |

Each year is an independent project with its own `README.md`, which has the details for that year.

## Requirements

- Elixir (2024 requires `~> 1.17`) and Mix for 2019–2024
- A recent Rust toolchain with Cargo for 2025–2026 (both use edition 2024)

## Puzzle inputs

Puzzle inputs are not committed, as the author asks that they are not shared. Download your own input from the puzzle page and place it where the year expects it:

- 2024: `aoc2024/lib/inputs/`
- 2026: `aoc2026/inputs/day_NN.txt`
- other years: see the year's `README.md` and the day's module

## Running

Elixir years (run from the year directory):

```sh
mix gen N    # generate module, test and input files for day N (2019, 2022–2024)
mix day N    # run day N (same years)
mix test     # run all tests
```

Rust years (run from the year directory):

```sh
cargo run --release --bin day_05   # 2026: run one day
cargo scaffold 5                   # 2026: create src/bin/day_05.rs
cargo test                         # run all tests
```

2025 is a single crate with the solutions in `src/days/` and integration tests in `tests/`; run it with `cargo test` or `cargo run`.

defmodule Aoc.Day04 do
  def part_one(input) do
    input
    |> InputFile.get_lines_string()
    |> Enum.reduce(0, &get_points/2)
  end

  def get_points(line, acc) do
    common = get_winners(line)
    if Enum.count(common) > 0, do: acc + (2 ** (Enum.count(common) - 1)), else: acc

  end

  def get_winners(line) do
    cards = Regex.replace(~r/Card\s+\d+:/, line, "")
    [win, mine] = String.split(cards, "|")

    winning_cards = Regex.scan(~r/\d+/, win) |> Enum.map(fn [x] -> String.to_integer(x) end)
    mine_cards = Regex.scan(~r/\d+/, mine) |> Enum.map(fn [x] -> String.to_integer(x) end)
    aux = winning_cards -- mine_cards
    winning_cards -- aux
  end

  def part_two(input) do
    input
    |> InputFile.get_lines_string()
    |> Enum.reduce([], &build_map/2)
    |> play_cars(0)
  end

  def build_map(line, acc) do
    winners = get_winners(line)

    acc ++ [{1, Enum.count(winners)}]
  end

  def play_cars([], counter), do: counter
  def play_cars([{current, winners} | rest], counter) do
    {win, r} = Enum.split(rest, winners)
    new_win = Enum.map(win, fn {a, b} -> {a + current, b} end)
    play_cars(new_win ++ r, current + counter)
  end
end

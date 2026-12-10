defmodule Aoc.Day07 do
  def part_one(input) do

    game = input
    |> InputFile.get_lines_string()
    |> Enum.map(&parse_game/1)

    multiplier = Enum.count(game)

    groups = Enum.group_by(game, fn {_, _, k} -> k end, fn {c, b, _} -> {c, b} end)

    {res, _ } = Enum.reduce([:five_of_a_kind, :four_of_a_kind, :full_house, :three_of_a_kind, :two_pair, :one_pair, :high_card],
      {0, multiplier}, fn key, {sum, mul} ->
        {current, _} = calculate(groups[key], mul)
        {sum + current, mul - Enum.count(groups[key] || [])}
      end)

      res

  end

  def calculate(nil, mul), do: {0, mul}
  def calculate(cards, mul) do
    cards
    |> Enum.sort_by(fn {c, _} -> c end, :desc)
    |> Enum.reduce({0, mul}, fn {c, b}, {acc, m} ->
      {acc + (b * m), m - 1}
    end)
  end


  def parse_game(line) do
    [cards, bid] = String.split(line, " ")

    elab_cards = cards
    |> String.graphemes()
    |> Enum.map(&parse_card/1)

    {Enum.join(elab_cards), String.to_integer(bid), classify_cards(elab_cards)}
  end


  defp parse_card("A"), do: "p"
  defp parse_card("K"), do: "o"
  defp parse_card("Q"), do: "n"
  defp parse_card("J"), do: "m"
  defp parse_card("T"), do: "l"
  defp parse_card("9"), do: "i"
  defp parse_card("8"), do: "h"
  defp parse_card("7"), do: "g"
  defp parse_card("6"), do: "f"
  defp parse_card("5"), do: "e"
  defp parse_card("4"), do: "d"
  defp parse_card("3"), do: "c"
  defp parse_card("2"), do: "b"
  defp parse_card(n), do: String.to_integer(n)

  defp classify_cards(list) do
    case Enum.sort(list, :desc) do
      [a, a, a, a, a] -> :five_of_a_kind
      [a, a, a, a, b] when a != b  -> :four_of_a_kind
      [b, a, a, a, a] when a != b  -> :four_of_a_kind

      [a, a, a, b, b] when a != b  -> :full_house
      [b, b, a, a, a] when a != b  -> :full_house

      [a, a, a, b, c] when a != b and b != c -> :three_of_a_kind
      [a, b, b, b, c] when a != b and b != c  -> :three_of_a_kind
      [a, b, c, c, c] when a != b and b != c  -> :three_of_a_kind

      [a, a, b, b, c] when a != b and b != c -> :two_pair
      [c, a, a, b, b] when a != b and b != c -> :two_pair
      [a, a, c, b, b] when a != b and b != c -> :two_pair

      [a, a, b, c, d] when a != b and b != c and c != d -> :one_pair
      [b, a, a, c, d] when a != b and b != c and c != d -> :one_pair
      [b, c, a, a, d] when a != b and b != c and c != d -> :one_pair
      [b, c, d, a, a] when a != b and b != c and c != d -> :one_pair
      _ -> :high_card
    end
  end

  def part_two(input) do
    game = input
    |> InputFile.get_lines_string()
    |> Enum.map(&parse_game2/1)

    multiplier = Enum.count(game)

    groups = Enum.group_by(game, fn {_, _, k} -> k end, fn {c, b, _} -> {c, b} end)

    IO.inspect groups

    {res, _ } = Enum.reduce([:five_of_a_kind, :four_of_a_kind, :full_house, :three_of_a_kind, :two_pair, :one_pair, :high_card],
      {0, multiplier}, fn key, {sum, mul} ->
        {current, _} = calculate(groups[key], mul)
        {sum + current, mul - Enum.count(groups[key] || [])}
      end)

      res
  end


  def parse_game2(line) do
    [cards, bid] = String.split(line, " ")

    elab_cards = cards
    |> String.graphemes()
    |> Enum.map(&parse_card2/1)

    {Enum.join(elab_cards), String.to_integer(bid), classify_cards2(elab_cards)}
  end

  defp classify_cards2(list) do

    res = case Enum.sort(list, :desc) do
      ["a", "a", "a", "a", "a"] -> :five_of_a_kind
      [ a,  "a", "a", "a", "a"] -> :five_of_a_kind
      [ a,   a,  "a", "a", "a"]  -> :five_of_a_kind
      [ a,   b,  "a", "a", "a"] when a != b -> :four_of_a_kind
      [ a,   a,   a,  "a", "a"] -> :five_of_a_kind
      [ a,   b,   b,  "a", "a"] when a != b -> :four_of_a_kind
      [ b,   b,   a,  "a", "a"] when a != b -> :four_of_a_kind
      [ a,   b,   c,  "a", "a"] when a != b  and b != c-> :three_of_a_kind
      [ a,   a,   a,   a,  "a"] -> :five_of_a_kind
      [ a,   a,   a,   b,  "a"] when a != b -> :four_of_a_kind
      [ a,   b,   b,   b,  "a"] when a != b -> :four_of_a_kind
      [ a,   a,   b,   b,  "a"] when a != b -> :full_house
      [ a,   a,   b,   c,  "a"] when a != b and b != c -> :three_of_a_kind
      [ a,   b,   b,   c,  "a"] when a != b and b != c -> :three_of_a_kind
      [ a,   b,   c,   c,  "a"] when a != b and b != c -> :three_of_a_kind
      [ a,   b,   b,   c,  "a"] when a != b and b != c -> :three_of_a_kind
      [ a,   a,   b,   c,  "a"] when a != b and b != c -> :three_of_a_kind
      [ a,   b,   c,   d,  "a"] when a != b and b != c and c != d -> :pair

      [a, a, a, a, a] -> :five_of_a_kind
      [a, a, a, a, b] when a != b  -> :four_of_a_kind
      [b, a, a, a, a] when a != b  -> :four_of_a_kind

      [a, a, a, b, b] when a != b  -> :full_house
      [b, b, a, a, a] when a != b  -> :full_house

      [a, a, a, b, c] when a != b and b != c -> :three_of_a_kind
      [a, b, b, b, c] when a != b and b != c  -> :three_of_a_kind
      [a, b, c, c, c] when a != b and b != c  -> :three_of_a_kind

      [a, a, b, b, c] when a != b and b != c -> :two_pair
      [c, a, a, b, b] when a != b and b != c -> :two_pair
      [a, a, c, b, b] when a != b and b != c -> :two_pair

      [a, a, b, c, d] when a != b and b != c and c != d -> :one_pair
      [b, a, a, c, d] when a != b and b != c and c != d -> :one_pair
      [b, c, a, a, d] when a != b and b != c and c != d -> :one_pair
      [b, c, d, a, a] when a != b and b != c and c != d -> :one_pair

      _ -> :high_card
    end
    # if Enum.member?(list, "a") do
    #   IO.inspect {Enum.sort(list, :desc) |> Enum.join(), res}
    # end
    res
  end

  defp parse_card2("A"), do: "p"
  defp parse_card2("K"), do: "o"
  defp parse_card2("Q"), do: "n"
  defp parse_card2("T"), do: "l"
  defp parse_card2("9"), do: "i"
  defp parse_card2("8"), do: "h"
  defp parse_card2("7"), do: "g"
  defp parse_card2("6"), do: "f"
  defp parse_card2("5"), do: "e"
  defp parse_card2("4"), do: "d"
  defp parse_card2("3"), do: "c"
  defp parse_card2("2"), do: "b"
  defp parse_card2("J"), do: "a"
  # defp parse_card2(n), do: String.to_integer(n)
end

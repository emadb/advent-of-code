defmodule Aoc.Day01 do
  @numbers [
    {"oneight", "18"},
    {"twone", "21"},
    {"threeight", "38"},
    {"eightwo", "82"},
    {"eighthree", "83"},
    {"fiveight", "58"},
    {"sevenine", "79"},
    {"one", "1"},
    {"two", "2"},
    {"three", "3"},
    {"four", "4"},
    {"five", "5"},
    {"six", "6"},
    {"seven", "7"},
    {"eight", "8"},
    {"nine", "9"}
  ]

  def part_one(input) do
    input
    |> Enum.reduce(0, fn l, acc ->
      first = get_first(l)

      last = l
      |> String.reverse()
      |> get_first()

      acc + String.to_integer(first <> last)
    end)
  end

  defp get_first(line) do
    line
    |> String.graphemes()
    |> find_first_number()
  end

  defp find_first_number([h | t]) do
    case Integer.parse(h) do
      {_, ""} -> h
      _ -> find_first_number(t)
    end
  end

  def part_two(input) do
    input
    |> Enum.map(&replate_digit/1)
    |> part_one()
  end

  def replate_digit(l) do
    Enum.reduce(@numbers, l, fn {s, v}, acc ->
      String.replace(acc, s, v)
    end)
  end

end

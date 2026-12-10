defmodule Aoc.Day09 do
  def part_one(input) do
    input
      |> InputFile.get_lines_string()
      |> Enum.map(&parse_line/1)
      |> Enum.reduce(0, fn list, acc ->
        acc + calculate(list)
      end)
  end

  def calculate(list) do
    [list]
    |> find_differences()
    |> Enum.map(&Enum.reverse/1)
    |> Enum.map(fn [last | _] -> last end)
    |> Enum.reduce(0, fn last, acc ->
        last + acc
    end)


  end

  defp find_differences([list | rest]) do
    new_list = Enum.chunk_every(list, 2, 1, :discard)
    |> Enum.map(fn [a, b] -> b - a end)

    case Enum.all?(new_list, fn x -> x == 0 end) do
      true -> [new_list, list | rest]
      false -> find_differences([new_list, list | rest])
    end

  end

  defp parse_line(line) do
    String.split(line, " ")
    |> Enum.map(fn n -> String.to_integer(n) end)
  end

  def part_two(input) do
    input
      |> InputFile.get_lines_string()
      |> Enum.map(&parse_line/1)
      |> Enum.reduce(0, fn list, acc ->
        acc + calculate2(list)
      end)
  end

  def calculate2(list) do
    [list]
    |> find_differences()
    |> Enum.map(fn [first | _] -> first end)
    |> Enum.reduce(0, fn first, acc ->
      first - acc
    end)


  end
end

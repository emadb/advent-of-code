defmodule Aoc.Day02 do
  def part_one(input) do
    input
    |> Enum.chunk_every(4)
    |> Enum.reduce_while(input, fn x, acc ->
      case x do
        [99 | _] -> {:halt, acc}
        _ -> {:cont, parse(x, acc)}
      end
    end)
    |> List.first()
  end

  def part_two(input, expected) do
    couples =
      for n <- 0..99, v <- 0..99 do
        {n, v}
      end

    Enum.reduce_while(couples, 0, fn {n, v}, _ ->
      new_input =
        input
        |> replace_at(1, n)
        |> replace_at(2, v)

      result = part_one(new_input)

      if result == expected do
        {:halt, n * 100 + v}
      else
        {:cont, 0}
      end
    end)
  end

  def parse([1, x, y, pos | _rest], input) do
    replace_at(input, pos, Enum.at(input, x) + Enum.at(input, y))
  end

  def parse([2, x, y, pos | _rest], input) do
    replace_at(input, pos, Enum.at(input, x) * Enum.at(input, y))
  end

  def parse([99 | _rest], input) do
    input
  end

  def replace_at(list, index, value) do
    Enum.with_index(list, fn x, i ->
      if i == index, do: value, else: x
    end)
  end
end

defmodule Aoc.Day01 do
  def part_one(input) do
    input
    |> Enum.map(fn n -> String.to_integer(n) end)
    |> Enum.map(&apply_alg/1)
    |> Enum.sum()
  end

  def part_two(input) do
    input
    |> Enum.map(fn n -> String.to_integer(n) end)
    |> Enum.map(fn n -> apply_alg_2(n, []) end)
    |> Enum.sum()
  end

  def apply_alg(n) do
    floor(n / 3) - 2
  end

  def apply_alg_2(n, [_ | acc]) when n <= 0 do
    Enum.sum(acc)
  end

  def apply_alg_2(n, acc) do
    new_n = floor(n / 3) - 2
    apply_alg_2(new_n, [new_n | acc])
  end
end

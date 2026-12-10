defmodule Aoc.Day06 do
  #[{7, 9}, {15, 40}, {30, 200}]
  def part_one(input) do
    input
    |> Enum.map(&count_races/1)
    |> Enum.reduce(1, fn x, acc -> acc * x end)


  end


  def count_races({t, d}) do
    # t = 7
    # Hold=1 t-1 * 1 => 6
    # Hold=2 t-2 * 2 => 10
    # Hold=3 t-3 * 3 => 12
    # Hold=4 t-4 * 4 => 12
    # Hold=5 t-5 * 5 => 10
    # Hold=6 t-6 * 6 => 6
    # Hold=7 t-7 * 7 => 0

    Enum.reduce(1..t, 0, fn i, acc ->
      # IO.inspect {i, t, d}
      if (t-i) * i > d, do: acc + 1, else: acc
    end)

  end

  def part_two(input) do
    input
  end
end

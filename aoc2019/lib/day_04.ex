defmodule Aoc.Day04 do
  # It is a six-digit number.
  # The value is within the range given in your puzzle input.
  # Two adjacent digits are the same (like 22 in 122345).
  # Going from left to right, the digits never decrease; they only ever increase or stay the same (like 111123 or 135679).

  def part_one() do
    # 147_981
    from = 147_999
    to = 691_423

    Enum.reduce(from..to, 0, fn i, acc ->
      case check_prog(i) && check_doubles(Integer.digits(i)) do
        true -> acc + 1
        false -> acc
      end
    end)
  end

  def check_prog(n) when n >= 691_423, do: false

  def check_prog(n) do
    digits = Integer.digits(n)

    digits
    |> Enum.chunk_every(2, 1, :discard)
    |> Enum.map(fn [a, b] -> a <= b end)
    |> Enum.all?()
  end

  def check_doubles([a, a, _, _, _, _]), do: true
  def check_doubles([_, b, b, _, _, _]), do: true
  def check_doubles([_, _, c, c, _, _]), do: true
  def check_doubles([_, _, _, d, d, _]), do: true
  def check_doubles([_, _, _, _, e, e]), do: true
  def check_doubles(_), do: false

  def part_two() do
    # 147_981
    from = 147_999
    to = 691_423

    Enum.reduce(from..to, 0, fn i, acc ->
      case check_prog(i) && check_duplicates(Integer.digits(i)) do
        true -> acc + 1
        false -> acc
      end
    end)
  end

  def check_duplicates(digits) do
    digits
    |> Enum.frequencies_by(& &1)
    |> Enum.any?(fn {_, x} -> x == 2 end)
  end
end

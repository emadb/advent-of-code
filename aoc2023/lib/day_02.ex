defmodule Aoc.Day02 do
  def part_one(input) do
    InputFile.get_lines_string(input)
    |> Enum.map(&parse_line/1)
    |> Enum.reduce(0, &sum_if_valid/2)
  end

  def sum_if_valid({id, true}, acc), do: acc + id
  def sum_if_valid({_, false}, acc), do: acc

  def valid?(game) do
    game.red <=12 && game.green <=13 && game.blue <= 14
  end

  def parse_line(line) do
    ["Game " <> id, r] = String.split(line, ":")
    rounds = String.split(r, ";")

    is_valid? = Enum.reduce(rounds, true, fn rr, valid ->
      turn = String.split(rr, ",")
      game = Enum.reduce(turn, %{red: 0, green: 0, blue: 0}, fn r, acc ->
        {k, v} = get_play(String.trim(r))
        Map.update!(acc, k, fn ov -> ov + v end)
      end)

      valid && valid?(game)
    end)

    {String.to_integer(id), is_valid?}
  end

  def get_play(pp) do
    [n, c] = String.split(pp, " ")
    {String.to_atom(c), String.to_integer(n)}
  end

  def part_two(input) do
    InputFile.get_lines_string(input)
    |> Enum.reduce(0, &parse_line2/2)
  end

  def parse_line2(line, acc) do
    ["Game " <> _, r] = String.split(line, ":")
    rounds = String.split(r, ";")

    %{red: r, green: g, blue: b} = Enum.reduce(rounds, %{red: 0, green: 0, blue: 0}, fn rr, power ->
      turn = String.split(rr, ",")
      game = Enum.reduce(turn, %{red: 0, green: 0, blue: 0}, fn r, acc ->
        {k, v} = get_play(String.trim(r))
        Map.update!(acc, k, fn ov ->
          if (v > ov), do: v, else: ov
        end)
      end)
      find_max(power, game)
    end)

    acc + r * g * b

  end

  def find_max(%{red: r1, green: g1, blue: b1}, %{red: r2, green: g2, blue: b2}) do
    r = if r2 > r1, do: r2, else: r1
    g = if g2 > g1, do: g2, else: g1
    b = if b2 > b1, do: b2, else: b1
    %{
      red: r,
      green: g,
      blue: b
    }
  end


end

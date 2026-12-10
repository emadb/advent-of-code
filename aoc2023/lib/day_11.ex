defmodule Aoc.Day11 do
  def part_one(input) do
    universe = input
    |> InputFile.get_lines_string()
    |> Enum.map(fn line -> String.graphemes(line) end)
    |> transpose()
    |> expand()
    |> transpose()
    |> expand()
    |> Enum.with_index()
    |> Enum.reduce([], fn {row, y}, acc ->
      Enum.with_index(row)
      |> Enum.reduce(acc, fn {col, x}, listacc ->
        if col == "#" do
          listacc ++ [{x, y}]
        else
          listacc
        end
      end)
    end)
    |> generate_pairs()
    |> Enum.reduce([], fn {a, b}, acc ->
      acc ++ [find_distance(a, b)]
    end)
    |> Enum.sum()
  end

  def generate_pairs(list) do
    for i <- list, j <- list, i < j, do: {i, j}
  end

  def find_distance({x1, y1}, {x2, y2}) do
    abs(x1 - x2) + abs(y1 - y2)
  end

  defp expand(list, factor \\ 2) do
    Enum.reduce(list, [], fn col, map ->
      if empty?(col) do
        map ++ List.duplicate(col, factor)
      else
        map ++ [col]
      end
    end)
  end
  defp empty?(col) do
    Enum.all?(col, fn x -> x == "." end)
  end

  def transpose(rows) do
    rows
    |> List.zip
    |> Enum.map(&Tuple.to_list/1)
  end

  def find_empty(list) do
    list
    |> Enum.with_index()
    |> Enum.reduce([], fn {col, index}, map ->
      if empty?(col) do
        map ++ [index]
      else
        map
      end
    end)
  end

  def part_two(input) do
    universe = input
    |> InputFile.get_lines_string()
    |> Enum.map(fn line -> String.graphemes(line) end)


    empty_rows = find_empty(universe)
    empty_cols = find_empty(transpose(universe))

    universe
    |> Enum.with_index()
    |> Enum.reduce([], fn {row, y}, acc ->
      row
      |> Enum.with_index()
      |> Enum.reduce(acc, fn {col, x}, listacc ->
        if col == "#" do
          listacc ++ [{x, y}]
        else
          listacc
        end
      end)
    end)
    |> generate_pairs()
    |> Enum.reduce([], fn {a, b}, acc ->
      acc ++ [find_distance2(a, b, empty_rows, empty_cols)]
    end)
    |> Enum.sum()
  end

  def find_distance2({x1, y1}, {x2, y2}, empty_rows, empty_cols) do

    lox = Enum.min([x1, x2])
    hix = Enum.max([x1, x2])

    loy = Enum.min([y1, y2])
    hiy = Enum.max([y1, y2])

    ex = Enum.count(empty_cols, fn row -> lox <= row and row <= hix end) * (1_000_000 - 1)
    ey = Enum.count(empty_rows, fn row -> loy <= row and row <= hiy end) * (1_000_000 - 1)

    abs(x1 - x2) + abs(y1 - y2) + ex + ey
  end
end

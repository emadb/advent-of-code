defmodule Aoc.Day14 do
  def part_one(input) do
    grid = parse_input(input)
    tilted_grid = tilt_north(grid)
    calculate_load(tilted_grid)
  end

  defp parse_input(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&String.graphemes/1)
  end

  defp tilt_north(grid) do
    grid
    |> List.zip()
    |> Enum.map(&Tuple.to_list/1)
    |> Enum.map(&tilt_column/1)
    |> List.zip()
    |> Enum.map(&Tuple.to_list/1)
  end

  defp tilt_column(column) do
    column
    |> Enum.chunk_by(&(&1 == "#"))
    |> Enum.flat_map(fn chunk ->
      if Enum.any?(chunk, &(&1 == "#")) do
        chunk
      else
        Enum.sort(chunk, &(&1 != "."))
      end
    end)
  end

  defp calculate_load(grid) do
    grid
    |> Enum.reverse()
    |> Enum.with_index(1)
    |> Enum.reduce(0, fn {row, index}, acc ->
      acc + Enum.count(row, &(&1 == "O")) * index
    end)
  end
end

defmodule Aoc.DayTwenty do
  def part_one(file_path) do
    input = get_input_list(file_path)
  end

  def get_input_list(file_path) do
    file_path
    |> File.read!()
    |> String.split("\n\n")
    |> Enum.map(fn block ->
      [title | rest] = String.split(block, "\n")
      id = get_id(title)
      IO.inspect({id, rest})
    end)
  end
end

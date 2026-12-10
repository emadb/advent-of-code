defmodule Aoc.Day03 do
  def part_one(input) do

    lines = InputFile.get_lines_string(input)

    symbols = get_symbols(lines, ~r"(?!(\.|\d)+).")
    number = get_number_info(lines) |> List.flatten()

    Enum.reduce(number, 0, fn num, sum ->
      if is_adjacent(num, symbols) do
        sum + num.number
      else
        sum
      end
    end)
  end

  defp zero_or_x(x) do
    if x < 0, do: 0, else: x
  end

  defp is_adjacent(%{coord: {y, x}, len: l} = _num_item, symbols) do
    min_y = (y - 1) |> zero_or_x()
    max_y = y + 1

    min_x = (x - 1) |> zero_or_x()
    max_x = x + l

    Enum.any?(symbols, fn {row, index} ->
      row_check = row >= min_y and row <= max_y
      col_check = index >= min_x and index <= max_x

      row_check and col_check
    end)
  end

  defp get_number_info(grid) do
    Enum.reduce(grid, {0, []}, fn line, {row, vals} ->
      num_capture = ~r"\d+"
      nums = Regex.scan(num_capture, line) |> List.flatten()

      indices =
        Regex.scan(num_capture, line, return: :index)
        |> List.flatten()
        |> Enum.map(&elem(&1, 0))

      z_map =
        Enum.zip_with(nums, indices, fn num, index ->
          l = String.length(num)

          %{
            coord: {row, index},
            len: l,
            number: Integer.parse(num) |> elem(0)
          }
        end)

      {row + 1, [z_map | vals]}
    end)
    |> elem(1)
  end

  defp get_symbols(grid, regex) do
    Enum.reduce(grid, {0, []}, fn line, {row, vals} ->
      l =
        Regex.scan(regex, line, return: :index)
        |> List.flatten()
        |> Enum.map(&elem(&1, 0))
        |> Enum.map(fn index -> {row, index} end)
        |> List.flatten()
        |> Enum.concat(vals)

      {row + 1, l}
    end)
    |> elem(1)
  end

  defp adjacent_twice_val({row, index} = _symbol, num_items) do
    {adj, prod} =
      Enum.reduce(num_items, {0, 1}, fn %{coord: {y, x}, len: l, number: n},
                                        {count, product} = totals ->
        if count > 2 do
          totals
        else
          min_x = (x - 1) |> zero_or_x()
          max_x = x + l

          min_y = (y - 1) |> zero_or_x()
          max_y = y + 1

          row_check = row >= min_y and row <= max_y
          col_check = index >= min_x and index <= max_x

          case row_check and col_check do
            true -> {count + 1, product * n}
            false -> totals
          end
        end
      end)

    if adj == 2, do: prod, else: 0
  end


  def part_two(input) do
    lines = InputFile.get_lines_string(input)
    symbols = get_symbols(lines, ~r"\*")
    number = get_number_info(lines) |> List.flatten()

    symbols
    |> Enum.map(fn s -> adjacent_twice_val(s, number) end)
    |> Enum.sum()
  end
end

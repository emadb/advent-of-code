defmodule Aoc.Day12 do
  def part_one(input) do
    input
    |> InputFile.get_lines_string()
    |> Enum.map(&parse_line/1)
    |> Enum.map(&process_sequence/1)
    |>  Enum.sum()

  end


  def parse_line(line) do
    [record, checksum] = String.split(line)
      {
        record,
        checksum |> String.split(",") |> Enum.map(&String.to_integer/1)
      }
  end


  def process_sequence({str, groups}) do
    IO.inspect "-------------------"
    process_sequence(str, false, groups)
  end

  def process_sequence(<<>>, ctr, []) when ctr == 0 or ctr == false do
    IO.inspect {ctr}, label: "1"
    1
  end

  def process_sequence(<<>>, _, _) do
    IO.inspect {0}, label: "0"
    0
  end

  def process_sequence(<<".", rem::binary>>, false, groups) do
    IO.inspect {rem, groups}, label: "2"
    process_sequence(rem, false, groups)
  end

  def process_sequence(<<".", rem::binary>>, 0, groups) do
    IO.inspect {rem, groups}, label: "3"
    process_sequence(rem, false, groups)
  end

  def process_sequence(<<".", _::binary>>, _, _) do
    IO.inspect {4}, label: "4"
    0
  end

  def process_sequence(<<"#", _::binary>>, false, []) do
    IO.inspect {5}, label: "5"
    0
  end

  def process_sequence(<<"#", _::binary>>, 0, _) do
    IO.inspect {6}, label: "6"
    0
  end

  def process_sequence(<<"#", rem::binary>>, false, [hd | tl]) do
    IO.inspect {rem, hd, tl}, label: "7"
    process_sequence(rem, hd - 1, tl)
  end

  def process_sequence(<<"#", rem::binary>>, n, groups) do
    IO.inspect {rem, n, groups}, label: "8"
    process_sequence(rem, n - 1, groups)
  end

  def process_sequence(<<"?", rem::binary>>, ctr, groups) do
    memoized_combos("." <> rem, ctr, groups) + memoized_combos("#" <> rem, ctr, groups)
  end

  def memoized_combos(str, ctr, groups) do
    if v = Process.get({str, ctr, groups}) do
      v
    else
      v = process_sequence(str, ctr, groups)
      Process.put({str, ctr, groups}, v)
      v
    end
  end

  def part_two(input) do
    input
  end
end

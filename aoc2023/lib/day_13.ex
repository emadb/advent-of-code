defmodule Aoc.Day13 do
  def part_one(input) do
    verticals = input
    |> InputFile.get_file()
    |> String.split("\n\n")
    |> Enum.map(fn r -> process_map(r, false) end)
    |> Enum.map(fn r -> Enum.sum(r) end)

    horizontal = input
    |> InputFile.get_file()
    |> String.split("\n\n")
    |> Enum.map(fn r -> process_map(r, true) end)
    |> Enum.map(fn r -> Enum.sum(Enum.map(r, fn k -> k * 100 end)) end)

    IO.inspect verticals, label: "V"
    IO.inspect horizontal, label: "H"
    vs = Enum.sum(verticals)
    hs = Enum.sum(horizontal)

    vs + hs
  end

  def transpose(rows) do
    rows
    |> Enum.map(&String.graphemes/1)
    |> List.zip
    |> Enum.map(&Tuple.to_list/1)
    |> Enum.map(&Enum.join/1)
  end

  def process_map(input, tr) do
    lines = String.split(input, "\n")
    lines = if tr, do: transpose(lines), else: lines
    length = String.length(Enum.at(lines, 0))
    for x <- 0..length do
      result = Enum.map(lines, fn l ->
        {p1, p2} = String.split_at(l, x)
        # IO.inspect {x, p1, p2, mirror?(p1, p2)}, label: ">>"
        case mirror?(p1, p2) do
          true ->
            x
          false ->
            # IO.inspect {x, p1, p2, mirror?(p1, p2)}, label: ">>"
            0
        end
      end)
      |> Enum.all?(fn x -> x > 0 end)

      case result do
        true -> x
        _ -> 0
      end
    end
  end


  def mirror?(p1, p2) do
    {s, l} = case String.length(p1) < String.length(p2) do
      true -> {p1, p2}
      false -> {p2, p1}
    end

    pp = String.slice(String.reverse(l), 0..String.length(s)-1)
    pp == s
  end

  def part_two(input) do
    input
  end
end

defmodule Aoc.Day10 do
  def part_one(input) do
    map = input
    |> InputFile.get_lines_string()
    |> Enum.with_index()
    |> Enum.map(fn {l, y} ->
      l
      |> String.graphemes()
      |> Enum.map(fn c -> {c, y} end)
      |> Enum.with_index()
    end)
    |> Enum.reduce(%{}, fn list, acc ->
      Enum.reduce(list, acc, fn {{c, y}, x}, acci ->
        Map.put(acci, {x, y}, c)
      end)
    end)

    {xs, ys} = Map.keys(map) |> Enum.find(fn x -> map[x] == "S"  end)

    nodes = find_path([{xs, ys + 1}], map, [])
    |> Enum.count()
    div(nodes, 2)
  end

  def find_path([], _map, visited), do: visited
  def find_path([{x, y} | queue], map, visited) do
    next = case map[{x, y}] do
      "|" -> [{0, 1}, {0, -1}]
      "-" -> [{1, 0}, {-1, 0}]
      "L" -> [{0, -1}, {1, 0}]
      "J" -> [{0, -1}, {-1, 0}]
      "7" -> [{-1, 0}, {0, 1}]
      "F" -> [{1, 0}, {0, 1}]
      "." -> []
      "S" -> []
      _ -> []
    end

    next_queue = Enum.reduce(next, queue, fn {xn, yn}, q ->
      nextp = {x + xn, y + yn}
      if Enum.member?(visited, nextp) do
        q
      else
        q ++ [nextp]
      end
    end)
    find_path(next_queue, map, [{x, y} | visited])
  end

  def part_two(input) do
    map = input
    |> InputFile.get_lines_string()
    |> Enum.with_index()
    |> Enum.map(fn {l, y} ->
      l
      |> String.graphemes()
      |> Enum.map(fn c -> {c, y} end)
      |> Enum.with_index()
    end)
    |> Enum.reduce(%{}, fn list, acc ->
      Enum.reduce(list, acc, fn {{c, y}, x}, acci ->
        Map.put(acci, {x, y}, c)
      end)
    end)

    {xs, ys} = Map.keys(map) |> Enum.find(fn x -> map[x] == "S"  end)

    nodes = find_path([{xs, ys + 1}], map, [])

    poly = %Geo.Polygon{coordinates: [nodes]}

    points = Map.keys(map)
    |> Enum.filter(fn k -> !Enum.member?(nodes, k) end)
    |> Enum.filter(fn p -> Topo.contains? poly, p  end)
    |> Enum.count

  end
end

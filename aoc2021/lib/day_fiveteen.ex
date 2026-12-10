defmodule Aoc.DayFiveteen do
  def part_one(file_path) do
    [first | map] = InputReader.get_lines_string(file_path)
    |> Enum.map(&String.graphemes/1)
    |> Enum.with_index(fn wlist, y ->
      Enum.with_index(wlist, fn w, x -> {{x, y}, String.to_integer(w)} end )
    end)
    |> Enum.flat_map(&(&1))

    dest = List.last(map)

    map = Enum.reduce(map, %{}, fn {{x, y}, w}, acc -> Map.put(acc, {x,y}, w) end)

    {{xf, yf}, v} = first

    find_path(map, first, %{{xf, yf} => v}, dest)
  end


  defp find_path(map, {{x, y}, curren_weight}, visited, {xd, yd} = dest) do
    neighbords = get_neighbords(map, {x, y}, visited)

    Enum.reduce(neighbords, [], fn {{xn, yn}, v}, acc ->
      if xd == x and yd == y do
        IO.inspect {x, y}
        acc
      else
        if already_present({xn, yn}, visited) do
          acc
        else
          new_visited = Map.put(visited, {xn, yn}, v + curren_weight)
          IO.inspect({{xn, yn}, new_visited}, label: ">>")
          res = [] #find_path(map, {{xn, yn}, v + curren_weight}, new_visited, dest)
          acc ++ res
        end
      end
    end)
  end

  defp get_neighbords(map, {x, y}, path) do
    [{x - 1, y}, {x + 1, y}, {x, y - 1}, {x, y + 1}]
    |> Enum.map(fn {xn, yn} ->
      case Map.get(map, {xn, yn}) do
        nil -> nil
        v -> {{xn, yn}, v}
      end
    end)
    |> Enum.reject(&is_nil/1)
    |> Enum.reject(fn {{x, y}, _} -> already_present({x, y}, path) end)

  end

  defp already_present({x,y}, map) do
    Map.has_key?(map, {x, y})
  end



  def part_two(file_path) do

  end

end

defmodule Aoc.Day08 do
  def part_one(input) do
    [cmd, "" | lines_map] = InputFile.get_lines_string(input)

    map = Enum.reduce(lines_map, %{}, &parse_map/2)
    move(String.graphemes(cmd), "AAA", map, 0)
  end

  def move(_cmd, "ZZZ", _map, steps), do: steps

  def move(["L" | rest], key, map, steps) do
    {next, _} = Map.get(map, key)
    move(rest ++ ["L"], next, map, steps + 1)
  end

  def move(["R" | rest], key, map, steps) do
    { _, next} = Map.get(map, key)
    move(rest ++ ["R"], next, map, steps + 1)
  end

  def parse_map(<<k::binary-size(3), " = (", l::binary-size(3), ", ", r::binary-size(3), ")">>, map) do
    Map.put(map, k, {l, r})
  end

  def part_two(input) do
    [cmd, "" | lines_map] = InputFile.get_lines_string(input)

    map = Enum.reduce(lines_map, %{}, &parse_map/2)

    starts = starting_nodes(map)

    Enum.map(starts, fn s ->
      move2(String.graphemes(cmd), s, map, 0)
    end)
    |> Enum.reduce(1, fn x, acc ->
      RC.lcm(x, acc)
    end )

  end

  def starting_nodes(map) do
    Map.keys(map)
    |> Enum.filter(fn k -> String.ends_with?(k, "A") end)
  end

  def move2(_cmd, <<_::binary-size(2), "Z">>, _map, steps), do: steps

  def move2(["L" | rest], key, map, steps) do
    {next, _} = Map.get(map, key)
    move2(rest ++ ["L"], next, map, steps + 1)
  end

  def move2(["R" | rest], key, map, steps) do
    {_, next} = Map.get(map, key)
    move2(rest ++ ["R"], next, map, steps + 1)
  end



end


defmodule RC do
  def gcd(a,0), do: abs(a)
  def gcd(a,b), do: gcd(b, rem(a,b))

  def lcm(a,b), do: div(abs(a*b), gcd(a,b))
end

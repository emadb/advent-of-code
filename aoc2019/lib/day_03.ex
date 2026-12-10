defmodule Aoc.Day03 do
  def part_one(input) do
    [p1, p2] =
      input
      |> String.split("\n")
      |> Enum.map(fn l -> String.split(l, ",") end)

    points_1 = navigate({0, 0}, p1, []) |> MapSet.new()
    points_2 = navigate({0, 0}, p2, []) |> MapSet.new()

    MapSet.intersection(points_1, points_2)
    |> MapSet.to_list()
    |> Enum.reject(fn x -> x == {0, 0} end)
    |> Enum.map(fn {x, y} -> abs(x) + abs(y) end)
    |> Enum.min()
  end

  defp navigate({x, y}, ["R" <> count | rest], points) do
    count = String.to_integer(count)
    new_points = Enum.map(0..count, fn i -> {x + i, y} end)
    navigate({x + count, y}, rest, points ++ new_points)
  end

  defp navigate({x, y}, ["L" <> count | rest], points) do
    count = String.to_integer(count)
    new_points = Enum.map(0..count, fn i -> {x - i, y} end)
    navigate({x - count, y}, rest, points ++ new_points)
  end

  defp navigate({x, y}, ["U" <> count | rest], points) do
    count = String.to_integer(count)
    new_points = Enum.map(0..count, fn i -> {x, y + i} end)
    navigate({x, y + count}, rest, points ++ new_points)
  end

  defp navigate({x, y}, ["D" <> count | rest], points) do
    count = String.to_integer(count)
    new_points = Enum.map(0..count, fn i -> {x, y - i} end)
    navigate({x, y - count}, rest, points ++ new_points)
  end

  defp navigate({_, _}, [], points) do
    points
  end

  def part_two(input) do
    [p1, p2] =
      input
      |> String.split("\n")
      |> Enum.map(fn l -> String.split(l, ",") end)

    points_1 = navigate_2({0, 0, 0}, p1, [])
    points_2 = navigate_2({0, 0, 0}, p2, [])

    # IO.inspect(points_1)

    MapSet.intersection(
      MapSet.new(Enum.map(points_1, fn {x, y, _} -> {x, y} end)),
      MapSet.new(Enum.map(points_2, fn {x, y, _} -> {x, y} end))
    )
    |> Enum.map(fn {x, y} ->
      {_, _, d1} = Enum.find(points_1, fn {xx, yy, _} -> xx == x && yy == y end)
      {_, _, d2} = Enum.find(points_2, fn {xx, yy, _} -> xx == x && yy == y end)
      d1 + d2
    end)
    |> Enum.reject(fn x -> x == 0 end)
    |> Enum.min()
  end

  defp navigate_2({x, y, d}, ["R" <> count | rest], points) do
    count = String.to_integer(count)
    new_points = Enum.map(0..count, fn i -> {x + i, y, d + i} end)
    navigate_2({x + count, y, d + count}, rest, points ++ new_points)
  end

  defp navigate_2({x, y, d}, ["L" <> count | rest], points) do
    count = String.to_integer(count)
    new_points = Enum.map(0..count, fn i -> {x - i, y, d + i} end)
    navigate_2({x - count, y, d + count}, rest, points ++ new_points)
  end

  defp navigate_2({x, y, d}, ["U" <> count | rest], points) do
    count = String.to_integer(count)
    new_points = Enum.map(0..count, fn i -> {x, y + i, d + i} end)
    navigate_2({x, y + count, d + count}, rest, points ++ new_points)
  end

  defp navigate_2({x, y, d}, ["D" <> count | rest], points) do
    count = String.to_integer(count)
    new_points = Enum.map(0..count, fn i -> {x, y - i, d + i} end)
    navigate_2({x, y - count, d + count}, rest, points ++ new_points)
  end

  defp navigate_2({_, _, _}, [], points) do
    points
  end
end

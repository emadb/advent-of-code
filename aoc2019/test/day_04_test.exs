defmodule Aoc.Day04Test do
  use ExUnit.Case

  test "part one" do
    result = Aoc.Day04.part_one()

    assert result == 1790
  end

  test "part teo" do
    result = Aoc.Day04.part_two()
    assert result == 1206
  end
end

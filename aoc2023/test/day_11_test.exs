defmodule Aoc.Day11Test do
  use ExUnit.Case
  @test_input "./test/inputs/day_11.txt"
  @real_input "./lib/inputs/day_11.txt"

  test "part one (test)" do
    input = Path.absname(@test_input)
    result = Aoc.Day11.part_one(input)

    assert result == 374
  end

  test "part one" do
    input = Path.absname(@real_input)
    result = Aoc.Day11.part_one(input)
    assert result == 9799681
  end

  test "part two (test)" do
    input = Path.absname(@test_input)
    result = Aoc.Day11.part_two(input)

    assert result == 82000210
  end

  test "part two" do
    input = Path.absname(@real_input)
    result = Aoc.Day11.part_two(input)
    assert result == 513171773355
  end

end

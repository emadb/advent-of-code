defmodule Aoc.Day09Test do
  use ExUnit.Case
  @test_input "./test/inputs/day_09.txt"
  @real_input "./lib/inputs/day_09.txt"

  test "part one (test)" do
    input = Path.absname(@test_input)
    result = Aoc.Day09.part_one(input)

    assert result == 114
  end

  test "part one" do
    input = Path.absname(@real_input)
    result = Aoc.Day09.part_one(input)
    assert result == 1806615041
  end

  test "part two (test)" do
    input = Path.absname(@test_input)
    result = Aoc.Day09.part_two(input)

    assert result == 2
  end

  test "part two" do
    input = Path.absname(@real_input)
    result = Aoc.Day09.part_two(input)
    assert result == nil
  end

end

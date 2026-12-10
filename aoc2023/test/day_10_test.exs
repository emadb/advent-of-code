defmodule Aoc.Day10Test do
  use ExUnit.Case
  @test_input "./test/inputs/day_10.txt"
  @real_input "./lib/inputs/day_10.txt"

  test "part one (test)" do
    input = Path.absname(@test_input)
    result = Aoc.Day10.part_one(input)

    assert result == 8
  end

  test "part one" do
    input = Path.absname(@real_input)
    result = Aoc.Day10.part_one(input)
    assert result == 7066
  end

  test "part two (test)" do
    input = Path.absname("./test/inputs/day_10_2.txt")
    result = Aoc.Day10.part_two(input)

    assert result == 10
  end

  test "part two" do
    input = Path.absname(@real_input)
    result = Aoc.Day10.part_two(input)
    assert result == 401
  end

end

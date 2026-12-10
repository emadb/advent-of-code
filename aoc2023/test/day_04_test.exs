defmodule Aoc.Day04Test do
  use ExUnit.Case
  @test_input "./test/inputs/day_04.txt"
  @real_input "./lib/inputs/day_04.txt"

  test "part one (test)" do
    input = Path.absname(@test_input)
    result = Aoc.Day04.part_one(input)

    assert result == 13
  end

  test "part one" do
    input = Path.absname(@real_input)
    result = Aoc.Day04.part_one(input)
    assert result == 24175
  end

  test "part two (test)" do
    input = Path.absname(@test_input)
    result = Aoc.Day04.part_two(input)

    assert result == 30
  end

  test "part two" do
    input = Path.absname(@real_input)
    result = Aoc.Day04.part_two(input)
    assert result == 18846301
  end

end

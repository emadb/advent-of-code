defmodule Aoc.Day07Test do
  use ExUnit.Case
  @test_input "./test/inputs/day_07.txt"
  @real_input "./lib/inputs/day_07.txt"

  test "part one (test)" do
    input = Path.absname(@test_input)
    result = Aoc.Day07.part_one(input)

    assert result == 6440
  end

  test "part one" do
    input = Path.absname(@real_input)
    result = Aoc.Day07.part_one(input)
    assert result == 250120186
  end

  test "part two (test)" do
    input = Path.absname(@test_input)
    result = Aoc.Day07.part_two(input)

    assert result == 5905
  end

  test "part two" do
    input = Path.absname(@real_input)
    result = Aoc.Day07.part_two(input)
    assert result == 250665248
  end

end

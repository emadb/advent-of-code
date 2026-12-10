defmodule Aoc.Day01Test do
  use ExUnit.Case
  @test_input "./test/inputs/day_01.txt"
  @real_input "./lib/inputs/day_01.txt"

  test "part one (test)" do
    input = InputFile.get_lines_string(Path.absname(@test_input))
    result = Aoc.Day01.part_one(input)

    assert result == 34241
  end

  test "part one" do
    input = InputFile.get_lines_string(Path.absname(@real_input))
    result = Aoc.Day01.part_one(input)
    assert result == 3_408_471
  end

  test "part two (test)" do
    input = InputFile.get_lines_string(Path.absname("./test/inputs/day_01_2.txt"))
    result = Aoc.Day01.part_two(input)

    assert result == 51314
  end

  test "part two" do
    input = InputFile.get_lines_string(Path.absname(@real_input))
    result = Aoc.Day01.part_two(input)
    assert result == 5_109_803
  end
end

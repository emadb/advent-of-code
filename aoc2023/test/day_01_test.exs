defmodule Aoc.Day01Test do
  use ExUnit.Case
  @test_input "./test/inputs/day_01.txt"
  @real_input "./lib/inputs/day_01.txt"

  test "part one (test)" do
    input = InputFile.get_lines_string(Path.absname(@test_input))
    result = Aoc.Day01.part_one(input)

    assert result == 142
  end

  test "part one" do
    input = InputWeb.get_input(1, 2023)
    result = Aoc.Day01.part_one(String.split(input, "\n"))
    assert result == 55488
  end

  test "part two (test)" do
    input = InputFile.get_lines_string(Path.absname("./test/inputs/day_01_2.txt"))
    result = Aoc.Day01.part_two(input)

    assert result == 281
  end

  test "part two" do
    input = InputWeb.get_input(1, 2023)
    result = Aoc.Day01.part_two(String.split(input, "\n"))
    assert result == 55614
  end

end

defmodule Aoc.Day02Test do
  use ExUnit.Case
  @real_input "./lib/inputs/day_02.txt"

  test "part one (test)" do
    # input = InputFile.get_lines_integer()
    result = Aoc.Day02.part_one([1, 9, 10, 3, 2, 3, 11, 0, 99, 30, 40, 50])

    assert result == 3500
  end

  test "replace" do
    assert Aoc.Day02.replace_at([1, 4, 6, 3, 2], 1, 99) == [1, 99, 6, 3, 2]
    assert Aoc.Day02.replace_at([1, 4, 6, 3, 2], 0, 99) == [99, 4, 6, 3, 2]
    assert Aoc.Day02.replace_at([1, 4, 6, 3, 2], 3, 99) == [1, 4, 6, 99, 2]
  end

  test "part one" do
    input = InputFile.get_lines_integer(@real_input)
    result = Aoc.Day02.part_one(input)

    assert result == 3_716_250
  end

  # test "part two (test)" do
  #   result = Aoc.Day02.part_two([1, 9, 10, 3, 2, 3, 11, 0, 99, 30, 40, 50], 1202)

  #   assert result == 1202
  # end

  test "part two" do
    input = InputFile.get_lines_integer(@real_input)
    result = Aoc.Day02.part_two(input, 19_690_720)

    assert result == 6472
  end
end

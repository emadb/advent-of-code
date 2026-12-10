defmodule Aoc.Day08Test do
  use ExUnit.Case
  @test_input "./test/inputs/day_08.txt"
  @real_input "./lib/inputs/day_08.txt"

  # test "part one (test)" do
  #   input = Path.absname(@test_input)
  #   result = Aoc.Day08.part_one(input)

  #   assert result == 6
  # end

  # test "part one" do
  #   input = Path.absname(@real_input)
  #   result = Aoc.Day08.part_one(input)
  #   assert result == 16271
  # end

  test "part two (test)" do
    input = Path.absname("./test/inputs/day_08_2.txt")
    result = Aoc.Day08.part_two(input)

    assert result == 6
  end

  @tag timeout: :infinity
  test "part two" do
    input = Path.absname(@real_input)
    result = Aoc.Day08.part_two(input)
    assert result == 14265111103729
  end

end

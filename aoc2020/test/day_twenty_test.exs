defmodule Aoc.DayTwentyTest do
  use ExUnit.Case
  @fake_input "./test/fake_inputs/day_twenty.txt"
  @real_input "./lib/inputs/day_twenty.txt"

  test "part one (fake)" do
    input = Path.absname(@fake_input)
    result = Aoc.DayTwenty.part_one(input)

    assert result == 20_899_048_083_289
  end

  # test "part one" do
  #   input = Path.absname(@real_input)
  #   result = Aoc.DayTwelve.part_one(input)

  #   assert result == 521
  # end

  # test "part two (fake)" do
  #   input = Path.absname(@fake_input)
  #   result = Aoc.DayTwelve2.part_two(input)

  #   assert result == 286
  # end

  # test "part two" do
  #   input = Path.absname(@real_input)
  #   result = Aoc.DayTwelve2.part_two(input)

  #   assert result == 22848
  # end
end

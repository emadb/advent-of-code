defmodule Aoc.DayFiveteenTest do
  use ExUnit.Case
  @day 15
  @fake_input "./test/fake_inputs/day_#{@day}.txt"
  @real_input "./lib/inputs/day_#{@day}.txt"

  test "part one (fake)" do
    input = Path.absname(@fake_input)
    result = Aoc.DayFiveteen.part_one(input)

    assert result == 40
  end

  # test "part one" do
  #   input = Path.absname(@real_input)
  #   result = Aoc.DayFiveteen.part_one(input)
  #   assert result == 1722
  # end

  # test "part two (fake)" do
  #   input = Path.absname(@fake_input)
  #   result = Aoc.DayFiveteen.part_two(input)

  #   assert result == 5
  # end

  # test "part two" do
  #   input = Path.absname(@real_input)
  #   result = Aoc.DayFiveteen.part_two(input)

  #   assert result == 1748
  # end
end

defmodule Aoc.Day06Test do
  use ExUnit.Case
  @test_input "./test/inputs/day_06.txt"
  @real_input "./lib/inputs/day_06.txt"

  test "part one (test)" do

    races = [{7, 9}, {15, 40}, {30, 200}]

    result = Aoc.Day06.part_one(races)

    assert result == 288
  end

  test "part one" do
    races = [{46, 358}, {68, 1054}, {98, 1807}, {66, 1080}]
    result = Aoc.Day06.part_one(races)
    assert result == 138915
  end

  test "part two (test)" do
    races = [{71530, 940200}]
    result = Aoc.Day06.part_one(races)
    assert result == 71503
  end

  test "part two" do
    races = [{46689866, 358105418071080}]
    result = Aoc.Day06.part_one(races)
    assert result == 138915
  end

end

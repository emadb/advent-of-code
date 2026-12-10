defmodule Aoc.Day05 do
  def part_one(input, input_value) do
    input
    |> execute(input, input_value)
    |> List.first()
  end

  def parse(op) do
    opcode = rem(op, 100)
    m1 = div(rem(op, 1000), 100)
    m2 = div(rem(op, 10000), 1000)
    {m1, m2, opcode}
  end

  # Main execution function
  def execute([op | rest], input, input_value) do
    {m1, m2, p} = parse(op)
    execute_op([p | rest], input, m1, m2, input_value)
  end

  # Opcode 1 - Addition
  def execute_op([1, x, y, pos | rest], input, m1, m2, input_value) do
    new_input = replace_at(input, pos, get_param(m1, input, x) + get_param(m2, input, y))
    execute(rest, new_input, input_value)
  end

  # Opcode 2 - Multiplication
  def execute_op([2, x, y, pos | rest], input, m1, m2, input_value) do
    new_input = replace_at(input, pos, get_param(m1, input, x) * get_param(m2, input, y))
    execute(rest, new_input, input_value)
  end

  # Opcode 3 - Input
  def execute_op([3, x | rest], input, _m1, _m2, input_value) do
    new_input = replace_at(input, x, input_value)
    execute(rest, new_input, input_value)
  end

  # Opcode 4 - Output
  def execute_op([4, x | rest], input, m1, _m2, input_value) do
    IO.puts("Output: #{get_param(m1, input, x)}")
    execute(rest, input, input_value)
  end

  # Opcode 99 - Halt
  def execute_op([99 | _rest], input, _m1, _m2, _input_value) do
    input
  end

  # Handle other unexpected opcodes
  def execute_op([op | _rest], _input, _m1, _m2, _input_value) do
    raise "Unknown opcode: #{op}"
  end

  # Function to fetch the parameter's value based on the mode
  def get_param(0, input, value) do
    # Position mode
    Enum.at(input, value)
  end

  def get_param(1, _input, value) do
    # Immediate mode
    value
  end

  # Function to replace a value at a specific index
  defp replace_at(list, index, value) do
    List.update_at(list, index, fn _ -> value end)
  end
end

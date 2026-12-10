defmodule Aoc.Day052 do
  def part_one(input, input_value) do
    execute(input, input_value, 0)
  end

  def execute(program, input_value, pointer) do
    {opcode, modes} = parse_instruction(Enum.at(program, pointer))

    case opcode do
      # Addition
      1 ->
        [x, y, pos | _] = Enum.slice(program, pointer + 1, 3)

        new_program =
          replace_at(
            program,
            pos,
            get_value(program, x, Enum.at(modes, 0)) + get_value(program, y, Enum.at(modes, 1))
          )

        execute(new_program, input_value, pointer + 4)

      # Multiplication
      2 ->
        [x, y, pos | _] = Enum.slice(program, pointer + 1, 3)

        new_program =
          replace_at(
            program,
            pos,
            get_value(program, x, Enum.at(modes, 0)) * get_value(program, y, Enum.at(modes, 1))
          )

        execute(new_program, input_value, pointer + 4)

      # Input
      3 ->
        [pos | _] = Enum.slice(program, pointer + 1, 1)
        new_program = replace_at(program, pos, input_value)
        execute(new_program, input_value, pointer + 2)

      # Output
      4 ->
        [pos | _] = Enum.slice(program, pointer + 1, 1)
        IO.puts("Output: #{get_value(program, pos, Enum.at(modes, 0))}")
        execute(program, input_value, pointer + 2)

      # Jump-if-true
      5 ->
        [x, y | _] = Enum.slice(program, pointer + 1, 2)

        if get_value(program, x, Enum.at(modes, 0)) != 0 do
          execute(program, input_value, get_value(program, y, Enum.at(modes, 1)))
        else
          execute(program, input_value, pointer + 3)
        end

      # Jump-if-false
      6 ->
        [x, y | _] = Enum.slice(program, pointer + 1, 2)

        if get_value(program, x, Enum.at(modes, 0)) == 0 do
          execute(program, input_value, get_value(program, y, Enum.at(modes, 1)))
        else
          execute(program, input_value, pointer + 3)
        end

      # Less than
      7 ->
        [x, y, pos | _] = Enum.slice(program, pointer + 1, 3)

        new_program =
          if get_value(program, x, Enum.at(modes, 0)) < get_value(program, y, Enum.at(modes, 1)) do
            replace_at(program, pos, 1)
          else
            replace_at(program, pos, 0)
          end

        execute(new_program, input_value, pointer + 4)

      # Equals
      8 ->
        [x, y, pos | _] = Enum.slice(program, pointer + 1, 3)

        new_program =
          if get_value(program, x, Enum.at(modes, 0)) == get_value(program, y, Enum.at(modes, 1)) do
            replace_at(program, pos, 1)
          else
            replace_at(program, pos, 0)
          end

        execute(new_program, input_value, pointer + 4)

      # Halt
      99 ->
        :halted

      _ ->
        raise "Unknown opcode: #{opcode} at position #{pointer}"
    end
  end

  # Position mode
  defp get_value(program, param, 0), do: Enum.at(program, param)
  # Immediate mode
  defp get_value(_program, param, 1), do: param

  def parse_instruction(instruction) do
    opcode = rem(instruction, 100)
    modes = instruction |> div(100) |> Integer.digits() |> Enum.reverse()
    {opcode, modes ++ [0, 0, 0]}
  end

  defp replace_at(list, index, value) do
    List.update_at(list, index, fn _ -> value end)
  end
end

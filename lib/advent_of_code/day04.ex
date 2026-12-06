defmodule AdventOfCode.Day04 do
  def find_lowest_num_instructions_for_barcode(barcode) do
    length = Enum.count(barcode)

    1..length//1
    |> Enum.find(fn num_instructions ->
      Enum.all?(0..num_instructions, fn offset ->
        barcode
        |> Stream.drop(offset)
        |> Stream.take_every(num_instructions)
        |> Stream.reject(&(&1 == "?"))
        |> Stream.uniq()
        |> Enum.take(2)
        |> case do
          [_, _] -> false
          _ -> true
        end
      end)
    end)
  end

  def part1(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&String.graphemes/1)
    |> Enum.sum_by(&find_lowest_num_instructions_for_barcode/1)
  end

  def part2(input) do
    input
    |> String.replace("\n", "")
    |> String.graphemes()
    |> find_lowest_num_instructions_for_barcode()
  end
end

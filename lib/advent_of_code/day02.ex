defmodule AdventOfCode.Day02 do
  @sequence "roygbv"

  def part1(command) do
    generate_index_map(@sequence)
    |> map_command_to_indexes(command)
    |> process_index_based_command()
  end

  def part2(command) do
    generate_index_map(@sequence)
    |> map_command_to_indexes(command)
    # Sort high to low, but put zeroes in front
    |> Enum.sort(fn
      0, _ -> true
      _, 0 -> false
      a, b -> a >= b
    end)
    |> process_index_based_command()
  end

  def generate_index_map(sequence) do
    sequence
    |> String.graphemes()
    |> Enum.with_index()
    |> Enum.reduce(%{}, fn {x, index}, map ->
      Map.put(map, x, index)
    end)
  end

  def map_command_to_indexes(index_map, command) do
    command
    |> String.trim()
    |> String.graphemes()
    |> Enum.map(&Map.get(index_map, &1))
  end

  def process_index_based_command(index_based_command) do
    index_based_command
    |> Enum.reduce(%{acc: 0, prev: 0}, fn current_number,
                                          %{acc: accumulator, prev: previous_number} ->
      case current_number do
        n when n > previous_number ->
          %{acc: accumulator + (n - previous_number), prev: current_number}

        n ->
          %{
            acc: accumulator + (String.length(@sequence) - previous_number) + n,
            prev: current_number
          }
      end
    end)
    |> Map.get(:acc)
  end
end

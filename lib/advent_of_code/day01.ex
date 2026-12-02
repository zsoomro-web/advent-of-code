defmodule AdventOfCode.Day01 do
  def generate_frequency_map(input) do
    String.split(input, "\n", trim: true)
    |> Enum.map(&String.to_integer/1)
    |> Enum.reduce(%{}, fn element, map ->
      Map.update(map, element, 0, fn x ->
        case x do
          nil -> 1
          existing_val -> existing_val + 1
        end
      end)
    end)
  end

  def reduce_into_3_heap(frequency_map, heap) do
    frequency_map
    |> Enum.reduce(heap, fn {id, frequency}, heap ->
      case Heap.size(heap) do
        size when size >= 3 ->
          heap
          |> Heap.push({frequency, id})
          |> Heap.pop()

        _ ->
          Heap.push(heap, {frequency, id})
      end
    end)
  end

  def multiply_values_in_heap(heap) do
    heap
    |> Enum.map(fn {_key, value} -> value end)
    |> Enum.reduce(1, &(&1 * &2))
  end

  def part1(input) do
    generate_frequency_map(input)
    |> reduce_into_3_heap(Heap.min())
    |> multiply_values_in_heap()
  end

  def part2(input) do
    generate_frequency_map(input)
    |> reduce_into_3_heap(Heap.max())
    |> multiply_values_in_heap()
  end
end

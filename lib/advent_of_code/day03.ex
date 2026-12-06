defmodule AdventOfCode.Day03 do
  def part1(input) do
    char_list =
      input
      |> String.split("\n", trim: true)
      |> Enum.map(fn row ->
        row
        |> String.graphemes()
      end)

    row_length = Enum.count(char_list)
    column_length = char_list |> Enum.at(0) |> Enum.count()

    char_list
    |> Enum.with_index()
    |> Enum.sum_by(fn {row, row_index} ->
      row_space = row_length - row_index - 1

      row
      |> Enum.with_index()
      |> Enum.sum_by(fn {_cell, col_index} ->
        col_space = column_length - col_index - 1
        expansion_space = min(row_space, col_space)

        Enum.sum_by(1..expansion_space//1, fn offset ->
          row_index_2 = row_index + offset
          col_index_2 = col_index + offset

          # Top left of square is the row_index, col_index
          # Top right of square is row_index, col_index_2
          # Bottom right of square is row_index_2, col_index_2
          # Bottom left of square is row_index_2, col_index
          top_left = char_list |> Enum.at(row_index) |> Enum.at(col_index)
          top_right = char_list |> Enum.at(row_index) |> Enum.at(col_index_2)
          bottom_right = char_list |> Enum.at(row_index_2) |> Enum.at(col_index_2)
          bottom_left = char_list |> Enum.at(row_index_2) |> Enum.at(col_index)

          if top_left == "#" and top_right == "#" and bottom_right == "#" and
               bottom_left == "#" do
            # IO.inspect(
            #   {{row_index, col_index}, {row_index, col_index_2}, {row_index_2, col_index_2},
            #    {row_index_2, col_index}}
            # )

            1
          else
            0
          end
        end)
      end)
    end)
    |> dbg()
  end

  def safe_index(input, x, y) do
    if x in 0..(Enum.count(input) - 1) and y in 0..(Enum.count(Enum.at(input, 0)) - 1) do
      input |> Enum.at(x) |> Enum.at(y)
    else
      "."
    end
  end

  def part2(input) do
    char_list =
      input
      |> String.split("\n", trim: true)
      |> Enum.map(fn row ->
        row
        |> String.graphemes()
      end)

    row_length = Enum.count(char_list)
    column_length = char_list |> Enum.at(0) |> Enum.count()

    char_list
    |> Enum.with_index()
    |> Enum.sum_by(fn {row, row_index} ->
      row_space = row_length - row_index - 1

      row
      |> Enum.with_index()
      |> Enum.sum_by(fn {_cell, col_index} ->
        expansion_space = min(row_space, column_length - 1)

        Enum.sum_by(1..expansion_space//1, fn offset ->
          Enum.sum_by(0..(offset - 1)//1, fn row_offset ->
            col_offset = offset - row_offset

            # IO.inspect({row_offset, col_offset})

            # Top left of square is the row_index, col_index
            # Top right of square is row_index, col_index_2
            # Bottom right of square is row_index_2, col_index_2
            # Bottom left of square is row_index_2, col_index
            top_left = safe_index(char_list, row_index, col_index)
            top_right = safe_index(char_list, row_index + row_offset, col_index + col_offset)

            bottom_right =
              safe_index(
                char_list,
                row_index + offset,
                col_index + col_offset - row_offset
              )

            bottom_left = safe_index(char_list, row_index + col_offset, col_index - row_offset)

            if top_left == "#" and top_right == "#" and bottom_right == "#" and
                 bottom_left == "#" do
              # IO.inspect(
              #   {{row_index, col_index}, {row_index, col_index_2}, {row_index_2, col_index_2},
              #    {row_index_2, col_index}}
              # )

              1
            else
              0
            end
          end)
        end)
      end)
    end)
    |> dbg()
  end
end

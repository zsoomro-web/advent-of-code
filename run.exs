fail = fn message ->
  IO.puts(:stderr, "Error: #{message}")
  System.halt(1)
end

{options, arguments, invalid} =
  OptionParser.parse(System.argv(),
    strict: [day: :integer, part: :integer, input: :string, source: :string]
  )

if arguments != [] or invalid != [] do
  fail.("Usage: mix run run.exs [--day N] [--part 1|2] [--input PATH] [--source PATH]")
end

source = Keyword.get(options, :source, "")

source_day =
  case Regex.run(~r/^day(\d+)(?:_test)?\.(?:ex|exs|txt)$/, Path.basename(source)) do
    [_, number] -> String.to_integer(number)
    nil -> 1
  end

day = Keyword.get(options, :day, source_day)
part = Keyword.get(options, :part, 1)

if day < 1 do
  fail.("Day must be a positive number.")
end

if part not in [1, 2] do
  fail.("Part must be 1 or 2.")
end

day_name = day |> Integer.to_string() |> String.pad_leading(2, "0")
module = Module.concat(AdventOfCode, "Day#{day_name}")

function =
  if part == 1 do
    :part1
  else
    :part2
  end

if not Code.ensure_loaded?(module) or not function_exported?(module, function, 1) do
  fail.("Define #{inspect(module)}.#{function}/1 in lib/advent_of_code/day#{day_name}.ex.")
end

input_path = Keyword.get(options, :input, Path.join(__DIR__, "inputs/day#{day_name}.txt"))

input =
  case File.read(input_path) do
    {:ok, text} ->
      text

    {:error, reason} ->
      fail.(
        "Cannot read #{input_path}: #{:file.format_error(reason)}. Save your input there or use --input PATH."
      )
  end

IO.puts("\nDay #{day_name} · Part #{part}")
IO.puts("Input: #{input_path}\n")
{elapsed, result} = :timer.tc(fn -> apply(module, function, [input]) end)
IO.inspect(result, label: "Result", limit: :infinity, printable_limit: :infinity)
IO.puts("Time: #{Float.round(elapsed / 1_000, 3)} ms")

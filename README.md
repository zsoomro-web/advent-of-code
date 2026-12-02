# Advent of Code · Elixir

A personal workspace for Advent of Code in Elixir. Personal inputs stay in the Git-ignored inputs folder.

## Open and check

Open this folder in Zed:

```sh
zed ~/Developer/advent-of-code
```

Zed is the editor; the programming language is Elixir.

Open a new terminal and run:

```sh
cd ~/Developer/advent-of-code
elixir --version
mix deps.get
mix format --check-formatted
mix compile --warnings-as-errors
mix test
```

Heap is managed by Mix; run `mix deps.get` after a fresh clone. There are no puzzle tests yet. `mix test` reports `Result: 0 tests` until you add some.

## Run with a shortcut

While editing a day code file, test file, or input file in Zed:

- **Cmd+Enter** runs part 1.
- **Cmd+Option+Enter** runs part 2.
- **Cmd+Shift+Enter** runs the tests.

The run shortcuts save your files, select the day from the open filename (`day01.ex`, `day01_test.exs`, or `day01.txt`), read `inputs/day01.txt`, and call the matching function with the raw file contents. Output, the return value, and elapsed time appear in the terminal while focus stays in the editor. Files without a day number default to day 1.

For day 1, the runner calls:

```elixir
AdventOfCode.Day01.part1(File.read!("inputs/day01.txt"))
```

The runner passes the input file contents to your function without changing them. Add your own input at `inputs/day01.txt`. Add more days using the same naming convention.

You can also run directly from the terminal:

```sh
mix run run.exs --day 1 --part 1
mix run run.exs --day 1 --part 2
mix run run.exs --day 1 --part 1 --input inputs/example.txt
```

Missing input files and missing day functions produce a clear error. A function that raises an error still shows its normal Elixir error and stack trace.

The shortcuts are in `~/.config/zed/keymap.json`; the commands are in `.zed/tasks.json`. They use [Zed's built-in task system](https://zed.dev/docs/tasks#custom-keybindings-for-tasks).

## Work on a day

- Code: `lib/advent_of_code/day01.ex`
- Tests: `test/advent_of_code/day01_test.exs`
- Your input: `inputs/day01.txt` (ignored by Git)

Day functions receive the raw input text. Implement them and their tests yourself; the runner contains only file loading, function dispatch, and output display.

Start an interactive Elixir session with the project loaded:

```sh
iex -S mix
```

From that session, run whichever part you are working on:

```elixir
AdventOfCode.Day01.part1(File.read!("inputs/day01.txt"))
```

Run a single test file or format your code:

```sh
mix test test/advent_of_code/day01_test.exs
mix format
```

For another day, copy the code and test files and rename their modules. In Zed, press **Cmd+Shift+P**, run **task: spawn**, and choose an **Elixir:** task to compile, test, format, or start IEx. Use **debugger: start** → **Debug tests** to run tests in the debugger.

Elixir formatting runs on save. AI features and AI edit predictions are disabled in this Zed installation.

## Git

The default branch is `main`. Personal input files and machine-specific setup notes are excluded from Git.

Keep personal inputs, session cookies, and credentials out of Git.

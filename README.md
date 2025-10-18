# Elixir Compile-Time Macro

This project demonstrates an Elixir macro that prints compile-time information and saves it to a randomly named `.ex` file.

## How It Works

The `print_and_save_compile_info/1` macro captures compile-time information including:

- The message passed to the macro
- The module where the macro is called
- The file path where the macro is invoked
- The line number where the macro is called
- The timestamp of compilation

It then:

1. Generates a random filename using `:crypto.strong_rand_bytes/1`
2. Saves the compile-time information to the randomly named `.ex` file
3. Prints the information to the console during compilation

## Files Generated

Each time the macro is used during compilation, a new randomly named `.ex` file is created containing the compile-time data in Elixir map format.

## Usage

The macro can be used anywhere in your Elixir code where you want to capture compile-time information:

```elixir
defmodule MyModule do
  require CompileTimeMacro

  CompileTimeMacro.print_and_save_compile_info("This info will be saved at compile time")
end
```

## Example Output

When you run the example, you'll see output like:

```
Compile-time info saved to: 30ec06a92ce88ce8bcda.ex
Compile-time info: %{
  file: "/workspace/example_usage.ex",
  line: 45,
  message: "Compile-time message from ExampleModule",
  module: ExampleModule,
  timestamp: ~U[2025-10-18 08:04:58.028808Z]
}
```

And a new file with a random name will be created containing the same information.
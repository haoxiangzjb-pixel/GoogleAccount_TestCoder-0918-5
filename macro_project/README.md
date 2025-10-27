# Compile Info Macro for Elixir

This project defines an Elixir macro that prints compile-time information and saves it to a randomly named `.ex` file.

## The Macro

The `CompileInfoMacro` module defines a macro called `print_compile_info/1` that:

1. Gathers compile-time information including:
   - Module name
   - File path
   - Function context
   - Line number
   - Timestamp
   - Node information
   - Elixir and OTP versions

2. Prints this information to the console during compilation

3. Saves the information to a randomly named `.ex` file in the current directory

## Usage

To use the macro:

1. Create a file called `compile_info_macro.ex` with the content from `lib/compile_info_macro.ex`
2. Require the module in your code
3. Call the macro with an optional description

Example:
```elixir
defmodule TestModule do
  require CompileInfoMacro

  def test_function do
    CompileInfoMacro.print_compile_info("Testing the compile info macro")
    :ok
  end
end
```

## Files

- `lib/compile_info_macro.ex` - The main macro implementation
- `test_macro.exs` - Example usage of the macro
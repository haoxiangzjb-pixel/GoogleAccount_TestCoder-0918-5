# Implementation Notes: Compile Info Macro

## Overview
This project implements an Elixir macro that captures and displays compile-time information, then saves it to a randomly named .ex file.

## Key Features

1. **Compile-time Information Gathering**: The macro uses `__CALLER__` to gather contextual information at compile time, including:
   - Module name
   - File path
   - Function context
   - Line number
   - Current timestamp
   - Node information
   - Elixir and OTP versions

2. **Random File Generation**: Uses `:crypto.strong_rand_bytes(10)` to generate cryptographically secure random bytes, then encodes them as hexadecimal to create a unique filename with the .ex extension.

3. **Information Storage**: Saves the compile-time information as valid Elixir code that can be read back later.

## Technical Details

- The macro uses `Macro.escape/1` to safely handle the compile-time information when generating the code to be written to the file
- The `quote do` block ensures the macro returns valid Elixir AST
- The file is written to the current working directory with a random name

## Usage Example

```elixir
defmodule TestModule do
  require CompileInfoMacro

  def test_function do
    CompileInfoMacro.print_compile_info("Description of this usage")
  end
end
```

This would print the compile-time information to the console and create a file with a name like `a1b2c3d4e5.ex` containing the information as Elixir data.

## Files in this Project

- `lib/compile_info_macro.ex`: Main implementation of the macro
- `test_macro.exs`: Example usage of the macro
- `mix.exs`: Mix project file for using as a dependency
- `README.md`: General documentation
- `SAMPLE_OUTPUT.txt`: Example of expected output
- `IMPLEMENTATION_NOTES.md`: This file
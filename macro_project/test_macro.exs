# Import the macro module
defmodule TestModule do
  require CompileInfoMacro

  def test_function do
    CompileInfoMacro.print_compile_info("Testing the compile info macro")
    :ok
  end

  defmacro test_macro do
    CompileInfoMacro.print_compile_info("From within another macro")
    quote do
      :macro_result
    end
  end
end

# Call the function to trigger the macro at compile time
TestModule.test_function()

# Use the macro to trigger it again
TestModule.test_macro()
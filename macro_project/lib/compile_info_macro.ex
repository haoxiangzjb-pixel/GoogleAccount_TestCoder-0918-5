defmodule CompileInfoMacro do
  @moduledoc """
  A module that defines a macro to print compile-time information 
  and save it to a randomly named .ex file.
  """

  defmacro print_compile_info(description \\ "") do
    # Get compile-time information
    file = __CALLER__.file
    module = __CALLER__.module
    function = __CALLER__.function
    line = __CALLER__.line

    # Generate compile-time information
    compile_info = %{
      description: description,
      module: module,
      file: file,
      function: function,
      line: line,
      timestamp: DateTime.utc_now(),
      node: Node.self(),
      elixir_version: System.version(),
      otp_version: System.otp_release()
    }

    # Print compile-time information
    IO.puts("Compile-time information:")
    IO.puts("=========================")
    IO.puts("Description: #{description}")
    IO.puts("Module: #{inspect(module)}")
    IO.puts("File: #{file}")
    IO.puts("Function: #{inspect(function)}")
    IO.puts("Line: #{line}")
    IO.puts("Timestamp: #{DateTime.to_iso8601(compile_info.timestamp)}")
    IO.puts("Node: #{inspect(compile_info.node)}")
    IO.puts("Elixir Version: #{compile_info.elixir_version}")
    IO.puts("OTP Version: #{compile_info.otp_version}")
    IO.puts("")

    # Generate random filename
    random_filename = 
      :crypto.strong_rand_bytes(10) 
      |> Base.encode16(case: :lower)
      |> Kernel.<>(".ex")

    # Convert compile info to Elixir code representation
    compile_info_code = Macro.to_string(quote do: unquote(Macro.escape(compile_info)))

    # Write to randomly named file
    file_path = Path.join(File.cwd!(), random_filename)
    File.write!(file_path, compile_info_code <> "\n")

    IO.puts("Compile-time information saved to: #{file_path}")

    # The macro returns nil as it's for side effects only
    quote do
      nil
    end
  end
end
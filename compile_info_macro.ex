defmodule CompileInfoMacro do
  @moduledoc """
  定义一个宏用于在编译时打印信息并保存到随机命名的.ex文件中
  """

  defmacro print_and_save_compile_info do
    # 获取编译时信息
    compile_info = %{
      module: __CALLER__.module,
      file: __CALLER__.file,
      line: __CALLER__.line,
      function: __CALLER__.function,
      timestamp: DateTime.utc_now() |> DateTime.to_string()
    }

    # 打印编译时信息
    IO.puts("编译时信息:")
    IO.puts("  模块: #{inspect(compile_info.module)}")
    IO.puts("  文件: #{compile_info.file}")
    IO.puts("  行号: #{compile_info.line}")
    IO.puts("  函数: #{inspect(compile_info.function)}")
    IO.puts("  时间戳: #{compile_info.timestamp}")

    # 生成随机文件名
    random_filename = "compile_info_#{:rand.uniform(1000000)}.ex"
    
    # 准备要写入文件的信息
    file_content = """
    # 编译时信息
    # 生成时间: #{compile_info.timestamp}
    
    %{
      module: #{inspect(compile_info.module)},
      file: "#{compile_info.file}",
      line: #{compile_info.line},
      function: #{inspect(compile_info.function)},
      timestamp: "#{compile_info.timestamp}"
    }
    """
    
    # 将信息写入随机命名的文件
    File.write!(random_filename, file_content)
    IO.puts("编译时信息已保存到文件: #{random_filename}")

    # 返回一个简单的值，因为宏需要返回有效的Elixir表达式
    quote do
      unquote(Macro.escape(compile_info))
    end
  end
end

# 使用示例
defmodule ExampleModule do
  require CompileInfoMacro

  def example_function do
    # 调用宏来打印编译时信息并保存到文件
    compile_info = CompileInfoMacro.print_and_save_compile_info()
    IO.puts("函数内部，编译信息: #{inspect(compile_info)}")
    :ok
  end
end

# 使用示例
defmodule AnotherExample do
  require CompileInfoMacro

  def other_function do
    # 再次调用宏展示其功能
    compile_info = CompileInfoMacro.print_and_save_compile_info()
    {:ok, compile_info}
  end
end

# 要使用此代码，请在安装Elixir后运行以下命令：
# elixir compile_info_macro.ex
#
# 或者在iex中编译：
# iex compile_info_macro.ex
# iex> ExampleModule.example_function()
# iex> AnotherExample.other_function()
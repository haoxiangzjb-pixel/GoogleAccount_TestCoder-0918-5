defmodule CompileTimeMacro do
  defmacro print_and_save_compile_info do
    # 获取编译时信息
    compile_info = %{
      file: __CALLER__.file,
      module: __CALLER__.module,
      function: __CALLER__.function,
      line: __CALLER__.line,
      timestamp: DateTime.utc_now()
    }

    # 打印编译时信息
    IO.puts("编译时信息:")
    IO.puts("文件: #{inspect(compile_info.file)}")
    IO.puts("模块: #{inspect(compile_info.module)}")
    IO.puts("函数: #{inspect(compile_info.function)}")
    IO.puts("行号: #{inspect(compile_info.line)}")
    IO.puts("时间戳: #{inspect(compile_info.timestamp)}")

    # 生成随机文件名
    random_name = :crypto.strong_rand_bytes(16) |> Base.encode16(case: :lower)
    filename = "/workspace/#{random_name}.ex"

    # 将信息保存到随机命名的文件中
    File.write!(filename, """
    # 编译时信息 - #{compile_info.timestamp}
    # 文件: #{inspect(compile_info.file)}
    # 模块: #{inspect(compile_info.module)}
    # 函数: #{inspect(compile_info.function)}
    # 行号: #{inspect(compile_info.line)}

    compile_info = %{
      file: #{inspect(compile_info.file)},
      module: #{inspect(compile_info.module)},
      function: #{inspect(compile_info.function)},
      line: #{inspect(compile_info.line)},
      timestamp: #{inspect(compile_info.timestamp)}
    }
    """)

    IO.puts("编译时信息已保存到文件: #{filename}")

    # 返回 nil 以避免在宏调用处产生额外值
    quote do
      nil
    end
  end
end

# 使用宏的示例
defmodule TestModule do
  require CompileTimeMacro

  def test_function do
    CompileTimeMacro.print_and_save_compile_info()
    :ok
  end
end
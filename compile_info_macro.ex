defmodule CompileInfoMacro do
  @moduledoc """
  定义一个宏用于打印编译时信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_info() do
    # 获取当前时间戳
    timestamp = DateTime.utc_now() |> DateTime.to_unix()
    
    # 生成随机数以确保文件名唯一
    random_suffix = :rand.uniform(1000000)
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"
    
    # 获取编译时信息
    compile_info = %{
      module: __CALLER__.module,
      file: __CALLER__.file,
      function: __CALLER__.function,
      timestamp: timestamp,
      random_suffix: random_suffix
    }
    
    # 将信息保存到文件
    File.write!(filename, """
    # 编译时信息
    # 生成时间: #{DateTime.utc_now() |> DateTime.to_string()}
    
    %{
      module: #{inspect(compile_info.module)},
      file: #{inspect(compile_info.file)},
      function: #{inspect(compile_info.function)},
      timestamp: #{inspect(compile_info.timestamp)},
      random_suffix: #{inspect(compile_info.random_suffix)}
    }
    """)
    
    # 在编译时打印信息
    IO.puts("编译时信息已保存到文件: #{filename}")
    IO.inspect(compile_info, label: "编译时信息")
    
    quote do
      unquote(Macro.escape(compile_info))
    end
  end
end

# 使用示例
defmodule TestModule do
  require CompileInfoMacro
  
  def test_function do
    # 使用宏获取编译时信息
    compile_info = CompileInfoMacro.print_compile_info()
    IO.puts("在运行时访问编译信息: #{inspect(compile_info)}")
    compile_info
  end
end

# 立即执行宏以演示功能
CompileInfoMacro.print_compile_info()
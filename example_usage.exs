# Elixir宏示例：打印编译时信息并保存到随机命名的.ex文件中

# 加载宏定义
Code.require_file("compile_info_macro.ex")

# 使用宏
defmodule ExampleModule do
  import CompileInfoMacro

  def example_function do
    print_compile_info("Example message from example_function")
    :example_result
  end

  def another_function(x, y) do
    print_compile_info("Processing #{x} and #{y}")
    x + y
  end
end

# 定义一个使用宏的模块，这个宏在编译时就会执行
defmodule MacroTestModule do
  import CompileInfoMacro
  
  # 这个宏在编译时就会执行
  print_compile_info("Macro called at module level")
  
  def test_function do
    IO.puts("Test function executed")
  end
end

# 调用函数来触发宏
ExampleModule.example_function()
ExampleModule.another_function(5, 10)
MacroTestModule.test_function()

IO.puts("All compile-time info has been saved to randomly named .ex files!")
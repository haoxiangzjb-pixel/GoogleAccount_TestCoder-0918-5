# Elixir 编译时信息宏

这个项目定义了一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 功能

- 在编译时获取并打印当前上下文信息
- 生成包含编译时信息的随机命名.ex文件
- 信息包括：
  - 当前文件路径
  - 当前模块
  - 当前函数
  - 时间戳
  - 节点信息
  - Elixir版本
  - OTP版本

## 文件说明

- `compile_time_macro.ex` - 包含宏定义的主文件
- `test_macro.exs` - 测试宏的示例脚本
- `compile_info_*.ex` - 自动生成的包含编译时信息的文件（文件名随机）

## 使用方法

1. 引入宏模块
2. 在需要记录编译时信息的地方调用 `print_compile_info()` 宏
3. 编译时会自动生成包含信息的随机命名.ex文件

## 示例代码

```elixir
defmodule Example do
  require CompileTimeMacro
  
  def test_function do
    CompileTimeMacro.print_compile_info()
    "Hello from test function"
  end
end
```

当编译上述代码时，宏会在编译时执行，打印相关信息并生成一个随机命名的.ex文件。
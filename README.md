# Elixir 编译时信息宏

这个项目定义了一个Elixir宏，用于打印编译时信息并将其保存到随机命名的.ex文件中。

## 功能

- 打印编译时信息到控制台
- 将编译时信息保存到随机命名的.ex文件中
- 包含以下信息：
  - 模块名称
  - 文件路径
  - 行号
  - 函数名称
  - 时间戳
  - 节点信息

## 宏定义

`CompilerInfoMacro.print_compile_time_info/1` 宏可以接受一个可选的模块名称参数，如果没有提供则使用调用者的模块。

## 使用方法

```elixir
defmodule ExampleModule do
  require CompilerInfoMacro
  
  def example_function do
    CompilerInfoMacro.print_compile_time_info(__MODULE__)
    :ok
  end
end
```

## 输出

宏会在编译时执行，打印信息到控制台，并生成一个随机命名的.ex文件，文件名格式为 `compile_info_XXXXXXXXXXXXXXXX.ex`，其中X是十六进制字符。

## 示例输出

```
=== 编译时信息 ===
模块: ExampleModule
文件: /workspace/example.ex
行号: 10
函数: {:example_function, 0}
时间戳: 2025-10-18 22:18:45.748647Z
节点: nonode@nohost
=================
编译时信息已保存到文件: compile_info_2c1fadc2e4752f18.ex
```

生成的文件内容：
```elixir
# 编译时信息 - 2025-10-18 22:18:45.748647Z
%{
  module: ExampleModule,
  file: "/workspace/example.ex",
  line: 10,
  function: {:example_function, 0},
  timestamp: "2025-10-18 22:18:45.748647Z",
  node: :nonode@nohost
}
```
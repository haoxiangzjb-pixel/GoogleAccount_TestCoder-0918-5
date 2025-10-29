# Elixir 编译时信息宏

这个项目定义了一个Elixir宏，用于在编译时收集和保存模块信息到随机命名的.ex文件中。

## 功能特点

- 在编译时捕获模块信息
- 生成随机文件名保存编译信息
- 在控制台打印编译时信息
- 保存的信息包括：
  - 模块名称
  - 编译时间
  - 源文件名
  - 代码行号
  - 宏调用时间

## 文件说明

- `compiler_macro.ex` - 包含宏定义的主文件
- `example_usage.exs` - 宏的使用示例
- `compile_info_*.ex` - 随机命名的编译信息输出文件

## 如何使用

```elixir
defmodule YourModule do
  require CompilerMacro
  CompilerMacro.print_compile_time_info(__MODULE__)
  
  # 您的模块代码
end
```

## 实现细节

宏使用了以下Elixir特性：
- `__CALLER__` 获取调用上下文信息
- `quote` 和 `unquote` 进行代码注入
- `:crypto.strong_rand_bytes/1` 生成加密安全的随机数
- `DateTime.utc_now/0` 获取当前时间

每次编译时，宏都会生成一个唯一的随机命名文件，其中包含编译时捕获的所有信息。
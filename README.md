# Elixir Compile Info Macro

这是一个Elixir宏，用于在编译时收集信息并将其保存到随机命名的.ex文件中。

## 功能

- 在编译时收集以下信息：
  - 文件名
  - 模块名
  - 函数名
  - 行号
  - 用户提供的自定义消息
  - 时间戳
  - 节点信息
  - Elixir版本
  - OTP版本
- 将信息保存到随机命名的.ex文件中（使用时间戳和随机数生成唯一文件名）
- 在运行时打印信息到控制台

## 使用方法

```elixir
defmodule YourModule do
  import CompileInfoMacro

  def your_function do
    print_compile_info("Your custom message here")
    # your code here
  end
end
```

或者在模块级别使用：

```elixir
defmodule YourModule do
  import CompileInfoMacro
  
  # 这将在编译时执行
  print_compile_info("Module level info")
  
  def your_function do
    # your code here
  end
end
```

## 实现细节

宏在编译时执行，使用`__CALLER__`获取上下文信息，并生成包含编译时信息的.ex文件。文件名使用当前时间戳和随机数生成，确保唯一性。
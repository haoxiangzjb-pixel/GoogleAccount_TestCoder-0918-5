# C++ 模板交换函数与文件保存

这个项目包含一个C++模板函数，用于交换两个变量的值，并将结果保存到随机命名的文件中。

## 代码功能

1. **模板交换函数**：`swap_values<T>(T& a, T& b)` - 用于交换两个相同类型的变量的值
2. **随机文件名生成器**：`generate_random_filename()` - 生成唯一的随机文件名
3. **文件保存函数**：`save_swap_to_file<T>(T& a, T& b, const std::string& description)` - 交换值并将结果保存到随机命名的文件中

## 代码特点

- 使用C++模板实现通用类型支持
- 支持任意数据类型（整数、浮点数、字符串等）
- 随机文件名避免冲突
- 包含错误处理机制

## 编译和运行

```bash
g++ -o swap_template swap_template.cpp -std=c++11
./swap_template
```

## 输出示例

程序会生成类似以下格式的文件：
```
Swap Result:
Description: Integer swap example
Value 1: 20
Value 2: 10
```

文件名格式为：`swap_output_XXXXXX.txt`（其中XXXXXX是随机数字）
# 过滤偶数并保存到文件

这个JavaScript模块提供了一个函数，用于过滤数组中的偶数并将其保存到随机命名的文件中。

## 功能

- `filterEvenNumbersAndSave(array, outputDir)`: 过滤输入数组中的偶数并保存到JSON文件中
  - `array`: 输入的数字数组
  - `outputDir`: 输出目录，默认为当前目录

## 使用示例

```javascript
const { filterEvenNumbersAndSave } = require('./filterEvenNumbers.js');

// 示例数组
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

// 过滤偶数并保存到文件
const filePath = filterEvenNumbersAndSave(numbers, './output');
```

## 文件输出

生成的文件名格式为：`even_numbers_[时间戳]_[随机数].json`

例如：`even_numbers_1760811491355_4210.json`

文件内容为JSON格式的偶数数组。
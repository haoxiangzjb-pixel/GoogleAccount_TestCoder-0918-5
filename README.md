# 网络数据获取和保存工具

这个Dart程序演示了如何异步获取网络数据并将其保存到随机命名的.dart文件中。

## 功能特点

- 使用`http`包进行异步网络请求
- 生成随机文件名以避免冲突
- 将获取的数据保存到.dart文件中
- 包含错误处理机制

## 文件说明

- `network_data_fetcher.dart`: 主程序文件，包含异步网络请求和文件保存功能
- `pubspec.yaml`: 项目依赖配置文件

## 使用方法

1. 确保已安装Dart SDK
2. 在项目目录下运行以下命令安装依赖：
   ```bash
   dart pub get
   ```
3. 运行程序：
   ```bash
   dart network_data_fetcher.dart
   ```

## 代码结构

- `fetchAndSaveNetworkData(String url)`: 基础版本，使用Dart内置的HttpClient
- `fetchAndSaveNetworkDataWithHttp(String url)`: 推荐版本，使用http包进行网络请求
- `_generateRandomFileName()`: 生成随机文件名，格式为时间戳+随机字符串
- `main()`: 示例使用函数

## 依赖

项目依赖于`http`包，版本为^0.13.5，用于简化HTTP请求操作。

## 注意事项

- 确保网络连接正常
- 随机生成的.dart文件将保存在运行目录下
- 程序会处理网络请求和文件操作的异常情况
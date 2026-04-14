import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 生成随机文件名
String generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  final random = Random();
  final name = List.generate(8, (index) => chars[random.nextInt(chars.length)]).join();
  return '$name.dart';
}

/// 异步函数：获取网络数据并保存到随机命名的 .dart 文件
/// [url] - 要获取数据的 URL
/// [outputDir] - 输出目录路径（可选，默认为当前目录）
Future<void> fetchAndSaveData(String url, {String outputDir = '.'}) async {
  try {
    // 确保输出目录存在
    final dir = Directory(outputDir);
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }

    // 发送 HTTP GET 请求获取数据
    print('正在从 $url 获取数据...');
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      // 生成随机文件名
      final fileName = generateRandomFileName();
      final filePath = '$outputDir/$fileName';

      // 将数据写入文件
      final file = File(filePath);
      await file.writeAsString(response.body);

      print('数据已成功保存到: $filePath');
      print('文件大小: ${await file.length()} 字节');
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } on http.ClientException catch (e) {
    print('HTTP 错误: $e');
    rethrow;
  } on FileSystemException catch (e) {
    print('文件系统错误: $e');
    rethrow;
  } catch (e) {
    print('发生错误: $e');
    rethrow;
  }
}

void main() async {
  // 示例：从 JSONPlaceholder API 获取数据
  const apiUrl = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    await fetchAndSaveData(apiUrl);
  } catch (e) {
    print('程序执行失败: $e');
  }
}

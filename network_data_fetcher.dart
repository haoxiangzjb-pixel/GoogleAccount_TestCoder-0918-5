import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
/// [url] - 要获取数据的网络URL
/// [outputDir] - 保存文件的目录，默认为当前目录
/// 返回生成的文件名
Future<String> fetchAndSaveNetworkData(String url, {String outputDir = '.'}) async {
  try {
    var response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      String filePath = '$outputDir/$randomFileName.dart';
      
      // 将数据写入文件
      File file = File(filePath);
      await file.writeAsString(response.body);
      
      print('数据已成功保存到: $filePath');
      return randomFileName;
    } else {
      throw Exception('无法获取数据，HTTP状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  String randomString = '';

  for (int i = 0; i < 10; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }

  return randomString;
}

void main() async {
  // 示例：获取网络数据并保存
  try {
    // 使用JSONPlaceholder API作为示例
    String fileName = await fetchAndSaveNetworkData(
      'https://jsonplaceholder.typicode.com/posts/1',
      outputDir: '.'
    );
    print('随机生成的文件名: $fileName.dart');
  } catch (e) {
    print('执行失败: $e');
  }
}
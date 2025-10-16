import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 导入http包（需要在pubspec.yaml中添加依赖）
    // 这里使用HttpClient作为示例，实际使用时可能需要导入http包
    HttpClient client = HttpClient();
    
    // 发起网络请求
    Uri uri = Uri.parse(url);
    HttpClientRequest request = await client.getUrl(uri);
    HttpClientResponse response = await request.close();
    
    // 读取响应数据
    String responseBody = await response.transform(utf8.decoder).join();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据写入随机命名的.dart文件
    File file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('数据已成功保存到: $randomFileName');
    
    client.close();
    
    return randomFileName;
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  }
}

/// 使用http包的异步函数版本（推荐）
/// 需要在pubspec.yaml中添加: http: ^0.13.5
Future<String> fetchAndSaveNetworkDataWithHttp(String url) async {
  try {
    // 注意：需要先在pubspec.yaml中添加 http: ^0.13.5 依赖
    // 并运行 dart pub get
    
    var response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      String responseBody = response.body;
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      
      // 将数据写入随机命名的.dart文件
      File file = File(randomFileName);
      await file.writeAsString(responseBody);
      
      print('数据已成功保存到: $randomFileName');
      
      return randomFileName;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)])
      .join();
  
  return '${DateTime.now().millisecondsSinceEpoch}_$randomString.dart';
}

/// 示例使用函数
Future<void> main() async {
  // 示例URL - 使用JSONPlaceholder API
  String url = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    String fileName = await fetchAndSaveNetworkDataWithHttp(url);
    print('文件保存成功: $fileName');
    
    // 验证文件内容
    File file = File(fileName);
    if (await file.exists()) {
      String content = await file.readAsString();
      print('文件内容预览 (前200字符):');
      print(content.length > 200 ? '${content.substring(0, 200)}...' : content);
    }
  } catch (e) {
    print('执行过程中发生错误: $e');
  }
}
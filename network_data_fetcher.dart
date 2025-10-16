import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中的函数
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 导入 http 包获取网络数据
    // 注意：在实际使用中，您需要在 pubspec.yaml 中添加 http: ^0.13.5 依赖
    HttpClient client = HttpClient();
    HttpClientRequest request = await client.getUrl(Uri.parse(url));
    HttpClientResponse response = await request.close();

    // 读取响应内容
    String responseBody = await response.transform(utf8.decoder).join();
    client.close();

    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据保存到.dart文件
    File file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('数据已保存到文件: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('获取网络数据时出错: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  String chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '/workspace/${randomString}.dart';
}

/// 示例使用
void main() async {
  // 这里使用一个示例URL，您可以替换为任何您想要的URL
  String url = 'https://httpbin.org/json'; // 这是一个返回JSON数据的测试API
  
  try {
    String fileName = await fetchAndSaveNetworkData(url);
    print('成功保存网络数据到: $fileName');
  } catch (e) {
    print('执行过程中发生错误: $e');
  }
}
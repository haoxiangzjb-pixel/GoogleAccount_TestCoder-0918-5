import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中的函数
Future<void> fetchAndSaveNetworkData(String url) async {
  try {
    print('正在从 $url 获取数据...');
    
    // 创建带请求头的请求
    final request = http.Request('GET', Uri.parse(url));
    request.headers['User-Agent'] = 'Dart Network Data Fetcher';
    
    final response = await http.Client().send(request);
    final responseBody = await response.stream.bytesToString();
    
    if (response.statusCode == 200) {
      // 成功获取数据
      String jsonData = responseBody;
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      
      // 将数据写入文件
      await _saveToFile(jsonData, randomFileName);
      
      print('数据已成功保存到文件: $randomFileName');
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('发生错误: $e');
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  var random = Random();
  String randomString = '';
  
  // 生成8位随机字符串
  for (int i = 0; i < 8; i++) {
    // 随机选择数字或字母
    int choice = random.nextInt(3);
    if (choice == 0) {
      // 数字 (0-9)
      randomString += (random.nextInt(10)).toString();
    } else if (choice == 1) {
      // 大写字母 (A-Z)
      randomString += String.fromCharCode(65 + random.nextInt(26));
    } else {
      // 小写字母 (a-z)
      randomString += String.fromCharCode(97 + random.nextInt(26));
    }
  }
  
  return 'data_$randomString.dart';
}

/// 将数据保存到文件
Future<void> _saveToFile(String data, String fileName) async {
  // 创建包含Dart代码的文件内容
  String fileContent = '''
// 从网络获取的数据 - 生成时间: ${DateTime.now().toIso8601String()}
// 数据来源: $fileName

import 'dart:convert';

/// 从网络获取的数据
class NetworkData {
  static const String rawData = r"""$data""";
  
  /// 解析原始数据为Map
  static Map<String, dynamic> get parsedData {
    try {
      return jsonDecode(rawData);
    } catch (e) {
      print('解析JSON数据时出错: \$e');
      return {};
    }
  }
  
  /// 获取原始数据字符串
  static String get rawDataString {
    return rawData;
  }
}
''';

  File file = File('/workspace/$fileName');
  await file.writeAsString(fileContent);
}

/// 使用示例
void main() async {
  // 示例URL，实际使用时替换为您需要的URL
  String exampleUrl = 'https://httpbin.org/get?test=data';
  
  await fetchAndSaveNetworkData(exampleUrl);
  
  print('程序执行完成！');
}
import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;

/// 异步函数获取网络数据并保存到随机命名的.dart文件
Future<void> fetchAndSaveNetworkData(String url) async {
  try {
    // 发起HTTP请求获取网络数据
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 解析JSON数据
      final data = json.decode(response.body);
      
      // 生成随机文件名
      final randomName = _generateRandomFileName();
      final fileName = '$randomName.dart';
      
      // 创建文件内容
      final fileContent = _createDartFileContent(data);
      
      // 保存到.dart文件
      final file = File(fileName);
      await file.writeAsString(fileContent);
      
      print('数据已保存到文件: $fileName');
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取网络数据时出错: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  final DateTime now = DateTime.now();
  final random = DateTime.now().millisecondsSinceEpoch.remainder(10000);
  return 'data_${now.year}${now.month}${now.day}_${now.hour}${now.minute}${now.second}_$random';
}

/// 创建Dart文件内容
String _createDartFileContent(dynamic data) {
  final jsonString = JsonEncoder.withIndent('  ').convert(data);
  
  return '''// 自动生成的数据文件
// 创建时间: ${DateTime.now().toIso8601String()}

const Map<String, dynamic> networkData = $jsonString;
''';
}

/// 主函数示例
void main() async {
  // 示例URL，可以根据需要修改
  final url = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    await fetchAndSaveNetworkData(url);
  } catch (e) {
    print('程序执行出错: $e');
  }
}

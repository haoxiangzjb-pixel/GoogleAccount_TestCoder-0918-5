// 从网络获取的数据 - 生成时间: 2025-10-18T07:56:31.451845
// 数据来源: 通过网络请求获取

import 'dart:convert';

/// 从网络获取的数据
class NetworkData {
  static const String rawData = r"""{"title":"模拟数据","url":"https://jsonplaceholder.typicode.com/posts/1","timestamp":"2025-10-18T07:56:31.437878","data":{"items":[{"id":1,"name":"项目1","value":100},{"id":2,"name":"项目2","value":200},{"id":3,"name":"项目3","value":300}],"summary":"这是一些从网络获取的模拟数据"}}""";
  
  /// 解析原始数据为Map
  static Map<String, dynamic> get parsedData {
    return jsonDecode(rawData);
  }
  
  /// 获取数据标题
  static String get title {
    return parsedData['title'] ?? '';
  }
  
  /// 获取数据时间戳
  static String get timestamp {
    return parsedData['timestamp'] ?? '';
  }
  
  /// 获取数据项列表
  static List<Map<String, dynamic>> get items {
    final items = parsedData['data']['items'] as List;
    return items.cast<Map<String, dynamic>>();
  }
  
  /// 获取摘要信息
  static String get summary {
    return parsedData['data']['summary'] ?? '';
  }
}

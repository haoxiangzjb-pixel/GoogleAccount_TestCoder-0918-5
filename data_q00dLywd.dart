// 从网络获取的数据 - 生成时间: 2025-10-18T07:57:44.270319
// 数据来源: data_q00dLywd.dart

import 'dart:convert';

/// 从网络获取的数据
class NetworkData {
  static const String rawData = r"""{
  "args": {
    "test": "data"
  }, 
  "headers": {
    "Accept-Encoding": "gzip", 
    "Host": "httpbin.org", 
    "User-Agent": "Dart Network Data Fetcher", 
    "X-Amzn-Trace-Id": "Root=1-68f34877-0daed80661a87ffe1890fcdd"
  }, 
  "origin": "8.219.117.143", 
  "url": "https://httpbin.org/get?test=data"
}
""";
  
  /// 解析原始数据为Map
  static Map<String, dynamic> get parsedData {
    try {
      return jsonDecode(rawData);
    } catch (e) {
      print('解析JSON数据时出错: $e');
      return {};
    }
  }
  
  /// 获取原始数据字符串
  static String get rawDataString {
    return rawData;
  }
}

import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 获取网络数据并保存到随机命名的.dart文件中的异步函数
Future<String> fetchNetworkDataAndSave({
  required String url,
  String? directory,
}) async {
  try {
    // 导入http包来获取网络数据
    // 注意：在实际使用中，您需要在pubspec.yaml中添加 http: ^x.x.x 依赖
    print('正在从 $url 获取数据...');
    
    // 这里模拟网络请求，实际使用时应替换为真实的网络请求
    // 例如使用 http.get(url) 或其他网络库
    await Future.delayed(Duration(seconds: 1)); // 模拟网络延迟
    
    // 为了演示目的，创建一些模拟数据
    // 在实际应用中，这里应该是从网络获取的实际数据
    var mockData = {
      'url': url,
      'timestamp': DateTime.now().toIso8601String(),
      'data': '这是从网络获取的模拟数据',
      'status': 'success'
    };
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    String filePath = directory != null 
        ? '$directory/$randomFileName.dart' 
        : './$randomFileName.dart';
    
    // 将数据转换为Dart代码格式
    String dartContent = _formatAsDartFile(mockData);
    
    // 写入文件
    File file = File(filePath);
    await file.writeAsString(dartContent);
    
    print('数据已保存到: $filePath');
    return filePath;
  } catch (e) {
    print('发生错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  StringBuffer buffer = StringBuffer();
  
  for (int i = 0; i < 10; i++) {
    buffer.write(chars[random.nextInt(chars.length)]);
  }
  
  return 'network_data_${buffer.toString()}';
}

/// 将数据格式化为Dart文件格式
String _formatAsDartFile(Map<String, dynamic> data) {
  String jsonData = JsonEncoder.withIndent('  ').convert(data);
  return '''// 从网络获取的数据
// 生成时间: ${DateTime.now().toIso8601String()}

/// 网络响应数据
class NetworkData {
  static const Map<String, dynamic> response = $jsonData;
  
  /// 获取特定键的值
  static dynamic getValue(String key) {
    return response[key];
  }
  
  /// 获取响应中的所有键
  static List<String> getKeys() {
    return response.keys.toList();
  }
}
''';
}

/// 实际的网络请求示例（需要添加 http 依赖）
/// 
/// 在 pubspec.yaml 中添加:
/// dependencies:
///   http: ^0.13.5
/// 
/*
Future<String> fetchNetworkDataAndSaveReal({
  required String url,
  String? directory,
}) async {
  final response = await http.get(Uri.parse(url));
  
  if (response.statusCode == 200) {
    // 成功获取数据
    String randomFileName = _generateRandomFileName();
    String filePath = directory != null 
        ? '\$directory/\$randomFileName.dart' 
        : './\$randomFileName.dart';
    
    String dartContent = _formatAsDartFile(jsonDecode(response.body));
    
    File file = File(filePath);
    await file.writeAsString(dartContent);
    
    print('数据已保存到: \$filePath');
    return filePath;
  } else {
    throw Exception('无法获取数据，状态码: \${response.statusCode}');
  }
}
*/
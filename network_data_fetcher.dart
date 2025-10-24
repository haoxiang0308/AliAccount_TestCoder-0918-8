import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveData(String url) async {
  try {
    print('正在从 $url 获取数据...');
    
    // 创建带请求头的请求
    final response = await http.get(
      Uri.parse(url),
      headers: {
        'User-Agent': 'Dart/NetworkDataFetcher 1.0',
        'Accept': 'application/json, text/plain, */*',
      },
    );
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      String filePath = '/workspace/$randomFileName';
      
      // 将数据写入文件
      File file = File(filePath);
      await file.writeAsString(response.body);
      
      print('数据已成功保存到: $filePath');
      return filePath;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机的.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  // 生成8位随机字符作为文件名
  String randomString = List.generate(8, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${randomString}.dart';
}

/// 主函数示例
void main() async {
  // 示例：获取一个简单的HTTP测试网站数据
  String url = 'https://httpbin.org/json';
  
  try {
    String savedFilePath = await fetchAndSaveData(url);
    print('文件保存成功: $savedFilePath');
    
    // 验证文件内容
    File file = File(savedFilePath);
    String content = await file.readAsString();
    print('文件内容预览 (前200字符):');
    print(content.length > 200 ? content.substring(0, 200) + '...' : content);
  } catch (e) {
    print('程序执行失败: $e');
  }
}
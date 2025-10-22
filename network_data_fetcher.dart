import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    print('正在从 $url 获取数据...');
    
    // 发起网络请求
    final response = await http.get(Uri.parse(url));
    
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
    print('发生错误: $e');
    rethrow;
  }
}

/// 生成随机的.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  // 生成10位随机字符作为文件名
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${randomString}.dart';
}

/// 示例使用
void main() async {
  try {
    // 示例：获取JSONPlaceholder的用户数据
    String url = 'https://jsonplaceholder.typicode.com/users';
    String savedFilePath = await fetchAndSaveNetworkData(url);
    
    print('文件保存成功: $savedFilePath');
    
    // 验证文件内容
    File file = File(savedFilePath);
    String content = await file.readAsString();
    print('文件内容长度: ${content.length} 字符');
    print('文件内容预览: ${content.substring(0, min(100, content.length))}...');
  } catch (e) {
    print('程序执行出错: $e');
  }
}
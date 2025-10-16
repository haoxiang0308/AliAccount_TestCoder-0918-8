import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
/// 
/// [url] - 要获取数据的网络地址
/// [outputDirectory] - 输出目录，默认为当前目录
/// 返回生成的文件名
Future<String> fetchAndSaveNetworkData(String url, {String outputDirectory = '.'}) async {
  try {
    // 使用http包获取网络数据
    http.Response response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      // 获取响应数据
      String responseBody = response.body;
      
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      String filePath = '$outputDirectory/$randomFileName';
      
      // 将数据写入文件
      File file = File(filePath);
      await file.writeAsString(responseBody);
      
      print('数据已成功保存到: $filePath');
      return randomFileName;
    } else {
      throw Exception('无法获取数据，HTTP状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取网络数据时出错: $e');
    rethrow;
  }
}

/// 生成随机的.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  // 生成8个字符的随机名称
  String randomString = List.generate(8, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${randomString}.dart';
}

/// 使用示例
void main() async {
  try {
    // 示例：获取JSONPlaceholder API的数据并保存
    String fileName = await fetchAndSaveNetworkData(
      'https://jsonplaceholder.typicode.com/posts/1',
      outputDirectory: '.',
    );
    print('文件已创建: $fileName');
  } catch (e) {
    print('执行失败: $e');
  }
}
import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url, {String? directory}) async {
  try {
    // 导入http包来获取网络数据
    // 注意：需要在pubspec.yaml中添加 http: ^0.13.5 依赖
    var httpClient = HttpClient();
    var request = await httpClient.getUrl(Uri.parse(url));
    var response = await request.close();
    
    if (response.statusCode != 200) {
      throw Exception('Failed to load data. Status code: ${response.statusCode}');
    }
    
    var responseBody = await response.transform(utf8.decoder).join();
    httpClient.close();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 确定保存目录
    String saveDirectory = directory ?? Directory.current.path;
    
    // 创建完整文件路径
    String filePath = '$saveDirectory/$randomFileName.dart';
    
    // 将数据写入文件
    File file = File(filePath);
    await file.writeAsString(responseBody);
    
    print('Data successfully saved to: $filePath');
    return filePath;
  } catch (e) {
    print('Error occurred while fetching or saving data: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  StringBuffer stringBuffer = StringBuffer();
  
  // 生成8个字符的随机名称
  for (int i = 0; i < 8; i++) {
    stringBuffer.write(chars[random.nextInt(chars.length)]);
  }
  
  return stringBuffer.toString();
}

// 使用示例
void main() async {
  try {
    // 示例：获取JSONPlaceholder的用户数据
    String url = 'https://jsonplaceholder.typicode.com/users';
    String savedFilePath = await fetchAndSaveNetworkData(url);
    print('File saved at: $savedFilePath');
  } catch (e) {
    print('Failed to fetch and save data: $e');
  }
}
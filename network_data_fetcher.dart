import 'dart:io';
import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url, {String? directory}) async {
  try {
    // 为演示目的，我们创建一个模拟的网络请求函数
    // 在实际应用中，您需要添加http包依赖
    print('Fetching data from: $url');
    
    // 实际的网络请求
    final response = await http.get(Uri.parse(url));
    // 如果上面的请求失败，使用模拟函数作为备选
    // final response = await _simulateHttpRequest(url);
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      String randomFileName = _generateRandomFileName('dart');
      
      // 确定保存目录
      String savePath = directory ?? Directory.current.path;
      String fullPath = '$savePath/$randomFileName';
      
      // 将数据写入文件
      File file = File(fullPath);
      await file.writeAsString(response.body);
      
      print('Data successfully saved to: $fullPath');
      return fullPath;
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  } catch (e) {
    print('Error occurred: $e');
    rethrow;
  }
}

/// 模拟HTTP请求函数
Future<HttpResponse> _simulateHttpRequest(String url) async {
  // 在实际实现中，这里会使用http包
  // return await http.get(Uri.parse(url));
  
  // 为演示目的，我们返回模拟响应
  await Future.delayed(Duration(seconds: 1)); // 模拟网络延迟
  
  // 返回模拟的JSON数据
  String mockData = '''{
  "title": "Sample Data",
  "description": "This is sample network data fetched from $url",
  "timestamp": "${DateTime.now().toIso8601String()}",
  "data": {
    "id": 123,
    "name": "Sample Item",
    "values": [1, 2, 3, 4, 5]
  }
}''';
  
  return HttpResponse(200, mockData);
}

/// 生成随机文件名
String _generateRandomFileName(String extension) {
  String chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
  Random random = Random();
  
  String randomString = '';
  for (int i = 0; i < 10; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }
  
  return '${randomString}_data.$extension';
}

/// 模拟HTTP响应类
class HttpResponse {
  final int statusCode;
  final String body;
  
  HttpResponse(this.statusCode, this.body);
}

// 主函数演示用法
void main() async {
  print('Starting network data fetch and save process...');
  
  try {
    // 调用异步函数获取网络数据并保存
    // 在实际应用中，替换为真实的URL
    String savedFilePath = await fetchAndSaveNetworkData(
      'https://jsonplaceholder.typicode.com/posts/1',
      directory: '/workspace'
    );
    
    print('File saved at: $savedFilePath');
  } catch (e) {
    print('Failed to fetch and save data: $e');
  }
}
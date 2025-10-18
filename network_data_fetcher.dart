import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 获取网络数据并保存到随机命名的.dart文件中的异步函数
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 创建HttpClient实例
    final client = HttpClient();
    
    // 发起HTTP GET请求
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    
    // 读取响应数据
    final responseBody = await response.transform(utf8.decoder).join();
    
    // 关闭客户端
    client.close();
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(1000000)}.dart';
    
    // 创建文件并写入数据
    final file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('数据已保存到文件: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('获取或保存数据时出错: $e');
    rethrow;
  }
}

/// 使用Dio库的替代实现（需要添加http包依赖）
Future<String> fetchAndSaveNetworkDataWithHttp(String url) async {
  // 注意：使用这个函数需要在pubspec.yaml中添加 http: ^0.13.5 依赖
  try {
    // 这里是使用http包的示例代码
    // import 'package:http/http.dart' as http;
    // final response = await http.get(Uri.parse(url));
    // if (response.statusCode == 200) {
    //   final random = Random();
    //   final randomFileName = 'data_${random.nextInt(1000000)}.dart';
    //   final file = File(randomFileName);
    //   await file.writeAsString(response.body);
    //   return randomFileName;
    // } else {
    //   throw Exception('请求失败: ${response.statusCode}');
    // }
    
    // 对于这个示例，我们使用内置的HttpClient
    return await fetchAndSaveNetworkData(url);
  } catch (e) {
    print('获取或保存数据时出错: $e');
    rethrow;
  }
}

/// 主函数演示如何使用
void main() async {
  // 示例：获取JSONPlaceholder的用户数据
  const apiUrl = 'https://jsonplaceholder.typicode.com/users';
  
  try {
    final fileName = await fetchAndSaveNetworkData(apiUrl);
    print('成功获取数据并保存到: $fileName');
    
    // 验证文件内容
    final savedFile = File(fileName);
    if (await savedFile.exists()) {
      print('文件大小: ${await savedFile.length()} 字节');
      print('文件内容预览:');
      final content = await savedFile.readAsString();
      print(content.length > 200 ? '${content.substring(0, 200)}...' : content);
    }
  } catch (e) {
    print('执行过程中出现错误: $e');
  }
}
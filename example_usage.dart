import 'network_data_fetcher.dart';

void main() async {
  try {
    // 使用示例 - 获取网络数据并保存到随机命名的.dart文件
    String savedFilePath = await fetchNetworkDataAndSave(
      url: 'https://api.example.com/data', // 这里是示例URL，实际使用时替换为真实URL
      directory: './', // 保存到当前目录，可以指定其他目录
    );
    
    print('成功保存文件: $savedFilePath');
    
    // 如果需要在实际项目中使用网络请求，需要添加 http 依赖
    // 请查看 network_data_fetcher.dart 文件中的注释部分了解如何实现真实网络请求
  } catch (e) {
    print('执行过程中发生错误: $e');
  }
}
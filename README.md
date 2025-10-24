# Dart 网络数据获取和保存程序

这个程序演示了如何使用Dart进行异步网络请求，并将获取的数据保存到随机命名的.dart文件中。

## 功能特点

- 异步获取网络数据
- 生成随机文件名（8位随机字符 + .dart扩展名）
- 将数据保存到/workspace目录下的随机命名.dart文件
- 包含错误处理机制

## 文件说明

- `network_data_fetcher.dart` - 主程序文件，包含异步网络请求和文件保存功能
- `pubspec.yaml` - 项目依赖配置文件
- `PIFLeK8o.dart` - 示例输出文件（随机命名）

## 使用方法

```bash
dart pub get        # 安装依赖
dart network_data_fetcher.dart   # 运行程序
```

## 代码结构

- `fetchAndSaveData()` - 异步函数，用于获取网络数据并保存到文件
- `_generateRandomFileName()` - 生成随机.dart文件名
- `main()` - 程序入口点，演示如何使用上述函数
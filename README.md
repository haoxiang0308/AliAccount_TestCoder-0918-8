# C++ 模板交换函数

这个项目包含一个通用的C++模板函数，用于交换两个变量的值，并将结果保存到随机命名的文件中。

## 功能特点

1. **模板函数**: `swapValues<T>()` 可以交换任何类型的两个变量
2. **随机文件名生成**: 使用 `generateRandomFilename()` 函数生成唯一的随机文件名
3. **文件保存**: 将交换后的值保存到文件中
4. **两种模式**:
   - `saveSwapResult()`: 交换原始变量的值并保存
   - `saveSwapResultWithoutModification()`: 仅保存交换结果，不修改原始值

## 代码结构

- `swapValues<T>()`: 核心模板交换函数
- `generateRandomFilename()`: 生成随机文件名
- `saveSwapResult()`: 交换并保存结果（修改原始值）
- `saveSwapResultWithoutModification()`: 交换并保存结果（不修改原始值）

## 使用示例

代码中包含三个示例：
1. 整数交换
2. 浮点数交换（不修改原始值）
3. 字符串交换

## 编译和运行

```bash
g++ -o swap_template swap_template.cpp
./swap_template
```

程序会生成类似 `swap_result_12345.txt` 格式的文件，其中包含交换后的值。
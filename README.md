# Elixir 编译时信息记录宏

这个项目定义了两个Elixir宏，用于在编译时记录信息并将其保存到随机命名的.ex文件中。

## 定义的宏

### `log_compile_info(message)`
- 记录简单的编译时信息
- 将信息保存到随机命名的文件中（格式：`compile_info_TIMESTAMP_RANDOM.ex`）

### `log_compile_details(context_info)`
- 记录详细的编译时上下文信息
- 包括模块名、文件路径、行号、函数名等
- 将详细信息保存到随机命名的文件中（格式：`detailed_compile_info_TIMESTAMP_RANDOM.ex`）

## 使用方法

1. 首先引入宏模块：
```elixir
require CompileTimeLogger
```

2. 然后可以在代码中的任何位置使用宏：
```elixir
CompileTimeLogger.log_compile_info("这是编译时信息")
CompileTimeLogger.log_compile_details("这是详细信息")
```

## 示例

在 `example_usage.ex` 文件中可以看到如何使用这些宏。

## 输出文件

- 每次使用宏时，都会在编译时生成一个随机命名的 `.ex` 文件
- 文件名包含时间戳和随机数，确保唯一性
- 文件内容包含编译时的各种上下文信息

## 工作原理

- 宏在编译时执行，而不是运行时
- 宏使用 `IO.puts` 在编译时打印信息到控制台
- 宏将编译时收集的信息写入到新创建的.ex文件中
- 使用 `__CALLER__` 获取编译时上下文信息
- 使用 `quote` 和 `unquote` 操作AST以确保代码正确插入到调用位置
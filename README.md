# Elixir 编译时信息宏

这个项目包含一个Elixir宏，用于在编译时收集和保存信息。

## 文件说明

- `compiler_info_macro.ex` - 包含定义的宏和使用示例
- `README.md` - 本说明文件

## 宏功能

`CompilerInfoMacro.print_compile_info/0` 宏在编译时执行以下操作：

1. 收集编译时信息：
   - 当前文件路径
   - 当前模块名称
   - 当前函数名称
   - 当前行号
   - 节点信息
   - Elixir版本
   - OTP版本
   - 编译时间

2. 打印收集到的信息到控制台

3. 将信息保存到随机命名的.ex文件中（使用时间戳和随机数生成唯一文件名）

## 使用方法

要使用这个宏，需要有Elixir环境：

```bash
# 安装Elixir后，运行以下命令
elixir compiler_info_macro.ex
```

或者在iex中：

```elixir
iex> Code.load_file("compiler_info_macro.ex")
iex> TestModule.test_function()
```

## 文件生成

每次编译时，宏会生成一个类似以下名称的文件：
- `compile_info_1678886400_12345.ex`

文件中包含编译时收集的所有信息。

## 代码结构

```elixir
defmodule CompilerInfoMacro do
  defmacro print_compile_info do
    # 宏实现
  end
end
```

该宏使用 `__CALLER__` 获取编译时上下文信息，并使用 `quote` 和 `unquote` 进行代码生成。
defmodule CompilerInfo do
  defmacro print_and_save_compile_info do
    # 获取当前时间戳作为随机元素
    timestamp = System.system_time(:second)
    # 生成随机数
    random_suffix = :rand.uniform(1000000)
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"
    
    # 编译时信息
    compile_info = %{
      module: __CALLER__.module,
      file: __CALLER__.file,
      line: __CALLER__.line,
      elixir_version: System.version(),
      compile_time: DateTime.utc_now() |> DateTime.to_string()
    }
    
    # 打印信息
    IO.puts("=== 编译时信息 ===")
    IO.puts("模块: #{inspect(compile_info.module)}")
    IO.puts("文件: #{compile_info.file}")
    IO.puts("行号: #{compile_info.line}")
    IO.puts("Elixir 版本: #{compile_info.elixir_version}")
    IO.puts("编译时间: #{compile_info.compile_time}")
    IO.puts("==================")
    
    # 保存信息到文件
    info_content = """
    # 编译时信息
    # 文件: #{compile_info.file}
    # 模块: #{inspect(compile_info.module)}
    # 行号: #{compile_info.line}
    # Elixir 版本: #{compile_info.elixir_version}
    # 编译时间: #{compile_info.compile_time}
    
    compile_info = %{
      module: #{inspect(compile_info.module)},
      file: "#{compile_info.file}",
      line: #{compile_info.line},
      elixir_version: "#{compile_info.elixir_version}",
      compile_time: "#{compile_info.compile_time}"
    }
    
    # 你可以在这里添加其他编译时生成的数据
    """
    
    File.write(filename, info_content)
    IO.puts("编译时信息已保存到文件: #{filename}")
    
    quote do
      unquote(Macro.escape(compile_info))
    end
  end
end

# 使用宏的示例
defmodule ExampleModule do
  require CompilerInfo
  
  # 调用宏
  compile_info = CompilerInfo.print_and_save_compile_info()
  
  def get_compile_info do
    unquote(Macro.escape(%{
      module: __MODULE__,
      file: __ENV__.file,
      line: __ENV__.line - 5  # 调整行号为宏调用的位置
    }))
  end
end

# 显示运行时信息
IO.puts("\n=== 运行时信息 ===")
IO.inspect(ExampleModule.get_compile_info())
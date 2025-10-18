defmodule CompilerInfoMacro do
  @moduledoc """
  Defines a macro that prints compile-time information and saves it to a randomly named .ex file.
  """

  defmacro print_compile_info do
    # 获取当前时间戳用于生成唯一文件名
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(99999)
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"

    # 获取编译时信息
    compile_info = %{
      file: __CALLER__.file,
      module: __CALLER__.module,
      function: __CALLER__.function,
      line: __CALLER__.line,
      node: Node.self(),
      elixir_version: System.version(),
      otp_version: System.otp_release(),
      compile_time: DateTime.utc_now()
    }

    # 打印编译时信息
    IO.puts("Compile-time information:")
    IO.inspect(compile_info)

    # 将信息保存到随机命名的文件中
    file_content = """
    # Compile-time information saved at #{DateTime.to_iso8601(compile_info.compile_time)}
    # From file: #{inspect(compile_info.file)}
    # Module: #{inspect(compile_info.module)}
    # Function: #{inspect(compile_info.function)}
    # Line: #{inspect(compile_info.line)}

    %{
      file: #{inspect(compile_info.file)},
      module: #{inspect(compile_info.module)},
      function: #{inspect(compile_info.function)},
      line: #{inspect(compile_info.line)},
      node: #{inspect(compile_info.node)},
      elixir_version: #{inspect(compile_info.elixir_version)},
      otp_version: #{inspect(compile_info.otp_version)},
      compile_time: ~U[#{DateTime.to_iso8601(compile_info.compile_time)}]
    }
    """

    File.write(filename, file_content)
    IO.puts("Compile-time information saved to #{filename}")

    # 返回一个简单的值，因为宏必须返回有效的Elixir语法
    quote do
      unquote(Macro.escape(compile_info))
    end
  end
end

# 使用示例
defmodule TestModule do
  import CompilerInfoMacro

  def test_function do
    # 这个宏会在编译时执行并打印信息
    compile_info = print_compile_info()
    {:ok, compile_info}
  end
end
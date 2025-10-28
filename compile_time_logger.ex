defmodule CompileTimeLogger do
  @moduledoc """
  模块用于定义一个宏，在编译时打印信息并保存到随机命名的.ex文件中
  """

  defmacro log_compile_info(message) do
    # 获取当前时间戳
    timestamp = System.system_time(:second)
    # 生成随机数以确保文件名唯一
    random_suffix = :rand.uniform(1000000)
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"

    # 编译时打印信息
    IO.puts("编译时信息: #{message}")
    IO.puts("信息已保存到文件: #{filename}")

    # 准备要写入文件的内容
    content = """
    # 编译时间: #{DateTime.utc_now()}
    # 信息: #{message}
    # 文件: #{__CALLER__.file}
    # 行号: #{__CALLER__.line}
    """

    # 将信息写入文件
    File.write!(filename, content)

    # 返回宏的AST
    quote do
      unquote(message)
    end
  end

  defmacro log_compile_details(context_info) do
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(1000000)
    filename = "detailed_compile_info_#{timestamp}_#{random_suffix}.ex"

    # 收集编译时上下文信息
    module = __CALLER__.module
    file = __CALLER__.file
    line = __CALLER__.line
    function = __CALLER__.function

    # 打印信息
    IO.puts("模块: #{inspect(module)}")
    IO.puts("文件: #{file}")
    IO.puts("行号: #{line}")
    IO.puts("函数: #{inspect(function)}")
    IO.puts("自定义信息: #{context_info}")

    # 准备文件内容
    content = """
    # 详细编译信息
    # 时间: #{DateTime.utc_now()}
    # 模块: #{inspect(module)}
    # 文件: #{file}
    # 行号: #{line}
    # 函数: #{inspect(function)}
    # 自定义信息: #{context_info}
    
    # 以下是编译时上下文信息:
    defmodule CompileInfo do
      def get_context, do: %{
        module: #{inspect(module)},
        file: #{inspect(file)},
        line: #{line},
        function: #{inspect(function)},
        custom_info: #{inspect(context_info)},
        timestamp: "#{DateTime.utc_now()}"
      }
    end
    """

    # 写入文件
    File.write!(filename, content)

    # 返回宏的AST，确保filename变量在quote块内可用
    quote do
      filename = unquote(filename)
      IO.puts("编译详细信息已记录到 \#{filename}")
      unquote(context_info)
    end
  end
end
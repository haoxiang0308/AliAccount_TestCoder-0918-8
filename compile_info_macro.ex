defmodule CompileInfoMacro do
  @moduledoc """
  Defines a macro that prints compile-time information and saves it to a randomly named .ex file.
  """

  @doc """
  This macro captures and prints compile-time information, then saves it to a randomly named .ex file.
  
  The information includes:
  - Module name
  - File path
  - Line number
  - Function context
  - Environment details
  """
  defmacro print_and_save_compile_info do
    # 获取编译时信息
    compile_info = %{
      module: __CALLER__.module,
      file: __CALLER__.file,
      line: __CALLER__.line,
      function: __ENV__.function,
      context: __ENV__.context,
      context_modules: __ENV__.context_modules,
      aliases: __ENV__.aliases,
      requires: __ENV__.requires,
      version: System.version(),
      elixir_version: System.build_info()[:version],
      timestamp: DateTime.utc_now()
    }

    # 打印编译时信息
    IO.puts("Compile-time information:")
    IO.inspect(compile_info)

    # 生成随机文件名
    random_name = :crypto.strong_rand_bytes(10) |> Base.url_encode64() |> binary_part(0, 16)
    filename = Path.join(System.tmp_dir!(), "#{random_name}.ex")

    # 将信息保存到文件
    File.write!(filename, "# Compile-time information\n" <> inspect(compile_info, pretty: true))

    IO.puts("Compile info saved to: #{filename}")

    # 返回宏的结果
    quote do
      unquote(Macro.escape(compile_info))
    end
  end
end
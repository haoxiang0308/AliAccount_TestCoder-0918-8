defmodule CompileInfoMacro do
  @moduledoc """
  A module that defines a macro to print compile-time information
  and save it to a randomly named .ex file.
  """

  defmacro print_and_save_compile_info do
    # Get compile-time information
    file = __CALLER__.file
    module = __CALLER__.module
    function = __CALLER__.function
    line = __CALLER__.line

    # Generate compile-time information
    compile_info = %{
      file: file,
      module: module,
      function: function,
      line: line,
      timestamp: DateTime.utc_now() |> DateTime.to_string(),
      node: Node.self(),
      elixir_version: System.version(),
      otp_version: System.otp_release()
    }

    # Print compile-time information
    IO.puts("Compile-time information:")
    IO.puts("File: #{inspect(compile_info.file)}")
    IO.puts("Module: #{inspect(compile_info.module)}")
    IO.puts("Function: #{inspect(compile_info.function)}")
    IO.puts("Line: #{compile_info.line}")
    IO.puts("Timestamp: #{compile_info.timestamp}")
    IO.puts("Node: #{inspect(compile_info.node)}")
    IO.puts("Elixir version: #{compile_info.elixir_version}")
    IO.puts("OTP version: #{compile_info.otp_version}")

    # Generate random filename
    random_suffix = :rand.uniform(1_000_000) |> Integer.to_string()
    random_filename = "compile_info_#{random_suffix}.ex"

    # Convert compile info to string representation
    info_string = 
      ~s[Compile-time information:\n] <>
      ~s[File: #{inspect(compile_info.file)}\n] <>
      ~s[Module: #{inspect(compile_info.module)}\n] <>
      ~s[Function: #{inspect(compile_info.function)}\n] <>
      ~s[Line: #{compile_info.line}\n] <>
      ~s[Timestamp: #{compile_info.timestamp}\n] <>
      ~s[Node: #{inspect(compile_info.node)}\n] <>
      ~s[Elixir version: #{compile_info.elixir_version}\n] <>
      ~s[OTP version: #{compile_info.otp_version}\n]

    # Write compile-time information to the randomly named file
    File.write(random_filename, info_string)
    IO.puts("Compile-time information saved to: #{random_filename}")

    # Return a simple expression so the macro can be used in a module
    quote do
      unquote(Macro.escape(compile_info))
    end
  end
end

# Example usage
defmodule ExampleModule do
  require CompileInfoMacro

  def example_function do
    compile_info = CompileInfoMacro.print_and_save_compile_info()
    compile_info
  end
end
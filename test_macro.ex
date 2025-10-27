defmodule TestModule do
  require CompileInfoMacro

  def test_function do
    CompileInfoMacro.print_and_save_compile_info()
  end
end
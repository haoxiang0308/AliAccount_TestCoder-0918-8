# 引入定义的宏模块
defmodule Example do
  require CompileTimeLogger

  # 使用宏记录编译时信息
  CompileTimeLogger.log_compile_info("这是第一个编译信息示例")
  
  def hello do
    # 在函数内部使用详细信息宏
    CompileTimeLogger.log_compile_details("在hello函数中记录的信息")
    "Hello, World!"
  end

  def test do
    # 另一个使用示例
    CompileTimeLogger.log_compile_info("这是测试函数的编译信息")
    "Test completed"
  end
end
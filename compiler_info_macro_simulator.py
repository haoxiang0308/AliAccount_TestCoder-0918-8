"""
模拟Elixir宏行为：在编译/运行时生成信息并保存到随机命名的.ex文件中
"""
import ast
import inspect
import sys
import os
import random
import time
from datetime import datetime


class MacroSimulator:
    """模拟Elixir宏的行为"""
    
    @staticmethod
    def print_and_save_compile_info():
        """模拟Elixir宏：打印编译时信息并保存到随机命名的.ex文件中"""
        
        # 模拟编译时信息获取
        timestamp = int(time.time())
        random_suffix = random.randint(100000, 999999)
        filename = f"compile_info_{timestamp}_{random_suffix}.ex"
        
        # 获取调用者信息（模拟Elixir的__CALLER__）
        frame = inspect.currentframe().f_back
        caller_info = {
            'module': frame.f_globals.get('__name__', '__main__'),
            'file': frame.f_code.co_filename,
            'line': frame.f_lineno,
            'function': frame.f_code.co_name
        }
        
        # 编译时信息
        compile_info = {
            'module': caller_info['module'],
            'file': caller_info['file'],
            'line': caller_info['line'],
            'language': 'Python (simulating Elixir)',
            'compile_time': datetime.utcnow().isoformat() + 'Z',
            'function': caller_info['function']
        }
        
        # 打印信息
        print("=== 编译时信息 ===")
        print(f"模块: {compile_info['module']}")
        print(f"文件: {compile_info['file']}")
        print(f"行号: {compile_info['line']}")
        print(f"语言: {compile_info['language']}")
        print(f"编译时间: {compile_info['compile_time']}")
        print(f"函数: {compile_info['function']}")
        print("==================")
        
        # 生成.ex文件内容（模拟Elixir语法）
        info_content = f'''# 编译时信息 (模拟Elixir宏生成)
# 文件: {compile_info['file']}
# 模块: {compile_info['module']}
# 行号: {compile_info['line']}
# 语言: {compile_info['language']}
# 编译时间: {compile_info['compile_time']}
# 函数: {compile_info['function']}

compile_info = %{{  
  module: :{compile_info['module'].replace('.', '_')},
  file: "{compile_info['file']}",
  line: {compile_info['line']},
  language: "{compile_info['language']}",
  compile_time: "{compile_info['compile_time']}",
  function: "{compile_info['function']}"
}}

# 你可以在这里添加其他编译时生成的数据
'''
        
        # 保存信息到文件
        with open(filename, 'w', encoding='utf-8') as f:
            f.write(info_content)
        
        print(f"编译时信息已保存到文件: {filename}")
        
        return compile_info


def example_usage():
    """使用宏模拟器的示例"""
    print("开始模拟Elixir宏行为...")
    
    # 调用模拟的宏
    compile_info = MacroSimulator.print_and_save_compile_info()
    
    print(f"\n=== 运行时获取的信息 ===")
    print(f"模块: {compile_info['module']}")
    print(f"文件: {compile_info['file']}")
    print(f"行号: {compile_info['line']}")
    print(f"编译时间: {compile_info['compile_time']}")


if __name__ == "__main__":
    example_usage()
    
    # 列出当前目录中生成的.ex文件
    print("\n=== 生成的.ex文件 ===")
    ex_files = [f for f in os.listdir('.') if f.startswith('compile_info_') and f.endswith('.ex')]
    for f in ex_files:
        print(f"  - {f}")
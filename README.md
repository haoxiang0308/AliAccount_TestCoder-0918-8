# Elixir Compile-Time Information Macro

This project demonstrates an Elixir macro that captures and prints compile-time information, then saves that information to a randomly named `.ex` file.

## Files

- `compile_info_macro.ex`: Contains the main module with the macro definition and example usage
- `compile_info_XXXXXX.ex`: Randomly named file created during compilation (where XXXXXX is a random number)

## Features

The macro captures the following compile-time information:
- File name where the macro is called
- Module name where the macro is called
- Function name and arity where the macro is called
- Line number where the macro is called
- Timestamp of compilation
- Node name
- Elixir version
- OTP version

## How it Works

1. The `print_and_save_compile_info/0` macro uses `__CALLER__` to get compile-time context information
2. It prints the information to the console during compilation
3. It generates a random filename in the format `compile_info_XXXXXX.ex`
4. It saves the same information to the randomly named file
5. The macro returns the compile-time information as a map for use in the calling module

## Usage

```elixir
defmodule ExampleModule do
  require CompileInfoMacro

  def example_function do
    compile_info = CompileInfoMacro.print_and_save_compile_info()
    compile_info
  end
end
```
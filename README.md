# Elixir Compile Info Macro

This project contains an Elixir macro that prints compile-time information and saves it to a randomly named `.ex` file.

## Files

- `compile_info_macro.ex`: Contains the definition of the macro
- `test_macro.ex`: A test module that uses the macro

## Macro Definition

The `CompileInfoMacro.print_and_save_compile_info/0` macro captures and outputs compile-time information including:

- Module name
- File path
- Line number
- Function context
- Environment details
- Elixir version
- Timestamp

## How to Use

1. Compile the macro module:
   ```elixir
   Code.compile_file("compile_info_macro.ex")
   ```

2. Use the macro in your code:
   ```elixir
   defmodule MyModule do
     require CompileInfoMacro

     def my_function do
       CompileInfoMacro.print_and_save_compile_info()
     end
   end
   ```

3. When compiled, the macro will:
   - Print compile-time information to stdout
   - Save the information to a randomly named `.ex` file in the system's temporary directory

## Random File Naming

The macro generates a random filename using `:crypto.strong_rand_bytes(10)` and encodes it with Base.url_encode64, taking the first 16 characters to ensure a unique filename.

## Information Captured

The macro captures:
- Current module (`__CALLER__.module`)
- Source file (`__CALLER__.file`)
- Line number (`__CALLER__.line`)
- Current function (`__ENV__.function`)
- Compilation context (`__ENV__.context`)
- Context modules (`__ENV__.context_modules`)
- Aliases (`__ENV__.aliases`)
- Required modules (`__ENV__.requires`)
- Elixir version
- Timestamp
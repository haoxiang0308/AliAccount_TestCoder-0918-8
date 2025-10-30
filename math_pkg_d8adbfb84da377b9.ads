-- Пакет для математических операций на языке Ada
package Math_Pkg is

   -- Функция для сложения двух чисел
   function Add(A, B : Integer) return Integer;
   
   -- Функция для вычитания двух чисел
   function Subtract(A, B : Integer) return Integer;
   
   -- Функция для умножения двух чисел
   function Multiply(A, B : Integer) return Integer;
   
   -- Функция для деления двух чисел
   function Divide(A, B : Integer) return Float;
   
   -- Функция для возведения в степень
   function Power(Base, Exponent : Integer) return Integer;
   
   -- Константа Пи
   Pi : constant Float := 3.141592653589793;

end Math_Pkg;
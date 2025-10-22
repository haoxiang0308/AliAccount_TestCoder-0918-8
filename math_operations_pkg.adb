-- Ada package for mathematical operations
package Math_Operations is
   -- Function to add two numbers
   function Add (A, B : Integer) return Integer;
   
   -- Function to subtract two numbers
   function Subtract (A, B : Integer) return Integer;
   
   -- Function to multiply two numbers
   function Multiply (A, B : Integer) return Integer;
   
   -- Function to divide two numbers (with division by zero check)
   function Divide (A, B : Integer) return Float;
   
   -- Function to calculate power of a number
   function Power (Base : Integer; Exponent : Natural) return Integer;
   
   -- Function to calculate factorial
   function Factorial (N : Natural) return Natural;
   
   -- Function to check if a number is even
   function Is_Even (N : Integer) return Boolean;
   
   -- Function to find maximum of two numbers
   function Max (A, B : Integer) return Integer;
   
   -- Function to find minimum of two numbers
   function Min (A, B : Integer) return Integer;
end Math_Operations;

-- Package body
package body Math_Operations is
   function Add (A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;

   function Subtract (A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;

   function Multiply (A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;

   function Divide (A, B : Integer) return Float is
   begin
      if B = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return Float(A) / Float(B);
   end Divide;

   function Power (Base : Integer; Exponent : Natural) return Integer is
      Result : Integer := 1;
      Exp : Natural := Exponent;
   begin
      while Exp > 0 loop
         Result := Result * Base;
         Exp := Exp - 1;
      end loop;
      return Result;
   end Power;

   function Factorial (N : Natural) return Natural is
      Result : Natural := 1;
   begin
      for I in 1..N loop
         Result := Result * I;
      end loop;
      return Result;
   end Factorial;

   function Is_Even (N : Integer) return Boolean is
   begin
      return N mod 2 = 0;
   end Is_Even;

   function Max (A, B : Integer) return Integer is
   begin
      if A > B then
         return A;
      else
         return B;
      end if;
   end Max;

   function Min (A, B : Integer) return Integer is
   begin
      if A < B then
         return A;
      else
         return B;
      end if;
   end Min;
end Math_Operations;
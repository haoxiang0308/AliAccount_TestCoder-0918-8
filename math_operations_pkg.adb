-- Ada package for mathematical operations
package Math_Operations is
   -- Function to add two numbers
   function Add(A, B : Float) return Float;
   
   -- Function to subtract two numbers
   function Subtract(A, B : Float) return Float;
   
   -- Function to multiply two numbers
   function Multiply(A, B : Float) return Float;
   
   -- Function to divide two numbers
   function Divide(A, B : Float) return Float;
   
   -- Function to calculate power
   function Power(Base, Exponent : Float) return Float;
   
   -- Function to calculate square root
   function Square_Root(Value : Float) return Float;
end Math_Operations;

-- Package body
package body Math_Operations is
   function Add(A, B : Float) return Float is
   begin
      return A + B;
   end Add;
   
   function Subtract(A, B : Float) return Float is
   begin
      return A - B;
   end Subtract;
   
   function Multiply(A, B : Float) return Float is
   begin
      return A * B;
   end Multiply;
   
   function Divide(A, B : Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power(Base, Exponent : Float) return Float is
      Result : Float := 1.0;
      Temp_Exponent : Integer := Integer(Exponent);
   begin
      -- For simplicity, handling only integer exponents
      if Exponent = Float(Temp_Exponent) then
         for I in 1 .. abs(Temp_Exponent) loop
            Result := Result * Base;
         end loop;
         
         if Temp_Exponent < 0 then
            Result := 1.0 / Result;
         end if;
      else
         -- For non-integer exponents, we'll return 1.0 as a placeholder
         -- A full implementation would use logarithms
         Result := 1.0;
      end if;
      
      return Result;
   end Power;
   
   function Square_Root(Value : Float) return Float is
      X : Float := Value;
      Tolerance : constant Float := 0.00001;
      New_X : Float;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      end if;
      
      if Value = 0.0 then
         return 0.0;
      end if;
      
      loop
         New_X := 0.5 * (X + Value / X);
         exit when abs(New_X - X) < Tolerance;
         X := New_X;
      end loop;
      
      return New_X;
   end Square_Root;
end Math_Operations;
-- Ada package for mathematical operations
package Math_Pkg is
   -- Function to add two numbers
   function Add(A, B : in Float) return Float;
   
   -- Function to subtract two numbers
   function Subtract(A, B : in Float) return Float;
   
   -- Function to multiply two numbers
   function Multiply(A, B : in Float) return Float;
   
   -- Function to divide two numbers
   function Divide(A, B : in Float) return Float;
   
   -- Function to calculate power of a number
   function Power(Base : in Float; Exponent : in Integer) return Float;
   
   -- Function to calculate square root
   function Square_Root(Value : in Float) return Float;
end Math_Pkg;

-- Package body
package body Math_Pkg is
   function Add(A, B : in Float) return Float is
   begin
      return A + B;
   end Add;
   
   function Subtract(A, B : in Float) return Float is
   begin
      return A - B;
   end Subtract;
   
   function Multiply(A, B : in Float) return Float is
   begin
      return A * B;
   end Multiply;
   
   function Divide(A, B : in Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power(Base : in Float; Exponent : in Integer) return Float is
      Result : Float := 1.0;
      Abs_Exp : Integer := Exponent;
   begin
      if Exponent < 0 then
         Abs_Exp := -Exponent;
         for I in 1 .. Abs_Exp loop
            Result := Result * Base;
         end loop;
         return 1.0 / Result;
      else
         for I in 1 .. Abs_Exp loop
            Result := Result * Base;
         end loop;
         return Result;
      end if;
   end Power;
   
   function Square_Root(Value : in Float) return Float is
      X : Float := Value;
      Tolerance : constant Float := 0.00001;
      Guess : Float;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      elsif Value = 0.0 then
         return 0.0;
      else
         loop
            Guess := (X + Value / X) / 2.0;
            exit when abs(X - Guess) < Tolerance;
            X := Guess;
         end loop;
         return X;
      end if;
   end Square_Root;
end Math_Pkg;
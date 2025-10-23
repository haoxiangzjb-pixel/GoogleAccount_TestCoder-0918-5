-- Ada package for mathematical operations
package Math_Ops is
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
end Math_Ops;

-- Package body
package body Math_Ops is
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
      I : Integer := Integer(Exponent);
   begin
      -- Simple implementation for positive integer exponents
      if Exponent = 0.0 then
         return 1.0;
      elsif Exponent > 0.0 and then Exponent = Float(I) then
         for J in 1..I loop
            Result := Result * Base;
         end loop;
         return Result;
      else
         -- For other cases, we would need to use logarithms
         -- This is a simplified implementation
         raise Program_Error with "Power function only supports positive integer exponents in this implementation";
      end if;
   end Power;
   
   function Square_Root(Value : Float) return Float is
      X : Float := Value;
      Y : Float;
      Tolerance : constant Float := 0.0001;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      elsif Value = 0.0 then
         return 0.0;
      else
         loop
            Y := (X + Value / X) / 2.0;
            exit when (if X > Y then X - Y else Y - X) < Tolerance;
            X := Y;
         end loop;
         return Y;
      end if;
   end Square_Root;
end Math_Ops;
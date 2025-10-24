package body Random_Math_Pkg is
   function Add(A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;
   
   function Subtract(A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;
   
   function Multiply(A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;
   
   function Divide(A, B : Integer) return Integer is
   begin
      if B = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power(Base : Integer; Exponent : Natural) return Integer is
      Result : Integer := 1;
      Abs_Base : constant Integer := Absolute_Value(Base);
   begin
      for I in 1 .. Exponent loop
         Result := Result * Abs_Base;
      end loop;
      
      -- If base was negative and exponent is odd, result should be negative
      if Base < 0 and Exponent mod 2 = 1 then
         Result := -Result;
      end if;
      
      return Result;
   end Power;
   
   function Absolute_Value(A : Integer) return Integer is
   begin
      if A < 0 then
         return -A;
      else
         return A;
      end if;
   end Absolute_Value;
   
   function Max(A, B : Integer) return Integer is
   begin
      if A > B then
         return A;
      else
         return B;
      end if;
   end Max;
   
   function Min(A, B : Integer) return Integer is
   begin
      if A < B then
         return A;
      else
         return B;
      end if;
   end Min;
end Random_Math_Pkg;
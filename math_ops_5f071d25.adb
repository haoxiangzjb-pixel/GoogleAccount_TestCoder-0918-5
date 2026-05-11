-- Math_Ops package body
-- Implementation of mathematical operations

package body Math_Ops is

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

   function Divide (A, B : Integer) return Integer is
   begin
      if B = 0 then
         return 0;
      else
         return A / B;
      end if;
   end Divide;

   function Power (Base : Integer; Exponent : Natural) return Integer is
      Result : Integer := 1;
   begin
      for I in 1 .. Exponent loop
         Result := Result * Base;
      end loop;
      return Result;
   end Power;

   function Factorial (N : Natural) return Integer is
      Result : Integer := 1;
   begin
      for I in 2 .. N loop
         Result := Result * I;
      end loop;
      return Result;
   end Factorial;

   function Is_Prime (N : Integer) return Boolean is
      I : Integer;
   begin
      if N <= 1 then
         return False;
      elsif N = 2 then
         return True;
      elsif N mod 2 = 0 then
         return False;
      else
         I := 3;
         while I * I <= N loop
            if N mod I = 0 then
               return False;
            end if;
            I := I + 2;
         end loop;
         return True;
      end if;
   end Is_Prime;

   function Abs_Value (N : Integer) return Integer is
   begin
      if N < 0 then
         return -N;
      else
         return N;
      end if;
   end Abs_Value;

   function Min (A, B : Integer) return Integer is
   begin
      if A < B then
         return A;
      else
         return B;
      end if;
   end Min;

   function Max (A, B : Integer) return Integer is
   begin
      if A > B then
         return A;
      else
         return B;
      end if;
   end Max;

end Math_Ops;

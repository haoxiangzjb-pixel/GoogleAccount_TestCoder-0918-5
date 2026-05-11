package body Math_Ops_09f02d9348900b08 is

   function Add (Left, Right : Integer) return Integer is
   begin
      return Left + Right;
   end Add;

   function Subtract (Left, Right : Integer) return Integer is
   begin
      return Left - Right;
   end Subtract;

   function Multiply (Left, Right : Integer) return Integer is
   begin
      return Left * Right;
   end Multiply;

   function Divide (Left, Right : Integer) return Integer is
   begin
      if Right = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return Left / Right;
   end Divide;

   function Power (Base : Integer; Exponent : Natural) return Integer is
      Result : Integer := 1;
   begin
      for I in 1 .. Exponent loop
         Result := Result * Base;
      end loop;
      return Result;
   end Power;

   function Factorial (N : Natural) return Natural is
      Result : Natural := 1;
   begin
      for I in 2 .. N loop
         Result := Result * I;
      end loop;
      return Result;
   end Factorial;

   function Is_Prime (N : Natural) return Boolean is
   begin
      if N < 2 then
         return False;
      elsif N = 2 then
         return True;
      elsif N mod 2 = 0 then
         return False;
      else
         for I in 3 .. Natural (Sqrt (Float (N))) by 2 loop
            if N mod I = 0 then
               return False;
            end if;
         end loop;
         return True;
      end if;
   end Is_Prime;

   function Abs_Value (N : Integer) return Natural is
   begin
      if N < 0 then
         return Natural (-N);
      else
         return Natural (N);
      end if;
   end Abs_Value;

   function Min (Left, Right : Integer) return Integer is
   begin
      if Left < Right then
         return Left;
      else
         return Right;
      end if;
   end Min;

   function Max (Left, Right : Integer) return Integer is
   begin
      if Left > Right then
         return Left;
      else
         return Right;
      end if;
   end Max;

end Math_Ops_09f02d9348900b08;

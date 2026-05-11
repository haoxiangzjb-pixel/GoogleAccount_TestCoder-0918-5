package Math_Ops_09f02d9348900b08 is

   -- Арифметические операции
   function Add (Left, Right : Integer) return Integer;
   function Subtract (Left, Right : Integer) return Integer;
   function Multiply (Left, Right : Integer) return Integer;
   function Divide (Left, Right : Integer) return Integer;

   -- Дополнительные математические функции
   function Power (Base : Integer; Exponent : Natural) return Integer;
   function Factorial (N : Natural) return Natural;
   function Is_Prime (N : Natural) return Boolean;
   function Abs_Value (N : Integer) return Natural;
   function Min (Left, Right : Integer) return Integer;
   function Max (Left, Right : Integer) return Integer;

end Math_Ops_09f02d9348900b08;

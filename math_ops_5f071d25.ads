-- Math_Ops package specification
-- Provides basic mathematical operations

package Math_Ops is

   -- Add two integers
   function Add (A, B : Integer) return Integer;

   -- Subtract two integers
   function Subtract (A, B : Integer) return Integer;

   -- Multiply two integers
   function Multiply (A, B : Integer) return Integer;

   -- Divide two integers (returns 0 if divisor is 0)
   function Divide (A, B : Integer) return Integer;

   -- Calculate power (base^exponent)
   function Power (Base : Integer; Exponent : Natural) return Integer;

   -- Calculate factorial
   function Factorial (N : Natural) return Integer;

   -- Check if a number is prime
   function Is_Prime (N : Integer) return Boolean;

   -- Calculate absolute value
   function Abs_Value (N : Integer) return Integer;

   -- Calculate minimum of two integers
   function Min (A, B : Integer) return Integer;

   -- Calculate maximum of two integers
   function Max (A, B : Integer) return Integer;

end Math_Ops;

package Math_Ops is
   -- Function to add two numbers
   function Add(A, B : in Float) return Float;
   
   -- Function to subtract two numbers
   function Subtract(A, B : in Float) return Float;
   
   -- Function to multiply two numbers
   function Multiply(A, B : in Float) return Float;
   
   -- Function to divide two numbers
   function Divide(A, B : in Float) return Float;
   
   -- Function to calculate power
   function Power(Base : in Float; Exponent : in Integer) return Float;
   
   -- Function to calculate square root
   function Square_Root(Value : in Float) return Float;
   
   -- Function to get absolute value
   function Absolute_Value(Value : in Float) return Float;
   
   -- Function to find maximum of two values
   function Max(A, B : in Float) return Float;
   
   -- Function to find minimum of two values
   function Min(A, B : in Float) return Float;
   
   -- Function to check if a number is prime
   function Is_Prime(Number : in Integer) return Boolean;
   
end Math_Ops;
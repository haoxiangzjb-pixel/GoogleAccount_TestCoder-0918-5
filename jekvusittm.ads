-- Ada package specification for mathematical operations
package Math_Operations is

   function Add(A, B : Integer) return Integer;
   -- Returns the sum of A and B

   function Subtract(A, B : Integer) return Integer;
   -- Returns the difference of A and B (A - B)

   function Multiply(A, B : Integer) return Integer;
   -- Returns the product of A and B

   function Divide(A, B : Integer) return Integer;
   -- Returns the quotient of A divided by B
   -- Raises Constraint_Error if B is zero

   function Power(Base : Integer; Exponent : Natural) return Integer;
   -- Returns Base raised to the power of Exponent

   function Modulo(A, B : Integer) return Integer;
   -- Returns the remainder of A divided by B
   -- Raises Constraint_Error if B is zero

end Math_Operations;
package body FP_Arithmetic with SPARK_Mode is

   function Add (X, Y : Big_Real) return Big_Real is
   begin
      return X + Y;
   end Add;

   function Sub (X, Y : Big_Real) return Big_Real is
   begin
      return X - Y;
   end Sub;

   function Mul (X, Y : Big_Real) return Big_Real is
   begin
      return X * Y;
   end Mul;

   function Div (X, Y : Big_Real) return Big_Real is
   begin
      return X / Y;
   end Div;

   function Square (X : Big_Real) return Big_Real is
   begin
      return X * X;
   end Square;

   function Reciprocal (X : Big_Real) return Big_Real is
   begin
      return 1.0 / X;
   end Reciprocal;

end FP_Arithmetic;

package body FP_Arithmetic with SPARK_Mode is

   function Add (X, Y : Float) return Float is
   begin
      return X + Y;
   end Add;

   function Sub (X, Y : Float) return Float is
   begin
      return X - Y;
   end Sub;

   function Mul (X, Y : Float) return Float is
   begin
      return X * Y;
   end Mul;

   function Div (X, Y : Float) return Float is
   begin
      return X / Y;
   end Div;

   function Square (X : Float) return Float is
   begin
      return X * X;
   end Square;

   function Reciprocal (X : Float) return Float is
   begin
      return 1.0 / X;
   end Reciprocal;

   function Average (X, Y : Float) return Float is
   begin
      return (X + Y) / 2.0;
   end Average;

   function Horner (X : Float) return Float is
   begin
      return ((((2.0 * X + 3.0) * X + 4.0) * X + 5.0) * X + 6.0);
   end Horner;

   function Lerp (A, B, T : Float) return Float is
   begin
      return A + (B - A) * T;
   end Lerp;

end FP_Arithmetic;

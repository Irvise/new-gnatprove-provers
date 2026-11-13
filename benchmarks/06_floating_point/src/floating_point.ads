--  Small floating-point benchmark (IEEE-754 reasoning through Why3).

package Floating_Point with SPARK_Mode is

   function Clamp (X, Lo, Hi : Float) return Float
     with
       Pre  => Lo <= Hi,
       Post => Clamp'Result >= Lo and then Clamp'Result <= Hi;

   function Abs_Val (X : Float) return Float
     with Post => Abs_Val'Result >= 0.0;

   function Scale (X : Float; C : Float) return Float
     with
       Pre  => abs X <= 1_000.0 and then abs C <= 1_000.0,
       Post => Scale'Result = X * C and then abs Scale'Result <= 1_000_000.0;

   function Avg (A, B : Float) return Float
     with
       Pre  => abs A <= 1_000.0 and then abs B <= 1_000.0,
       Post => Avg'Result = (A + B) / 2.0 and then abs Avg'Result <= 1_000.0;

end Floating_Point;

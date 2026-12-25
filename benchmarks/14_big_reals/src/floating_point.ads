with SPARK.Big_Reals; use SPARK.Big_Reals;

package Floating_Point with SPARK_Mode is

   function Clamp (X, Lo, Hi : Big_Real) return Big_Real
     with
       Pre  => Lo <= Hi,
       Post => Clamp'Result >= Lo and then Clamp'Result <= Hi;

   function Abs_Val (X : Big_Real) return Big_Real
     with Post => Abs_Val'Result >= 0.0;

   function Scale (X : Big_Real; C : Big_Real) return Big_Real
     with
       Pre  => abs X <= 1_000.0 and then abs C <= 1_000.0,
       Post => Scale'Result = X * C and then abs Scale'Result <= 1_000_000.0;

   function Avg (A, B : Big_Real) return Big_Real
     with
       Pre  => abs A <= 1_000.0 and then abs B <= 1_000.0,
       Post => Avg'Result = (A + B) / 2.0 and then abs Avg'Result <= 1_000.0;

end Floating_Point;

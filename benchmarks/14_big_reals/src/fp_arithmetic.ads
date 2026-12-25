with SPARK.Big_Reals; use SPARK.Big_Reals;

package FP_Arithmetic with SPARK_Mode is

   function Add (X, Y : Big_Real) return Big_Real
     with
       Pre  => abs X <= 1_000.0 and then abs Y <= 1_000.0,
       Post => Add'Result = X + Y and then abs Add'Result <= 2_000.0;

   function Sub (X, Y : Big_Real) return Big_Real
     with
       Pre  => abs X <= 1_000.0 and then abs Y <= 1_000.0,
       Post => Sub'Result = X - Y and then abs Sub'Result <= 2_000.0;

   function Mul (X, Y : Big_Real) return Big_Real
     with
       Pre  => abs X <= 100.0 and then abs Y <= 100.0,
       Post => Mul'Result = X * Y and then abs Mul'Result <= 10_000.0;

   function Div (X, Y : Big_Real) return Big_Real
     with
       Pre  => abs X <= 100.0
               and then abs Y >= 1.0
               and then abs Y <= 100.0,
       Post => Div'Result = X / Y and then abs Div'Result <= 100.0;

   function Square (X : Big_Real) return Big_Real
     with
       Pre  => abs X <= 100.0,
       Post => Square'Result = X * X and then Square'Result >= 0.0;

   function Reciprocal (X : Big_Real) return Big_Real
     with
       Pre  => X >= 1.0 and then X <= 100.0,
       Post => Reciprocal'Result = 1.0 / X
               and then Reciprocal'Result >= 0.01
               and then Reciprocal'Result <= 1.0;

end FP_Arithmetic;

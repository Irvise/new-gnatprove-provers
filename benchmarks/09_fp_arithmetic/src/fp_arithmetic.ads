--  Floating-point arithmetic benchmark.
--
--  Only scalar FP expressions are used here.  Exact postconditions make
--  the VCs cheap for the prover and keep the focus on IEEE-754
--  evaluation, division and constant folding rather than on loop
--  invariants.  This targets the FP changes in recent Z3/CVC5 releases
--  (division normalisation, FMA/rounding fixes, MPFR constant folding).

package FP_Arithmetic with SPARK_Mode is

   function Add (X, Y : Float) return Float
     with
       Pre  => abs X <= 1_000.0 and then abs Y <= 1_000.0,
       Post => Add'Result = X + Y and then abs Add'Result <= 2_000.0;

   function Sub (X, Y : Float) return Float
     with
       Pre  => abs X <= 1_000.0 and then abs Y <= 1_000.0,
       Post => Sub'Result = X - Y and then abs Sub'Result <= 2_000.0;

   function Mul (X, Y : Float) return Float
     with
       Pre  => abs X <= 100.0 and then abs Y <= 100.0,
       Post => Mul'Result = X * Y and then abs Mul'Result <= 10_000.0;

   function Div (X, Y : Float) return Float
     with
       Pre  => abs X <= 100.0
               and then abs Y >= 1.0
               and then abs Y <= 100.0,
       Post => Div'Result = X / Y and then abs Div'Result <= 100.0;

   function Square (X : Float) return Float
     with
       Pre  => abs X <= 100.0,
       Post => Square'Result = X * X and then Square'Result >= 0.0;

   function Reciprocal (X : Float) return Float
     with
       Pre  => X >= 1.0 and then X <= 100.0,
       Post => Reciprocal'Result = 1.0 / X
               and then Reciprocal'Result >= 0.01
               and then Reciprocal'Result <= 1.0;




end FP_Arithmetic;

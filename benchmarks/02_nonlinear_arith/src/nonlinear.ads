--  Non-linear arithmetic benchmark: multiplication, exponentiation, modulo
--  and bounded looping arithmetic.  All values are bounded so that the
--  only interesting VCs are the arithmetic ones, not integer overflow.

package Nonlinear with SPARK_Mode is

   subtype Small_N is Natural range 0 .. 100;
   subtype Bound_N is Natural range 0 .. 1_000;

   function Sum_Squares (N : Small_N) return Natural
     with Post => Sum_Squares'Result >= N;

   function Square (X : Small_N) return Natural
     with Post => Square'Result = X * X;

   function Gcd (A, B : Bound_N) return Natural
     with
       Pre  => A > 0 and then B > 0,
       Post => Gcd'Result > 0;

   function Steps_To_Zero (N : Bound_N) return Natural
     with Post => Steps_To_Zero'Result = N;

end Nonlinear;

--  Optional hard FP case: a Horner polynomial with a precondition that
--  keeps the mathematical result small.  The body generates FP overflow
--  checks.  Z3 5.4.1 reaches a 20k-step limit on one of these checks
--  where 4.15.4 succeeds, so this is kept out of the fast default suite.

package FP_Horner with SPARK_Mode is

   function Horner (X : Float) return Float
     with
       Pre  => X >= -1.0 and then X <= 1.0,
       Post => Horner'Result =
                 ((((2.0 * X + 3.0) * X + 4.0) * X + 5.0) * X + 6.0);

end FP_Horner;

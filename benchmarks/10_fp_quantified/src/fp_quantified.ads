--  Floating-point plus quantifier benchmark.
--
--  Element-wise operations on Float arrays with quantified contracts.
--  Z3 5.1/5.3 fixed several issues for quantified Float32 arrays and
--  CVC5 1.4 switched FP constant folding to MPFR.

package FP_Quantified with SPARK_Mode is

   subtype Index is Positive range 1 .. 100;
   type Arr is array (Index range <>) of Float;

   function All_Nonnegative (A : Arr) return Boolean is
     (for all I in A'Range => A (I) >= 0.0);

   function Negate (A : Arr) return Arr
     with
       Post => Negate'Result'First = A'First
               and then Negate'Result'Last = A'Last
               and then
                 (for all I in A'Range => Negate'Result (I) = -A (I));

   function Scale (A : Arr; C : Float) return Arr
     with
       Pre  => abs C <= 10.0
               and then (for all I in A'Range => abs A (I) <= 100.0),
       Post => Scale'Result'First = A'First
               and then Scale'Result'Last = A'Last
               and then
                 (for all I in A'Range => Scale'Result (I) = A (I) * C);

   function Add_Arrays (A, B : Arr) return Arr
     with
       Pre  => A'First = B'First
               and then A'Last = B'Last
               and then (for all I in A'Range => abs A (I) <= 100.0)
               and then (for all I in A'Range => abs B (I) <= 100.0),
       Post => Add_Arrays'Result'First = A'First
               and then Add_Arrays'Result'Last = A'Last
               and then
                 (for all I in A'Range =>
                    abs Add_Arrays'Result (I) <= 200.0);

end FP_Quantified;

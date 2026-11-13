package body FP_Quantified with SPARK_Mode is

   function Negate (A : Arr) return Arr is
      R : Arr (A'Range) := (others => 0.0);
   begin
      for I in A'Range loop
         R (I) := -A (I);
         pragma Loop_Invariant
           (for all J in A'First .. I => R (J) = -A (J));
      end loop;
      return R;
   end Negate;

   function Scale (A : Arr; C : Float) return Arr is
      R : Arr (A'Range) := (others => 0.0);
   begin
      for I in A'Range loop
         R (I) := A (I) * C;
         pragma Loop_Invariant
           (for all J in A'First .. I => R (J) = A (J) * C);
      end loop;
      return R;
   end Scale;


end FP_Quantified;

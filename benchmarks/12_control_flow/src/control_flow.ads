--  Control-flow benchmark: nested loops, early returns, exits, case
--  statements and quantified loop invariants.

package Control_Flow with SPARK_Mode is

   subtype Index is Positive range 1 .. 1_000;
   type Arr is array (Index range <>) of Integer;

   subtype Value is Integer range -1_000 .. 1_000;
   subtype Small_N is Natural range 0 .. 100;

   function Sum_Until_Negative (A : Arr) return Integer
     with
       Pre  => (for all I in A'Range => A (I) in Value),
       Post => Sum_Until_Negative'Result >= 0;

   function Count_Pairs (N : Small_N) return Natural
     with Post => Count_Pairs'Result = N * N;

   function Classify (X : Integer) return Natural
     with
       Pre  => X in -1_000 .. 1_000,
       Post => Classify'Result =
                 (if X < 0 then 0
                  elsif X = 0 then 1
                  elsif X mod 3 = 0 then 2
                  elsif X mod 3 = 1 then 3
                  else 4);

   function First_Nonzero (A : Arr) return Natural
     with
       Post => (if First_Nonzero'Result in A'Range
                then A (First_Nonzero'Result) /= 0
                else (for all I in A'Range => A (I) = 0));

   function Count_Signs (A : Arr; Positive_Only : Boolean) return Natural
     with Post => Count_Signs'Result <= A'Length;

end Control_Flow;

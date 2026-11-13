--  Quantifier benchmark: quantified contracts and loop invariants.

package Quantified with SPARK_Mode is

   subtype Index is Positive range 1 .. 1_000;
   type Arr is array (Index range <>) of Integer;

   function All_Equal (A : Arr) return Boolean is
     (for all I in A'Range => A (I) = A (A'First));

   function Count (A : Arr; V : Integer) return Natural
     with Post => Count'Result <= A'Length;

   procedure Fill (A : out Arr; V : Integer)
     with
       Pre  => A'Length > 0,
       Post => (for all I in A'Range => A (I) = V);

   function Find_First (A : Arr; V : Integer) return Integer
     with
       Pre  => (for some I in A'Range => A (I) = V),
       Post => Find_First'Result in A'Range
               and then A (Find_First'Result) = V
               and then
                 (for all I in A'First .. Find_First'Result - 1 =>
                    A (I) /= V);

   procedure Sort_Two (A : in out Arr)
     with
       Pre  => A'Length = 2,
       Post => A (A'First) <= A (A'Last);

end Quantified;

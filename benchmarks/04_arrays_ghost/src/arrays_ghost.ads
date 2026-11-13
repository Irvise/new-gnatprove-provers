--  Array benchmark with quantified contracts and ghost-style properties.

package Arrays_Ghost with SPARK_Mode is

   subtype Index is Positive range 1 .. 1_000;
   type Arr is array (Index range <>) of Integer;

   function Reverse_Array (A : Arr) return Arr
     with
       Post => Reverse_Array'Result'First = A'First
               and then Reverse_Array'Result'Last = A'Last
               and then
                 (for all I in A'Range =>
                    Reverse_Array'Result
                      (Reverse_Array'Result'First + (A'Last - I)) = A (I));

   procedure Copy (Src : Arr; Dst : out Arr)
     with
       Pre  => Src'First = Dst'First and then Src'Last = Dst'Last,
       Post => (for all I in Src'Range => Dst (I) = Src (I));

   function Max (A : Arr) return Integer
     with
       Pre  => A'Length > 0,
       Post => (for all I in A'Range => Max'Result >= A (I))
               and then (for some I in A'Range => Max'Result = A (I));

   procedure Zero (A : out Arr)
     with Post => (for all I in A'Range => A (I) = 0);

end Arrays_Ghost;

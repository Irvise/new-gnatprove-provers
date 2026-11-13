--  Linear integer arithmetic benchmark: binary search over a sorted array.
--  The verification conditions exercise linear arithmetic, array indexing,
--  quantified loop invariants and bounds/overflow checks.

package Binary_Search with SPARK_Mode is

   subtype Index is Positive range 1 .. 1_000;
   type Arr is array (Index range <>) of Integer;

   function Sorted (A : Arr) return Boolean is
     (for all I in A'Range =>
        (for all J in A'Range =>
           (if I < J then A (I) <= A (J))));

   function Search (A : Arr; Key : Integer) return Integer
     with
       Pre  => A'Length > 0 and then Sorted (A),
       Post =>
         (if Search'Result in A'Range then A (Search'Result) = Key
          else (for all I in A'Range => A (I) /= Key));

end Binary_Search;

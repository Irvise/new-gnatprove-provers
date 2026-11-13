package body Binary_Search with SPARK_Mode is

   function Search (A : Arr; Key : Integer) return Integer is
      Low  : Integer := A'First;
      High : Integer := A'Last;
      Mid  : Integer;
   begin
      while Low <= High loop
         pragma Loop_Variant (Increases => Low, Decreases => High);
         pragma Loop_Invariant (Low in A'First .. A'Last + 1);
         pragma Loop_Invariant (High in A'First - 1 .. A'Last);
         pragma Loop_Invariant
           (for all I in A'First .. Low - 1 => A (I) < Key);
         pragma Loop_Invariant
           (for all I in A'Range => (if I > High then Key < A (I)));
         Mid := Low + (High - Low) / 2;
         if A (Mid) < Key then
            Low := Mid + 1;
         elsif A (Mid) > Key then
            High := Mid - 1;
         else
            return Mid;
         end if;
      end loop;
      pragma Assert (for all I in A'Range => A (I) /= Key);
      return A'First - 1;
   end Search;

end Binary_Search;

package body Arrays_Ghost with SPARK_Mode is

   function Reverse_Array (A : Arr) return Arr is
      R : Arr (A'Range) := A;
   begin
      for I in A'Range loop
         R (A'First + A'Last - I) := A (I);
         pragma Loop_Invariant
           (for all J in A'First .. I =>
              R (A'First + A'Last - J) = A (J));
      end loop;
      return R;
   end Reverse_Array;

   procedure Copy (Src : Arr; Dst : out Arr) is
   begin
      Dst := (others => 0);
      for I in Src'Range loop
         Dst (I) := Src (I);
         pragma Loop_Invariant
           (for all J in Src'First .. I => Dst (J) = Src (J));
      end loop;
   end Copy;

   function Max (A : Arr) return Integer is
      M : Integer := A (A'First);
      I : Integer := A'First + 1;
   begin
      while I <= A'Last loop
         pragma Loop_Invariant (I in A'Range);
         pragma Loop_Invariant (for all J in A'First .. I - 1 => M >= A (J));
         pragma Loop_Invariant (for some J in A'First .. I - 1 => M = A (J));
         pragma Loop_Variant (Increases => I);
         if A (I) > M then
            M := A (I);
         end if;
         I := I + 1;
      end loop;
      return M;
   end Max;

   procedure Zero (A : out Arr) is
   begin
      A := (others => 0);
      for I in A'Range loop
         A (I) := 0;
         pragma Loop_Invariant (for all J in A'First .. I => A (J) = 0);
      end loop;
   end Zero;

end Arrays_Ghost;

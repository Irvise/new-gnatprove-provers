package body Quantified with SPARK_Mode is

   function Count (A : Arr; V : Integer) return Natural is
      C : Natural := 0;
      I : Integer := A'First;
   begin
      while I <= A'Last loop
         pragma Loop_Invariant (I in A'Range);
         pragma Loop_Invariant (C <= I - A'First);
         pragma Loop_Variant (Increases => I);
         if A (I) = V then
            C := C + 1;
         end if;
         I := I + 1;
      end loop;
      return C;
   end Count;

   procedure Fill (A : out Arr; V : Integer) is
   begin
      A := (others => V);
   end Fill;

   function Find_First (A : Arr; V : Integer) return Integer is
      I : Integer := A'First;
   begin
      while I <= A'Last loop
         pragma Loop_Invariant (I in A'Range);
         pragma Loop_Invariant
           (for all J in A'First .. I - 1 => A (J) /= V);
         pragma Loop_Variant (Increases => I);
         if A (I) = V then
            return I;
         end if;
         I := I + 1;
      end loop;
      return A'First;
   end Find_First;

   procedure Sort_Two (A : in out Arr) is
      T : Integer;
   begin
      if A (A'First) > A (A'Last) then
         T := A (A'First);
         A (A'First) := A (A'Last);
         A (A'Last) := T;
      end if;
   end Sort_Two;

end Quantified;

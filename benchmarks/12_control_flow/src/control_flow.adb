package body Control_Flow with SPARK_Mode is

   function Sum_Until_Negative (A : Arr) return Integer is
      S : Integer := 0;
      I : Integer := A'First;
   begin
      while I <= A'Last loop
         pragma Loop_Invariant (I in A'First .. A'Last + 1);
         pragma Loop_Invariant (S >= 0);
         pragma Loop_Invariant (S <= (I - A'First) * 1_000);
         pragma Loop_Variant (Increases => I);
         exit when A (I) < 0;
         S := S + A (I);
         I := I + 1;
      end loop;
      return S;
   end Sum_Until_Negative;

   function Count_Pairs (N : Small_N) return Natural is
      C : Natural := 0;
   begin
      for I in 1 .. N loop
         for J in 1 .. N loop
            C := C + 1;
            pragma Loop_Invariant (C = (I - 1) * N + J);
         end loop;
         pragma Loop_Invariant (C = I * N);
      end loop;
      return C;
   end Count_Pairs;

   function Classify (X : Integer) return Natural is
   begin
      if X < 0 then
         return 0;
      elsif X = 0 then
         return 1;
      else
         case X mod 3 is
            when 0      => return 2;
            when 1      => return 3;
            when others => return 4;
         end case;
      end if;
   end Classify;

   function First_Nonzero (A : Arr) return Natural is
      I : Integer := A'First;
   begin
      while I <= A'Last loop
         pragma Loop_Invariant (I in A'First .. A'Last + 1);
         pragma Loop_Invariant
           (for all J in A'First .. I - 1 => A (J) = 0);
         pragma Loop_Variant (Increases => I);
         if A (I) /= 0 then
            return I;
         end if;
         I := I + 1;
      end loop;
      return 0;
   end First_Nonzero;

   function Count_Signs (A : Arr; Positive_Only : Boolean) return Natural is
      C : Natural := 0;
      I : Integer := A'First;
   begin
      while I <= A'Last loop
         pragma Loop_Invariant (I in A'First .. A'Last + 1);
         pragma Loop_Invariant (C <= I - A'First);
         pragma Loop_Variant (Increases => I);
         if (Positive_Only and then A (I) > 0)
           or else (not Positive_Only and then A (I) < 0)
         then
            C := C + 1;
         end if;
         I := I + 1;
      end loop;
      return C;
   end Count_Signs;

end Control_Flow;

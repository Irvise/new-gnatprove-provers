package body Bitvectors with SPARK_Mode is

   function Shift_Left (X : U16; N : Natural) return U16 is
     (X * 2 ** N);

   function Popcount (X : U8) return Natural is
      V : U8 := X;
      C : Natural := 0;
   begin
      for I in Natural range 0 .. 7 loop
         if (V and 1) /= 0 then
            C := C + 1;
         end if;
         V := V / 2;
         pragma Loop_Invariant (C <= I + 1);
      end loop;
      return C;
   end Popcount;

   function Rotate_Left8 (X : U8; N : Natural) return U8 is
   begin
      if N = 0 then
         return X;
      else
         declare
            L : constant U8 := U8 (X * 2 ** N);
            R : constant U8 := U8 (X / 2 ** (8 - N));
         begin
            return L or R;
         end;
      end if;
   end Rotate_Left8;

end Bitvectors;

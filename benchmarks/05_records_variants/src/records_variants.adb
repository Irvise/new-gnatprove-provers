package body Records_Variants with SPARK_Mode is

   function Area (S : Shape) return Natural is
   begin
      case S.K is
         when Circle =>
            return S.Radius * S.Radius * 3;
         when Rect =>
            return S.Width * S.Height;
         when Triangle =>
            return (S.Base * S.Altitude) / 2;
      end case;
   end Area;

   procedure Set_Radius (S : in out Shape; R : Dimension) is
   begin
      S.Radius := R;
   end Set_Radius;

   function Total_Area (A : Shape_Array) return Natural is
      T : Natural := 0;
      I : Integer := A'First;
   begin
      while I <= A'Last loop
         pragma Loop_Invariant (I in A'Range);
         pragma Loop_Invariant (T <= (I - A'First) * 3_000_000);
         pragma Loop_Variant (Increases => I);
         T := T + Area (A (I));
         I := I + 1;
      end loop;
      return T;
   end Total_Area;

   function Count_Kind (A : Shape_Array; K : Kind) return Natural is
      C : Natural := 0;
      I : Integer := A'First;
   begin
      while I <= A'Last loop
         pragma Loop_Invariant (I in A'Range);
         pragma Loop_Invariant (C <= I - A'First);
         pragma Loop_Variant (Increases => I);
         if A (I).K = K then
            C := C + 1;
         end if;
         I := I + 1;
      end loop;
      return C;
   end Count_Kind;

end Records_Variants;

with Records_Variants; use Records_Variants;

procedure Main with SPARK_Mode is
   C : Shape := (K => Circle, Radius => 2);
   R : Shape := (K => Rect, Width => 3, Height => 4);
   T : Shape := (K => Triangle, Base => 6, Altitude => 2);
   A : Shape_Array (1 .. 3) := (C, R, T);
   N : Natural;
begin
   pragma Assert (Area (C) = 12);
   pragma Assert (Area (R) = 12);
   pragma Assert (Area (T) = 6);

   Set_Radius (C, 5);
   pragma Assert (C.Radius = 5);
   pragma Assert (Area (C) = 75);

   N := Total_Area (A);
   pragma Assert (N >= 0);

   N := Count_Kind (A, Rect);
   pragma Assert (N <= A'Length);
end Main;

with Floating_Point; use Floating_Point;

procedure Main with SPARK_Mode is
   X : Float := 5.0;
   Y : Float;
begin
   Y := Clamp (X, 0.0, 3.0);
   pragma Assert (Y <= 3.0 and Y >= 0.0);

   Y := Abs_Val (-4.5);
   pragma Assert (Y >= 0.0);

   Y := Scale (2.0, 3.0);
   pragma Assert (Y = 6.0);

   Y := Avg (2.0, 4.0);
   pragma Assert (Y >= 0.0);
end Main;

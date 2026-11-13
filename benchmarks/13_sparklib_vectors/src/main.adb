with SPARKlib_Vectors; use SPARKlib_Vectors;

procedure Main with SPARK_Mode is
   use V;

   Vec  : Vector (10);
   Vec2 : Vector (10);
begin
   Append (Vec, 1);
   Append (Vec, 2);
   Append (Vec, 3);

   pragma Assert (Natural (Length (Vec)) = 3);
   pragma Assert (Element (Vec, 1) = 1);
   pragma Assert (Element (Vec, 2) = 2);
   pragma Assert (Element (Vec, 3) = 3);

   Fill (Vec2, 5);
   pragma Assert (Natural (Length (Vec2)) = 5);
end Main;

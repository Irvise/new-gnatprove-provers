with FP_Arithmetic; use FP_Arithmetic;

procedure Main with SPARK_Mode is
   X : Float;
begin
   X := Add (1.0, 2.0);
   pragma Assert (X = 3.0);

   X := Sub (1.0, 2.0);
   pragma Assert (X = -1.0);

   X := Mul (0.5, 8.0);
   pragma Assert (X = 4.0);

   X := Div (1.0, 3.0);
   pragma Assert (X > 0.333);
   pragma Assert (X < 0.334);

   X := Square (3.0);
   pragma Assert (X = 9.0);

   X := Reciprocal (4.0);
   pragma Assert (X = 0.25);

   X := Average (2.0, 4.0);
   pragma Assert (X = 3.0);

   X := Horner (0.5);
   pragma Assert (X = 10.0);

   X := Lerp (2.0, 4.0, 0.5);
   pragma Assert (X = 3.0);
end Main;

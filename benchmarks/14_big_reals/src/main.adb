with SPARK.Big_Reals; use SPARK.Big_Reals;
with Floating_Point; use Floating_Point;
with FP_Arithmetic; use FP_Arithmetic;

procedure Main with SPARK_Mode is
   X : Big_Real := 0.0;
   Y : Big_Real;
begin
   --  From 06_floating_point: clamping, abs, scaling, averaging.
   Y := Clamp (X, 0.0, 3.0);
   pragma Assert (Y <= 3.0 and Y >= 0.0);

   Y := Abs_Val (-4.5);
   pragma Assert (Y >= 0.0);

   Y := Scale (2.0, 3.0);
   pragma Assert (Y = 6.0);

   Y := Avg (2.0, 4.0);
   pragma Assert (Y >= 0.0);

   --  From 09_fp_arithmetic: exact-value and division checks.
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
end Main;

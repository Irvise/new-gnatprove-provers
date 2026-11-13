with Nonlinear;

procedure Main with SPARK_Mode is
   S : Natural;
   G : Natural;
   R : Natural;
   P : Natural;
begin
   S := Nonlinear.Sum_Squares (10);
   pragma Assert (S >= 10);

   G := Nonlinear.Gcd (48, 18);
   pragma Assert (G > 0);

   R := Nonlinear.Steps_To_Zero (100);
   pragma Assert (R = 100);

   P := Nonlinear.Square (5);
   pragma Assert (P = 25);
end Main;

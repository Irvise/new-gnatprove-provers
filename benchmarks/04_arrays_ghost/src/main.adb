with Arrays_Ghost; use Arrays_Ghost;

procedure Main with SPARK_Mode is
   A : Arr (1 .. 6) := (1, 2, 3, 4, 5, 6);
   B : Arr (1 .. 6);
   M : Integer;
begin
   B := Reverse_Array (A);
   pragma Assert (B (1) = 6);
   pragma Assert (B (6) = 1);

   Copy (A, B);
   pragma Assert (B = A);

   M := Max (A);
   pragma Assert (M = 6);

   Zero (B);
   pragma Assert (B (1) = 0 and B (6) = 0);
end Main;

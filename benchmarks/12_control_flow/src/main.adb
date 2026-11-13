with Control_Flow; use Control_Flow;

procedure Main with SPARK_Mode is
   A : Arr (1 .. 6) := (1, 2, 3, -1, 5, 6);
   B : Arr (1 .. 4) := (0, 0, 7, 0);
   N : Natural;
   S : Integer;
begin
   S := Sum_Until_Negative (A);
   pragma Assert (S >= 0);

   N := Count_Pairs (4);
   pragma Assert (N = 16);

   N := Classify (7);
   pragma Assert (N = 3);

   N := First_Nonzero (B);
   pragma Assert (N = 3);

   N := Count_Signs (A, True);
   pragma Assert (N <= A'Length);
end Main;

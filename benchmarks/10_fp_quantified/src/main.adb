with FP_Quantified; use FP_Quantified;

procedure Main with SPARK_Mode is
   A : Arr (1 .. 4) := (1.0, 2.0, 3.0, 4.0);
   B : Arr (1 .. 4) := (2.0, 2.0, 4.0, 8.0);
   R : Arr (1 .. 4);
begin
   R := Negate (A);
   pragma Assert (R (1) = -1.0 and R (4) = -4.0);

   R := Scale (A, 2.0);
   pragma Assert (R (1) = 2.0 and R (4) = 8.0);

   R := Add_Arrays (A, B);
   pragma Assert (abs R (1) <= 200.0 and abs R (4) <= 200.0);

   pragma Assert (All_Nonnegative (A));

   --  Constant-folding checks: these exercise the FP rewriter rather
   --  than the search engine.
   pragma Assert (1.0 / 3.0 > 0.333);
   pragma Assert (1.0 / 3.0 < 0.334);
   pragma Assert (1.0 / 7.0 * 7.0 > 0.999);
   pragma Assert (1.0 / 7.0 * 7.0 < 1.001);
   pragma Assert (0.25 * 4.0 = 1.0);
   pragma Assert (10.0 / 4.0 = 2.5);
end Main;

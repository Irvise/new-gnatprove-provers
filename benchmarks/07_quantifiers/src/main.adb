with Quantified; use Quantified;

procedure Main with SPARK_Mode is
   A : Arr (1 .. 6) := (4, 2, 7, 2, 9, 2);
   B : Arr (1 .. 6);
   N : Natural;
   P : Integer;
begin
   N := Count (A, 2);
   pragma Assert (N <= A'Length);

   Fill (B, 5);
   pragma Assert (All_Equal (B));

   P := Find_First (A, 7);
   pragma Assert (P = 3);

   Sort_Two (B (1 .. 2));
   pragma Assert (B (1) <= B (2));
end Main;

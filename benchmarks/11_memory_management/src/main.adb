with Memory_Management; use Memory_Management;

procedure Main with SPARK_Mode is
   R : Integer;
   R1, R2 : Integer;
begin
   Allocate_Free (7, R);
   pragma Assert (R = 7);

   Nested_Allocate_Free (8, R);
   pragma Assert (R = 8);

   Ownership_Move (9, R);
   pragma Assert (R = 9);

   Allocate_Two_And_Free (3, 4, R);
   pragma Assert (R = 7);

   Swap_And_Free (10, 20, R1, R2);
   pragma Assert (R1 = 20 and R2 = 10);

   Chain_Sum_And_Free (R);
   pragma Assert (R = 3);
end Main;

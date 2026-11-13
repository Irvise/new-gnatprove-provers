with Binary_Search;

procedure Main with SPARK_Mode is
   A : Binary_Search.Arr (1 .. 8) := (1, 3, 5, 7, 9, 11, 13, 15);
   P : Integer;
begin
   P := Binary_Search.Search (A, 7);
   pragma Assert (P = 4);
end Main;

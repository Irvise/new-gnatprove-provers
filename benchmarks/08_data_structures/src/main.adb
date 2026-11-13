with Bounded_Stack; use Bounded_Stack;

procedure Main with SPARK_Mode is
   S : Stack;
   X : Integer;
begin
   Clear (S);
   pragma Assert (Is_Empty (S));

   Push (S, 10);
   Push (S, 20);
   pragma Assert (Size (S) = 2);
   pragma Assert (Peek (S) = 20);

   Pop (S, X);
   pragma Assert (X = 20);
   pragma Assert (Peek (S) = 10);

   Pop (S, X);
   pragma Assert (X = 10);
   pragma Assert (Is_Empty (S));
end Main;

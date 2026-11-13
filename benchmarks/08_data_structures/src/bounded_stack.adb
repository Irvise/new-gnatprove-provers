package body Bounded_Stack with SPARK_Mode is

   function Peek (S : Stack) return Integer is
   begin
      return S.Data (S.Top);
   end Peek;

   procedure Push (S : in out Stack; X : Integer) is
   begin
      S.Top := S.Top + 1;
      S.Data (S.Top) := X;
   end Push;

   procedure Pop (S : in out Stack; X : out Integer) is
   begin
      X := S.Data (S.Top);
      S.Top := S.Top - 1;
   end Pop;

   procedure Clear (S : out Stack) is
   begin
      S := (Data => (others => 0), Top => 0);
   end Clear;

end Bounded_Stack;

--  Data-structure benchmark: bounded stack with contracts using 'Old.

package Bounded_Stack with SPARK_Mode is

   Max : constant := 16;

   subtype Slot is Positive range 1 .. Max;
   type Item_Array is array (Slot range <>) of Integer;

   subtype Top_Range is Natural range 0 .. Max;

   type Stack is record
      Data : Item_Array (1 .. Max);
      Top  : Top_Range := 0;
   end record;

   function Is_Empty (S : Stack) return Boolean is (S.Top = 0);
   function Is_Full (S : Stack) return Boolean is (S.Top = Max);
   function Size (S : Stack) return Natural is (S.Top);

   function Peek (S : Stack) return Integer
     with
       Pre  => not Is_Empty (S),
       Post => Peek'Result = S.Data (S.Top);

   procedure Push (S : in out Stack; X : Integer)
     with
       Pre  => not Is_Full (S),
       Post => S.Top = S.Top'Old + 1
               and then S.Data (S.Top) = X
               and then
                 (for all I in 1 .. S.Top'Old => S.Data (I) = S.Data'Old (I));

   procedure Pop (S : in out Stack; X : out Integer)
     with
       Pre  => not Is_Empty (S),
       Post => S.Top = S.Top'Old - 1
               and then X = S.Data'Old (S.Top'Old)
               and then
                 (for all I in 1 .. S.Top => S.Data (I) = S.Data'Old (I));

   procedure Clear (S : out Stack)
     with Post => Is_Empty (S);

end Bounded_Stack;

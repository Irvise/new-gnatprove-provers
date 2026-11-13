--  Memory-management benchmark: ownership moves, allocators, explicit
--  deallocation and leak checks.  Adapted from the style of the SPARK
--  User's Guide access-type examples.

with Ada.Unchecked_Deallocation;

package Memory_Management with SPARK_Mode is

   type Int_Ptr is access Integer;
   type Int_Ptr_Ptr is access Int_Ptr;

   procedure Free_Int is new Ada.Unchecked_Deallocation
     (Object => Integer, Name => Int_Ptr);

   procedure Free_Int_Ptr is new Ada.Unchecked_Deallocation
     (Object => Int_Ptr, Name => Int_Ptr_Ptr);

   procedure Allocate_Free (Value : Integer; Result : out Integer)
     with Post => Result = Value;

   procedure Nested_Allocate_Free (Value : Integer; Result : out Integer)
     with Post => Result = Value;

   procedure Ownership_Move (Value : Integer; Result : out Integer)
     with Post => Result = Value;

   procedure Swap_And_Free
     (A_Value, B_Value : Integer; R1, R2 : out Integer)
     with Post => R1 = B_Value and then R2 = A_Value;

   procedure Allocate_Two_And_Free
     (A_Value, B_Value : Integer; Sum : out Integer)
     with
       Pre  => A_Value in -1_000 .. 1_000 and then B_Value in -1_000 .. 1_000,
       Post => Sum = A_Value + B_Value;

   type Node;
   type Node_Ptr is access Node;
   type Node is record
      Value : Integer;
      Next  : Node_Ptr;
   end record;

   procedure Free_Node is new Ada.Unchecked_Deallocation
     (Object => Node, Name => Node_Ptr);

   procedure Chain_Sum_And_Free (Result : out Integer)
     with Post => Result = 3;

end Memory_Management;

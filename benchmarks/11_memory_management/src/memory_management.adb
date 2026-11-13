package body Memory_Management with SPARK_Mode is

   procedure Allocate_Free (Value : Integer; Result : out Integer) is
      P : Int_Ptr := new Integer'(Value);
   begin
      Result := P.all;
      Free_Int (P);
   end Allocate_Free;

   procedure Nested_Allocate_Free (Value : Integer; Result : out Integer) is
      P : Int_Ptr_Ptr := new Int_Ptr'(new Integer'(Value));
   begin
      Result := P.all.all;
      Free_Int (P.all);
      Free_Int_Ptr (P);
   end Nested_Allocate_Free;

   procedure Ownership_Move (Value : Integer; Result : out Integer) is
      P : Int_Ptr := new Integer'(Value);
      Q : Int_Ptr := P;  --  ownership of P moves to Q
   begin
      Result := Q.all;
      Free_Int (Q);
   end Ownership_Move;

   procedure Swap_And_Free
     (A_Value, B_Value : Integer; R1, R2 : out Integer)
   is
      X : Int_Ptr := new Integer'(A_Value);
      Y : Int_Ptr := new Integer'(B_Value);
      T : Int_Ptr := X;  --  move X to T
   begin
      X := Y;            --  move Y to X
      Y := T;            --  move T to Y
      R1 := X.all;
      R2 := Y.all;
      Free_Int (X);
      Free_Int (Y);
   end Swap_And_Free;

   procedure Allocate_Two_And_Free
     (A_Value, B_Value : Integer; Sum : out Integer)
   is
      P : Int_Ptr := new Integer'(A_Value);
      Q : Int_Ptr := new Integer'(B_Value);
   begin
      Sum := P.all + Q.all;
      Free_Int (P);
      Free_Int (Q);
   end Allocate_Two_And_Free;

   procedure Chain_Sum_And_Free (Result : out Integer) is
      A : Node_Ptr := new Node'(Value => 1, Next => null);
      B : Node_Ptr := new Node'(Value => 2, Next => null);
   begin
      A.Next := B;  --  ownership of B moves into the chain
      Result := A.Value + A.Next.Value;
      Free_Node (A.Next);
      Free_Node (A);
   end Chain_Sum_And_Free;

end Memory_Management;

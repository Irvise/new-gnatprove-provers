package body Bitvector_Hard with SPARK_Mode is

   function Add_No_Wrap (A, B : U8) return U8 is
      S : constant Natural := Natural (A) + Natural (B);
   begin
      return U8 (S);
   end Add_No_Wrap;

end Bitvector_Hard;

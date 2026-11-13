with Bitvector_Hard; use Bitvector_Hard;

procedure Main with SPARK_Mode is
   S : U8;
begin
   S := Add_No_Wrap (10, 20);
   pragma Assert (S = 30);
end Main;

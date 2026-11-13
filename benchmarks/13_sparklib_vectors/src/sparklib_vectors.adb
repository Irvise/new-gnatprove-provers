package body SPARKlib_Vectors with SPARK_Mode is

   procedure Fill (Vec : in out V.Vector; N : Natural) is
   begin
      for I in 1 .. N loop
         V.Append (Vec, I);
         pragma Loop_Invariant (Natural (V.Length (Vec)) = I);
         pragma Loop_Invariant (I <= Natural (Vec.Capacity));
      end loop;
   end Fill;

end SPARKlib_Vectors;

--  Optional hard benchmark: proving that a conversion from a modular
--  8-bit type to Natural and back does not wrap.  This is deliberately
--  a bit-vector-heavy VC: some solver versions need the full timeout,
--  which is why it is not part of the default fast suite.

package Bitvector_Hard with SPARK_Mode is

   type U8 is mod 2 ** 8;

   function Add_No_Wrap (A, B : U8) return U8
     with
       Pre  => Natural (A) + Natural (B) <= 255,
       Post => Natural (Add_No_Wrap'Result) = Natural (A) + Natural (B);

end Bitvector_Hard;

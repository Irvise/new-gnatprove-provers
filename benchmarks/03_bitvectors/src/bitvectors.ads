--  Bit-vector / modular-type benchmark.

package Bitvectors with SPARK_Mode is

   type U8  is mod 2 ** 8;
   type U16 is mod 2 ** 16;
   type U32 is mod 2 ** 32;

   function Pack (Hi, Lo : U8) return U16 is
     (U16 (Hi) * 2 ** 8 + U16 (Lo));

   function Unpack_Hi (X : U16) return U8 is (U8 (X / 2 ** 8));
   function Unpack_Lo (X : U16) return U8 is (U8 (X mod 2 ** 8));

   function Mask_Low (X : U16) return U16 is (X and 16#00FF#);
   function Mask_High (X : U16) return U16 is (X and 16#FF00#);

   function Shift_Left (X : U16; N : Natural) return U16
     with Pre => N < 16;

   function Popcount (X : U8) return Natural
     with Post => Popcount'Result <= 8;

   function Rotate_Left8 (X : U8; N : Natural) return U8
     with
       Pre  => N < 8,
       Post => (if N = 0 then Rotate_Left8'Result = X
                else Rotate_Left8'Result =
                       (U8 (X * 2 ** N) or U8 (X / 2 ** (8 - N))));

end Bitvectors;

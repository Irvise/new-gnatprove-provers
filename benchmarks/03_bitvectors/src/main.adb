with Bitvectors; use Bitvectors;

procedure Main with SPARK_Mode is
   X : U16 := 16#ABCD#;
   Y : U8;
   C : Natural;
   R : U8;
begin
   pragma Assert (Pack (16#AB#, 16#CD#) = 16#ABCD#);
   pragma Assert (Unpack_Hi (X) = 16#AB#);
   pragma Assert (Unpack_Lo (X) = 16#CD#);
   pragma Assert (Mask_Low (X) = 16#00CD#);
   pragma Assert (Mask_High (X) = 16#AB00#);

   Y := Unpack_Lo (X);
   C := Popcount (Y);
   pragma Assert (C <= 8);

   R := Rotate_Left8 (16#81#, 1);
   pragma Assert (R = 16#03#);
end Main;

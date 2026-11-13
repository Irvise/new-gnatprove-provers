package body FP_Horner with SPARK_Mode is

   function Horner (X : Float) return Float is
   begin
      return ((((2.0 * X + 3.0) * X + 4.0) * X + 5.0) * X + 6.0);
   end Horner;

end FP_Horner;

package body Floating_Point with SPARK_Mode is

   function Clamp (X, Lo, Hi : Big_Real) return Big_Real is
   begin
      if X < Lo then
         return Lo;
      elsif X > Hi then
         return Hi;
      else
         return X;
      end if;
   end Clamp;

   function Abs_Val (X : Big_Real) return Big_Real is
   begin
      if X < 0.0 then
         return -X;
      else
         return X;
      end if;
   end Abs_Val;

   function Scale (X : Big_Real; C : Big_Real) return Big_Real is
   begin
      return X * C;
   end Scale;

   function Avg (A, B : Big_Real) return Big_Real is
   begin
      return (A + B) / 2.0;
   end Avg;

end Floating_Point;

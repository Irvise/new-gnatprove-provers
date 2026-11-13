package body Floating_Point with SPARK_Mode is

   function Clamp (X, Lo, Hi : Float) return Float is
   begin
      if X < Lo then
         return Lo;
      elsif X > Hi then
         return Hi;
      else
         return X;
      end if;
   end Clamp;

   function Abs_Val (X : Float) return Float is
   begin
      if X < 0.0 then
         return -X;
      else
         return X;
      end if;
   end Abs_Val;

   function Scale (X : Float; C : Float) return Float is
   begin
      return X * C;
   end Scale;

   function Avg (A, B : Float) return Float is
   begin
      return (A + B) / 2.0;
   end Avg;

end Floating_Point;

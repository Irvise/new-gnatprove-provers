with FP_Horner; use FP_Horner;

procedure Main with SPARK_Mode is
   X : Float;
begin
   X := Horner (0.5);
   pragma Assert (X = 10.0);
end Main;

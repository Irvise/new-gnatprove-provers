package body Nonlinear with SPARK_Mode is

   function Sum_Squares (N : Small_N) return Natural is
      S : Natural := 0;
      I : Natural := 0;
   begin
      while I < N loop
         pragma Loop_Invariant (I <= N and then S >= I);
         pragma Loop_Invariant
           (S <= 1_000_000 - (N - I) * 10_000);
         pragma Loop_Variant (Increases => I);
         I := I + 1;
         S := S + I * I;
      end loop;
      return S;
   end Sum_Squares;

   function Square (X : Small_N) return Natural is
   begin
      return X * X;
   end Square;

   function Gcd (A, B : Bound_N) return Natural is
      X : Natural := A;
      Y : Natural := B;
   begin
      while Y /= 0 loop
         pragma Loop_Invariant (X > 0);
         pragma Loop_Variant (Decreases => Y);
         declare
            T : constant Natural := X mod Y;
         begin
            X := Y;
            Y := T;
         end;
      end loop;
      return X;
   end Gcd;

   function Steps_To_Zero (N : Bound_N) return Natural is
      R : Natural := N;
      C : Natural := 0;
   begin
      while R > 0 loop
         pragma Loop_Invariant (R + C = N);
         pragma Loop_Variant (Decreases => R);
         R := R - 1;
         C := C + 1;
      end loop;
      return C;
   end Steps_To_Zero;

end Nonlinear;

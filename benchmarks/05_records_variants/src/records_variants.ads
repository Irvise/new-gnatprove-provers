--  Records and discriminated (variant) records benchmark.

package Records_Variants with SPARK_Mode is

   subtype Dimension is Natural range 0 .. 1_000;
   subtype Index is Positive range 1 .. 100;

   type Kind is (Circle, Rect, Triangle);

   type Shape (K : Kind := Circle) is record
      case K is
         when Circle =>
            Radius : Dimension;
         when Rect =>
            Width, Height : Dimension;
         when Triangle =>
            Base, Altitude : Dimension;
      end case;
   end record;

   function Area (S : Shape) return Natural
     with
       Post =>
         (if S.K = Circle then Area'Result = S.Radius * S.Radius * 3
          elsif S.K = Rect then Area'Result = S.Width * S.Height
          else Area'Result = (S.Base * S.Altitude) / 2);

   procedure Set_Radius (S : in out Shape; R : Dimension)
     with
       Pre  => S.K = Circle,
       Post => S.K = Circle and then S.Radius = R;

   type Shape_Array is array (Index range <>) of Shape;

   function Total_Area (A : Shape_Array) return Natural
     with Post => Total_Area'Result >= 0;

   function Count_Kind (A : Shape_Array; K : Kind) return Natural
     with Post => Count_Kind'Result <= A'Length;

end Records_Variants;

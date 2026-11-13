--  SPARKlib formal-vector client benchmark.

with SPARK.Containers.Formal.Vectors;

package SPARKlib_Vectors with SPARK_Mode is

   subtype Index_T is Positive range 1 .. 20;

   package V is new SPARK.Containers.Formal.Vectors (Index_T, Integer);

   procedure Fill (Vec : in out V.Vector; N : Natural)
     with
       Pre  => N <= 10
               and then N <= Natural (Vec.Capacity)
               and then Natural (V.Length (Vec)) = 0,
       Post => Natural (V.Length (Vec)) = N;

end SPARKlib_Vectors;

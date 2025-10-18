(* OCaml module encapsulating mathematical functions *)
module MathFunctions = struct
  (* Basic arithmetic operations *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then 
      failwith "Division by zero"
    else 
      x /. y

  (* Power and root functions *)
  let power base exponent = base ** exponent
  let square x = x *. x
  let cube x = x *. x *. x
  let sqrt x = 
    if x < 0.0 then 
      failwith "Square root of negative number"
    else 
      Stdlib.sqrt x

  (* Trigonometric functions *)
  let sin x = Stdlib.sin x
  let cos x = Stdlib.cos x
  let tan x = Stdlib.tan x
  let asin x = Stdlib.asin x
  let acos x = Stdlib.acos x
  let atan x = Stdlib.atan x

  (* Exponential and logarithmic functions *)
  let exp x = Stdlib.exp x
  let log x = Stdlib.log x  (* Natural logarithm *)
  let log10 x = Stdlib.log10 x
  let abs x = Stdlib.abs_float x

  (* Constants *)
  let pi = Stdlib.pi
  let e = exp 1.0

  (* Additional utility functions *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y
  let round x = floor (x +. 0.5)
  let floor = Stdlib.floor
  let ceil = Stdlib.ceil
end

(* Example usage *)
let () =
  Printf.printf "Using MathFunctions module:\n";
  Printf.printf "Pi: %f\n" MathFunctions.pi;
  Printf.printf "E: %f\n" MathFunctions.e;
  Printf.printf "Square root of 16: %f\n" (MathFunctions.sqrt 16.0);
  Printf.printf "2^3: %f\n" (MathFunctions.power 2.0 3.0);
  Printf.printf "Sin of pi/2: %f\n" (MathFunctions.sin (MathFunctions.pi /. 2.0));
  Printf.printf "Natural log of e: %f\n" (MathFunctions.log MathFunctions.e)
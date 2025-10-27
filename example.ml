(* 示例文件，演示如何使用Math模块 *)
open Math

let () =
  print_endline "Math Module Examples:";
  print_endline (string_of_int (add 5 3));           (* 8 *)
  print_endline (string_of_int (subtract 10 4));     (* 6 *)
  print_endline (string_of_int (multiply 7 6));      (* 42 *)
  print_endline (string_of_int (divide 15 3));       (* 5 *)
  
  print_endline (string_of_int (power 2 8));         (* 256 *)
  print_endline (string_of_int (abs (-10)));         (* 10 *)
  print_endline (string_of_int (max 5 8));           (* 8 *)
  print_endline (string_of_int (min 5 8));           (* 5 *)
  print_endline (string_of_int (factorial 5));       (* 120 *)
  
  print_endline (string_of_float (sqrt 16.0));       (* 4.0 (approximately) *)
  print_endline (string_of_float (circle_area 5.0)); (* Area of circle with radius 5 *)
  print_endline (string_of_float (circle_circumference 5.0)); (* Circumference of circle with radius 5 *)
  
  print_endline (string_of_float (distance 0.0 0.0 3.0 4.0)); (* Distance between two points *)
  print_endline (string_of_float (triangle_area 3.0 4.0 5.0)) (* Area of triangle using Heron's formula *)
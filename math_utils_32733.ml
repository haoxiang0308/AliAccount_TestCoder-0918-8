(* OCaml模块：封装数学函数 *)
module MathFunctions = struct
  (* 计算平方 *)
  let square x = x *. x

  (* 计算立方 *)
  let cube x = x *. x *. x

  (* 计算绝对值 *)
  let abs x = if x < 0.0 then -.x else x

  (* 计算两个数的最大值 *)
  let max x y = if x > y then x else y

  (* 计算两个数的最小值 *)
  let min x y = if x < y then x else y

  (* 计算幂运算 *)
  let power base exp = base ** exp

  (* 计算平方根 *)
  let sqrt x = x ** 0.5

  (* 计算阶乘 - 整数版本 *)
  let factorial n =
    let rec aux acc i = if i <= 1 then acc else aux (acc * i) (i - 1) in
    aux 1 n

  (* 计算两点间距离 *)
  let distance x1 y1 x2 y2 = sqrt ((x2 -. x1) ** 2.0 +. (y2 -. y1) ** 2.0)

  (* 计算圆的面积 *)
  let circle_area radius = 3.141592653589793 *. (radius ** 2.0)

  (* 计算圆的周长 *)
  let circle_circumference radius = 2.0 *. 3.141592653589793 *. radius

  (* 将角度转换为弧度 *)
  let to_radians degrees = degrees *. (3.141592653589793 /. 180.0)

  (* 将弧度转换为角度 *)
  let to_degrees radians = radians *. (180.0 /. 3.141592653589793)
end

(* 使用示例 *)
let () =
  Printf.printf "Square of 5: %f\n" (MathFunctions.square 5.0);
  Printf.printf "Cube of 3: %f\n" (MathFunctions.cube 3.0);
  Printf.printf "Absolute value of -10: %f\n" (MathFunctions.abs (-10.0));
  Printf.printf "Max of 5 and 7: %f\n" (MathFunctions.max 5.0 7.0);
  Printf.printf "Min of 5 and 7: %f\n" (MathFunctions.min 5.0 7.0);
  Printf.printf "2 to the power of 8: %f\n" (MathFunctions.power 2.0 8.0);
  Printf.printf "Square root of 16: %f\n" (MathFunctions.sqrt 16.0);
  Printf.printf "Factorial of 5: %d\n" (MathFunctions.factorial 5);
  Printf.printf "Distance between (0,0) and (3,4): %f\n" (MathFunctions.distance 0.0 0.0 3.0 4.0);
  Printf.printf "Area of circle with radius 3: %f\n" (MathFunctions.circle_area 3.0);
  Printf.printf "Circumference of circle with radius 3: %f\n" (MathFunctions.circle_circumference 3.0);
  Printf.printf "90 degrees in radians: %f\n" (MathFunctions.to_radians 90.0);
  Printf.printf "Pi radians in degrees: %f\n" (MathFunctions.to_degrees 3.141592653589793)
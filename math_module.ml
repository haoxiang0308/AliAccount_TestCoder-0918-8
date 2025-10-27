(* 数学函数模块 *)
module Math = struct
  (* 基本运算函数 *)
  let add x y = x + y
  let subtract x y = x - y
  let multiply x y = x * y
  let divide x y = 
    if y = 0 then failwith "Division by zero"
    else x / y

  (* 幂运算 *)
  let power base exp =
    let rec pow acc n =
      if n = 0 then acc
      else pow (acc * base) (n - 1)
    in
    pow 1 exp

  (* 绝对值 *)
  let abs x = if x < 0 then -x else x

  (* 最大值和最小值 *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y

  (* 阶乘 *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    if n < 0 then failwith "Factorial of negative number"
    else fact 1 n

  (* 求平方根的近似值 *)
  let sqrt x =
    if x < 0.0 then failwith "Square root of negative number"
    else
      let rec improve guess =
        let new_guess = (guess +. x /. guess) /. 2.0 in
        if abs_float (new_guess -. guess) < 0.0001 then new_guess
        else improve new_guess
      in
      improve 1.0

  (* 求圆的面积 *)
  let circle_area radius = 3.14159 *. (radius *. radius)

  (* 求圆的周长 *)
  let circle_circumference radius = 2.0 *. 3.14159 *. radius

  (* 求两点之间的距离 *)
  let distance x1 y1 x2 y2 =
    sqrt ((x2 -. x1) ** 2.0 +. (y2 -. y1) ** 2.0)

  (* 求三角形面积（使用海伦公式） *)
  let triangle_area a b c =
    let s = (a +. b +. c) /. 2.0 in
    sqrt (s *. (s -. a) *. (s -. b) *. (s -. c))
end
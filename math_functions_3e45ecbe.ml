(* 数学函数模块 *)
module Math = struct
  (* 基本算术运算 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then failwith "Division by zero"
    else x /. y

  (* 幂运算 *)
  let power base exponent = base ** exponent
  
  (* 开方运算 *)
  let sqrt x = 
    if x < 0.0 then failwith "Square root of negative number"
    else sqrt x

  (* 绝对值 *)
  let abs x = if x >= 0.0 then x else -. x

  (* 最大值和最小值 *)
  let max x y = if x >= y then x else y
  let min x y = if x <= y then x else y

  (* 三角函数 *)
  let sin x = sin x
  let cos x = cos x
  let tan x = tan x
  let asin x = asin x
  let acos x = acos x
  let atan x = atan x
  let atan2 y x = atan2 y x

  (* 对数函数 *)
  let log x = log x  (* 自然对数 *)
  let log10 x = log10 x  (* 以10为底的对数 *)
  
  (* 指数函数 *)
  let exp x = exp x

  (* 取整函数 *)
  let floor x = floor x
  let ceil x = ceil x
  let round x = 
    if x >= 0.0 then floor (x +. 0.5)
    else ceil (x -. 0.5)

  (* 常量 *)
  let pi = 3.14159265358979323846
  let e = 2.71828182845904523536
end
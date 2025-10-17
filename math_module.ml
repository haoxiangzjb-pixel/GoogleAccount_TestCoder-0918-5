(* OCaml数学模块 - 封装常用数学函数 *)
module Math = struct
  (* 基础运算 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then failwith "Division by zero"
    else x /. y
  
  (* 幂运算 *)
  let power base exponent = base ** exponent
  let square x = x *. x
  let cube x = x *. x *. x
  
  (* 平方根 *)
  let sqrt x = 
    if x < 0.0 then failwith "Square root of negative number"
    else Stdlib.sqrt x
  
  (* 三角函数 *)
  let sin x = Stdlib.sin x
  let cos x = Stdlib.cos x
  let tan x = Stdlib.tan x
  let asin x = Stdlib.asin x
  let acos x = Stdlib.acos x
  let atan x = Stdlib.atan x
  let atan2 y x = Stdlib.atan2 y x
  
  (* 指数和对数 *)
  let exp x = Stdlib.exp x
  let log x = Stdlib.log x  (* 自然对数 *)
  let log10 x = Stdlib.log10 x  (* 以10为底的对数 *)
  
  (* 绝对值 *)
  let abs x = Stdlib.abs_float x
  
  (* 最大值和最小值 *)
  let max x y = Stdlib.max x y
  let min x y = Stdlib.min x y
  
  (* 取整函数 *)
  let floor x = Stdlib.floor x
  let ceil x = Stdlib.ceil x
  let round x = 
    if x >= 0.0 then Stdlib.floor (x +. 0.5)
    else Stdlib.ceil (x -. 0.5)
  
  (* 符号函数 *)
  let sign x = 
    if x > 0.0 then 1.0
    else if x < 0.0 then -1.0
    else 0.0
  
  (* 常数 *)
  let pi = Stdlib.pi
  let e = Stdlib.exp 1.0  (* 自然对数的底 *)
  
  (* 弧度与度数转换 *)
  let radians_to_degrees rad = rad *. 180.0 /. Stdlib.pi
  let degrees_to_radians deg = deg *. Stdlib.pi /. 180.0
  
  (* 阶乘函数 *)
  let factorial n =
    if n < 0 then failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n
  
  (* 模运算 *)
  let modulo x y = 
    if y = 0.0 then failwith "Modulo by zero"
    else x -. (y *. Stdlib.floor (x /. y))
  
  (* 距离计算 *)
  let distance_2d x1 y1 x2 y2 = 
    sqrt ((x2 -. x1) ** 2.0 +. (y2 -. y1) ** 2.0)
  
  (* 生成指定范围内的随机数 *)
  let random_range min_val max_val =
    min_val +. (Random.float (max_val -. min_val))
end
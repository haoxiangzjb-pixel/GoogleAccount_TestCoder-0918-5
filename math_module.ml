(* OCaml数学函数模块 *)
module Math = struct
  (* 基本算术运算 *)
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

  (* 模运算 *)
  let modulo x y = x mod y

  (* 判断是否为偶数 *)
  let is_even n = n mod 2 = 0

  (* 判断是否为奇数 *)
  let is_odd n = n mod 2 <> 0

  (* 平方 *)
  let square x = x * x

  (* 立方 *)
  let cube x = x * x * x
end

(* 一些实用函数 *)
let pi = 3.141592653589793238
let e = 2.718281828459045235

(* 三角函数 (使用浮点数) *)
let sin x = Stdlib.sin x
let cos x = Stdlib.cos x
let tan x = Stdlib.tan x

(* 对数函数 *)
let log x = Stdlib.log x
let log10 x = Stdlib.log10 x

(* 指数函数 *)
let exp x = Stdlib.exp x

(* 开方 *)
let sqrt x = Stdlib.sqrt x
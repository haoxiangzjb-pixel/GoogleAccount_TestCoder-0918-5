(* OCaml模块：封装数学函数 *)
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
      if n <= 0 then acc
      else pow (acc * base) (n - 1)
    in
    pow 1 exp

  (* 平方根 - 使用牛顿法 *)
  let sqrt x =
    if x < 0. then failwith "Square root of negative number"
    else
      let rec iter guess =
        let new_guess = (guess +. x /. guess) /. 2. in
        if abs_float (new_guess -. guess) < 1e-10 then new_guess
        else iter new_guess
      in
      iter 1.0

  (* 绝对值 *)
  let abs x = if x < 0 then -x else x
  let abs_float x = if x < 0. then -.x else x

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

  (* 判断是否为质数 *)
  let is_prime n =
    let rec check_divisor divisor =
      if divisor * divisor > n then true
      else if n mod divisor = 0 then false
      else check_divisor (divisor + 1)
    in
    if n <= 1 then false
    else if n = 2 then true
    else if n mod 2 = 0 then false
    else check_divisor 3

  (* 圆周率近似值 *)
  let pi = 3.141592653589793238

  (* 计算圆的面积 *)
  let circle_area radius = pi *. (radius *. radius)

  (* 计算圆的周长 *)
  let circle_circumference radius = 2.0 *. pi *. radius
end

(* 使用示例 *)
let () =
  print_endline "OCaml Math Module 示例：";
  print_int (Math.add 5 3); print_endline "";
  print_int (Math.factorial 5); print_endline "";
  print_float (Math.sqrt 16.0); print_endline "";
  print_endline (string_of_bool (Math.is_prime 17))
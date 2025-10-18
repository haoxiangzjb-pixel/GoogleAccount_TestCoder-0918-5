(* OCaml模块封装数学函数 *)
module Math = struct
  (* 基本运算函数 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then failwith "Division by zero"
    else x /. y
  
  (* 幂运算 *)
  let power base exponent = base ** exponent
  
  (* 平方根 *)
  let sqrt x = 
    if x < 0.0 then failwith "Square root of negative number"
    else sqrt x
  
  (* 绝对值 *)
  let abs x = if x >= 0.0 then x else -. x
  
  (* 最大值和最小值 *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y
  
  (* 三角函数 *)
  let sin x = sin x
  let cos x = cos x
  let tan x = tan x
  
  (* 对数函数 *)
  let log x = 
    if x <= 0.0 then failwith "Logarithm of non-positive number"
    else log x
  let log10 x = 
    if x <= 0.0 then failwith "Log10 of non-positive number"
    else log10 x
  
  (* 圆周率 *)
  let pi = 3.14159265358979323846
  
  (* 将角度从度转换为弧度 *)
  let deg_to_rad deg = deg *. pi /. 180.0
  
  (* 将角度从弧度转换为度 *)
  let rad_to_deg rad = rad *. 180.0 /. pi
  
  (* 阶乘函数 *)
  let factorial n =
    if n < 0 then failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n
end

(* 示例用法 *)
let () =
  Printf.printf "示例计算:\n";
  Printf.printf "2 + 3 = %f\n" (Math.add 2.0 3.0);
  Printf.printf "5 - 2 = %f\n" (Math.subtract 5.0 2.0);
  Printf.printf "4 * 6 = %f\n" (Math.multiply 4.0 6.0);
  Printf.printf "10 / 2 = %f\n" (Math.divide 10.0 2.0);
  Printf.printf "2^3 = %f\n" (Math.power 2.0 3.0);
  Printf.printf "sqrt(16) = %f\n" (Math.sqrt 16.0);
  Printf.printf "sin(pi/2) = %f\n" (Math.sin (Math.pi /. 2.0));
  Printf.printf "log(10) = %f\n" (Math.log 10.0);
  Printf.printf "90度 = %f 弧度\n" (Math.deg_to_rad 90.0);
  Printf.printf "5! = %d\n" (Math.factorial 5)
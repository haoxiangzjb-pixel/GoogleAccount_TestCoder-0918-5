(* 数学函数模块 *)
module MathOperations = struct
  (* 基本运算函数 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then 
      failwith "Division by zero"
    else 
      x /. y

  (* 幂运算 *)
  let power base exponent = base ** exponent

  (* 平方根 *)
  let sqrt x = 
    if x < 0.0 then 
      failwith "Square root of negative number"
    else 
      sqrt x

  (* 绝对值 *)
  let abs x = if x < 0.0 then -.x else x

  (* 最大值 *)
  let max x y = if x > y then x else y

  (* 最小值 *)
  let min x y = if x < y then x else y

  (* 阶乘 *)
  let factorial n =
    if n < 0 then
      failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n

  (* 求圆的面积 *)
  let circle_area radius = 
    let pi = 3.141592653589793238 in
    pi *. radius *. radius

  (* 求圆的周长 *)
  let circle_circumference radius =
    let pi = 3.141592653589793238 in
    2.0 *. pi *. radius

  (* 求两点间距离 *)
  let distance x1 y1 x2 y2 =
    sqrt (((x2 -. x1) ** 2.0) +. ((y2 -. y1) ** 2.0))

  (* 求平均值 *)
  let average lst =
    match lst with
    | [] -> 0.0
    | _ -> List.fold_left (+.) 0.0 lst /. float_of_int (List.length lst)

  (* 求中位数 *)
  let median lst =
    match lst with
    | [] -> 0.0
    | _ ->
      let sorted = List.sort compare lst in
      let len = List.length sorted in
      let mid = len / 2 in
      if len mod 2 = 0 then
        (List.nth sorted (mid - 1) +. List.nth sorted mid) /. 2.0
      else
        List.nth sorted mid
end

(* 使用示例 *)
let () =
  print_endline "MathOperations Module Examples:";
  print_endline (string_of_float (MathOperations.add 5.0 3.0));
  print_endline (string_of_float (MathOperations.multiply 4.0 6.0));
  print_endline (string_of_float (MathOperations.power 2.0 8.0));
  print_endline (string_of_float (MathOperations.sqrt 16.0));
  print_endline (string_of_int (MathOperations.factorial 5));
  print_endline (string_of_float (MathOperations.circle_area 5.0));
  print_endline (string_of_float (MathOperations.distance 0.0 0.0 3.0 4.0))
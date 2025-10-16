(* OCaml module encapsulating mathematical functions *)
module Math = struct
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
  let square x = x *. x
  let power x n = 
    if n < 0 then
      1.0 /. (power x (-n))
    else
      let rec pow acc i =
        if i = 0 then acc
        else pow (acc *. x) (i - 1)
      in pow 1.0 n
  
  let sqrt x = 
    if x < 0.0 then 
      failwith "Square root of negative number"
    else 
      sqrt x
  
  (* Trigonometric functions *)
  let pi = 3.14159265358979323846
  let sin = sin
  let cos = cos
  let tan = tan
  let asin = asin
  let acos = acos
  let atan = atan
  let atan2 y x = atan2 y x
  
  (* Exponential and logarithmic functions *)
  let exp = exp
  let log = log
  let log10 = log10
  let log_base base x = (log x) /. (log base)
  
  (* Absolute value and sign *)
  let abs = abs_float
  let sign x = 
    if x > 0.0 then 1.0
    else if x < 0.0 then -1.0
    else 0.0
  
  (* Minimum and maximum *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y
  
  (* Rounding functions *)
  let round x = floor (x +. 0.5)
  let ceil = ceil
  let floor = floor
  
  (* Constants *)
  let e = 2.71828182845904523536
end
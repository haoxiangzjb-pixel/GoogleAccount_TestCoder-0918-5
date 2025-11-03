(* OCaml module for mathematical functions *)
module Math = struct
  (* Basic arithmetic operations *)
  let add x y = x + y
  let subtract x y = x - y
  let multiply x y = x * y
  let divide x y = 
    if y = 0 then failwith "Division by zero"
    else x / y

  (* Power function *)
  let power base exp =
    let rec pow acc n =
      if n <= 0 then acc
      else pow (acc * base) (n - 1)
    in
    pow 1 exp

  (* Square root using Newton's method *)
  let sqrt x =
    if x < 0.0 then failwith "Square root of negative number"
    else
      let rec iter guess =
        let new_guess = (guess +. x /. guess) /. 2.0 in
        if abs_float (new_guess -. guess) < 1e-10 then new_guess
        else iter new_guess
      in
      iter 1.0

  (* Factorial *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    if n < 0 then failwith "Factorial of negative number"
    else fact 1 n

  (* Greatest Common Divisor *)
  let gcd a b =
    let rec gcd_aux a b =
      if b = 0 then a
      else gcd_aux b (a mod b)
    in
    gcd_aux (abs a) (abs b)

  (* Least Common Multiple *)
  let lcm a b =
    if a = 0 || b = 0 then 0
    else abs (a * b) / (gcd a b)

  (* Prime check *)
  let is_prime n =
    if n <= 1 then false
    else if n = 2 then true
    else if n mod 2 = 0 then false
    else
      let rec check_divisors i =
        if i * i > n then true
        else if n mod i = 0 then false
        else check_divisors (i + 2)
      in
      check_divisors 3
end
(* Recursive factorial function *)
let rec factorial n =
  if n <= 1 then 1
  else n * factorial (n - 1)

(* Main entry point *)
let () =
  let num = 5 in
  Printf.printf "Factorial of %d is %d\n" num (factorial num)

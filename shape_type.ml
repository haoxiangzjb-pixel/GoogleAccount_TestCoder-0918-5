(* Definición de un tipo algebraico en OCaml para representar formas *)
type shape =
  | Circle of float  (* círculo con radio *)
  | Square of float  (* cuadrado con lado *)
  | Rectangle of float * float  (* rectángulo con ancho y alto *)
  | Triangle of float * float * float  (* triángulo con tres lados *)
  | Pentagon of float  (* pentágono regular con lado *)

(* Ejemplos de uso *)
let circle_example = Circle 5.0
let square_example = Square 4.0
let rectangle_example = Rectangle (3.0, 6.0)
let triangle_example = Triangle (3.0, 4.0, 5.0)
let pentagon_example = Pentagon 2.0

(* Función para calcular el área de un círculo como ejemplo *)
let area = function
  | Circle r -> 3.14159 *. r *. r
  | Square s -> s *. s
  | Rectangle (w, h) -> w *. h
  | Triangle (a, b, c) ->
      (* Fórmula de Herón para calcular el área del triángulo *)
      let s = (a +. b +. c) /. 2.0 in
      sqrt (s *. (s -. a) *. (s -. b) *. (s -. c))
  | Pentagon s -> 1.25 *. s *. s /. (tan (3.14159 /. 5.0))
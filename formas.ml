(* Definición de un tipo algebraico para representar formas geométricas *)
type forma =
  | Circulo of float (* radio *)
  | Rectangulo of float * float (* ancho y alto *)
  | Triangulo of float * float * float (* tres lados *)
  | Cuadrado of float (* lado *)

(* Ejemplo de funciones que operan sobre el tipo forma *)
let area forma =
  match forma with
  | Circulo r -> 3.14159 *. r *. r
  | Rectangulo (w, h) -> w *. h
  | Triangulo (a, b, c) ->
      (* Fórmula de Herón para el área de un triángulo *)
      let s = (a +. b +. c) /. 2.0 in
      sqrt (s *. (s -. a) *. (s -. b) *. (s -. c))
  | Cuadrado l -> l *. l

let ejemplo () =
  let circ = Circulo 5.0 in
  let rect = Rectangulo (4.0, 6.0) in
  let tri = Triangulo (3.0, 4.0, 5.0) in
  let cuad = Cuadrado 4.0 in
  Printf.printf "Área del círculo: %f\n" (area circ);
  Printf.printf "Área del rectángulo: %f\n" (area rect);
  Printf.printf "Área del triángulo: %f\n" (area tri);
  Printf.printf "Área del cuadrado: %f\n" (area cuad)

(* Llamar a la función de ejemplo *)
let () = ejemplo ()
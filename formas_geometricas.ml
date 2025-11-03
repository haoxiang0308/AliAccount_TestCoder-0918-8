(* Tipo algebraico para representar formas geométricas *)
type forma = 
  | Circulo of float (* radio *)
  | Rectangulo of float * float (* ancho y alto *)
  | Triangulo of float * float * float (* tres lados *)
  | Cuadrado of float (* lado *)
  | Pentagono of float (* lado *)

(* Ejemplos de uso *)
let circulo_unitario = Circulo 1.0
let rectangulo_ejemplo = Rectangulo (3.0, 4.0)
let triangulo_ejemplo = Triangulo (3.0, 4.0, 5.0)
let cuadrado_ejemplo = Cuadrado 2.0
let pentagono_ejemplo = Pentagono 1.5
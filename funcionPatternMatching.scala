object PatternMatchingExample extends App {
  def clasificarDato(dato: Any): String = dato match {
    case i: Int if i < 0 => "Número entero negativo"
    case i: Int => "Número entero positivo o cero"
    case s: String if s.isEmpty => "Cadena vacía"
    case s: String => s"Cadena con valor: $s"
    case b: Boolean => if (b) "Valor booleano verdadero" else "Valor booleano falso"
    case _ => "Tipo de dato desconocido"
  }

  // Ejemplos de uso
  println(clasificarDato(-5))        // Número entero negativo
  println(clasificarDato(42))        // Número entero positivo o cero
  println(clasificarDato(""))        // Cadena vacía
  println(clasificarDato("Hola"))    // Cadena con valor: Hola
  println(clasificarDato(true))      // Valor booleano verdadero
  println(clasificarDato(3.14))      // Tipo de dato desconocido
}
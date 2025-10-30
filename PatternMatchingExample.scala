object PatternMatchingExample {
  
  // Function that uses pattern matching
  def matchExample(input: Any): String = {
    input match {
      case x: Int if x > 0 => s"Positive integer: $x"
      case x: Int if x < 0 => s"Negative integer: $x"
      case 0 => "Zero"
      case x: String if x.isEmpty => "Empty string"
      case x: String => s"Non-empty string: $x"
      case x: List[_] if x.isEmpty => "Empty list"
      case x: List[_] => s"List with ${x.length} elements"
      case (a, b) => s"Tuple with elements: $a and $b"
      case Some(value) => s"Some value: $value"
      case None => "None value"
      case _ => "Unknown type"
    }
  }
  
  def main(args: Array[String]): Unit = {
    println(matchExample(42))
    println(matchExample(-5))
    println(matchExample(0))
    println(matchExample("Hello"))
    println(matchExample(""))
    println(matchExample(List(1, 2, 3)))
    println(matchExample(List()))
    println(matchExample((10, 20)))
    println(matchExample(Some("test")))
    println(matchExample(None))
  }
}
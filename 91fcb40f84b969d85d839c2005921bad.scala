def sumList(numbers: List[Int]): Int = {
  numbers.foldLeft(0)(_ + _)
}

// Пример использования
val numbers = List(1, 2, 3, 4, 5)
val result = sumList(numbers)
println(s"Сумма чисел: $result")

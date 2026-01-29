import random
import strutils

proc printMultiplicationTable(n: int = 9) =
  ## Процедура для вывода таблицы умножения
  for i in 1..n:
    for j in 1..n:
      let result = i * j
      stdout.write align($result, 4)
      if j < n:
        stdout.write " "
    echo()

# Пример использования:
printMultiplicationTable(9)


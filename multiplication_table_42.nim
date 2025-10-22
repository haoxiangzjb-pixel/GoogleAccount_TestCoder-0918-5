# Процедура для вывода таблицы умножения
proc printMultiplicationTable(size: int) =
  # Выводим заголовок таблицы
  stdout.write("   |")
  for i in 1..size:
    stdout.write(" ")
    stdout.write($i)
    for j in 0..(3 - len($i)):
      stdout.write(" ")
  echo ""
  
  # Выводим разделитель
  stdout.write("---|")
  for i in 1..size:
    stdout.write("-")
    for j in 0..3:
      stdout.write("-")
  echo ""
  
  # Выводим строки таблицы
  for i in 1..size:
    stdout.write(($i) & "  |")
    for j in 1..size:
      let result = i * j
      stdout.write(" ")
      stdout.write(($result))
      for k in 0..(3 - len($result)):
        stdout.write(" ")
    echo ""

# Пример использования процедуры
printMultiplicationTable(10)
# Процедура для вывода таблицы умножения
proc printMultiplicationTable(size: int = 10) =
  # Выводим заголовок таблицы
  stdout.write("   ")
  for i in 1..size:
    stdout.write(i, "\t")
  echo()
  
  # Выводим разделитель
  stdout.write("   ")
  for i in 1..size:
    stdout.write("---\t")
  echo()
  
  # Выводим строки таблицы
  for i in 1..size:
    stdout.write(i, " | ")
    for j in 1..size:
      stdout.write(i * j, "\t")
    echo()

# Пример использования процедуры
printMultiplicationTable(10)
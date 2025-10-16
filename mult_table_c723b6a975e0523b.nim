proc printMultiplicationTable(size: int = 10) =
  ## Выводит таблицу умножения размером size x size
  # Печатаем заголовок
  stdout.write("   |")
  for i in 1..size:
    stdout.write(" ")
    stdout.write($i)
    if i < 10:
      stdout.write(" ")
  echo ""
  
  # Печатаем разделитель
  stdout.write("---|")
  for i in 1..size:
    stdout.write("--")
    if i < 10:
      stdout.write("-")
  echo ""
  
  # Печатаем строки таблицы
  for i in 1..size:
    stdout.write((if i < 10: " " else: "") & $i & " |")
    for j in 1..size:
      let result = i * j
      stdout.write(" ")
      stdout.write($result)
      if result < 10:
        stdout.write(" ")
    echo ""

# Пример использования
printMultiplicationTable(10)
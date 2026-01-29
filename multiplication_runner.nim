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

# Генерируем случайное имя файла
randomize()
let randomSuffix = rand(10000..99999)
let filename = "multiplication_table_" & $randomSuffix & ".nim"

# Создаем файл с процедурой
var f = open(filename, fmWrite)
f.writeLine("""import random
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
""")
f.close()

echo "Процедура сохранена в файл: ", filename
echo ""
echo "=== Вывод таблицы умножения ==="
printMultiplicationTable(9)

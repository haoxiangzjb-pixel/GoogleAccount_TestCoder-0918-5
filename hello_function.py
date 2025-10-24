import random
import string

def say_hello():
    print('Привет, мир!')

# Генерация случайного имени файла
random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.py'

# Сохранение функции в файл со случайным именем
with open(f'/workspace/{random_name}', 'w', encoding='utf-8') as f:
    f.write("def say_hello():\n    print('Привет, мир!')\n")

# Вызов функции для проверки
say_hello()

print(f'Функция сохранена в файл: {random_name}')
import random
import string

def generate_random_filename():
    """Генерирует случайное имя файла с расширением .py"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def hello_world():
    """Функция, которая выводит 'Привет, мир!'"""
    print('Привет, мир!')

# Генерация случайного имени файла
random_filename = generate_random_filename()
print(f"Функция сохранена в файл: {random_filename}")

# Сохранение функции в файл
with open(random_filename, 'w', encoding='utf-8') as file:
    file.write("def hello_world():\n    print('Привет, мир!')\n")

# Вызов функции для проверки
hello_world()
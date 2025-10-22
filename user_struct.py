import json
import random
import string

# Определяем класс User с полями имя и возраст
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создаем экземпляр класса User
user = User("Иван", 30)

# Генерируем случайное имя файла
random_filename = "user_data_" + ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + ".json"

# Сохраняем данные пользователя в файл
with open(random_filename, 'w', encoding='utf-8') as f:
    json.dump({"name": user.name, "age": user.age}, f, ensure_ascii=False, indent=4)

print(f"Структура пользователя сохранена в файл: {random_filename}")
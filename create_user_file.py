import json
import pickle
import random
import string

# Определяем структуру пользователя
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создаем экземпляр структуры User
user = User("Alice", 30)

# Генерируем случайное имя файла
random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.pkl'

# Сохраняем структуру в файл
with open(random_filename, 'wb') as f:
    pickle.dump(user, f)

print(f"Структура пользователя сохранена в файл: {random_filename}")
print(f"Имя: {user.name}, Возраст: {user.age}")

# Также создадим файл с информацией о структуре в формате JSON
json_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.json'
user_dict = {"name": user.name, "age": user.age}
with open(json_filename, 'w') as f:
    json.dump(user_dict, f)

print(f"JSON версия структуры пользователя сохранена в файл: {json_filename}")
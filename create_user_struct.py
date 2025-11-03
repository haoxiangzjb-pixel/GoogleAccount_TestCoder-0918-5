import json
import random
import string

# Определение структуры, аналогичной Rust-структуре
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создание экземпляра структуры
user = User("John Doe", 30)

# Генерация случайного имени файла
random_filename = "user_data_" + ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + ".json"

# Сохранение данных в файл
with open(random_filename, 'w') as f:
    json.dump({"name": user.name, "age": user.age}, f)

print(f"User data saved to file: {random_filename}")
print(f"User structure: name='{user.name}', age={user.age}")
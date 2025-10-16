import struct
import random
import string

# Определяем структуру точки (2 float32 значения)
point_data = struct.pack('ff', 3.14, 2.71)  # x=3.14, y=2.71

# Генерируем случайное имя файла
random_name = 'point_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.dat'

# Сохраняем данные в файл
with open(random_name, 'wb') as f:
    f.write(point_data)

print(f"Файл создан: {random_name}")
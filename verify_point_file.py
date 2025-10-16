import struct

# Читаем файл
with open('/workspace/point_3e3lehe6vi.dat', 'rb') as f:
    data = f.read()

# Распаковываем бинарные данные как два float32
x, y = struct.unpack('ff', data)

print(f"Точка: x={x}, y={y}")
print(f"Ожидаемые значения: x=3.14, y=2.71")
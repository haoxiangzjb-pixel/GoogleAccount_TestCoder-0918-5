import subprocess
import random
import string

# Получаем список процессов с помощью команды ps
result = subprocess.run(['ps', 'aux'], capture_output=True, text=True)
processes = result.stdout

# Генерируем случайное имя файла
random_name = 'processes_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.txt'

# Сохраняем список процессов в файл
with open(random_name, 'w') as f:
    f.write(processes)

print(f'Список процессов сохранен в файл: {random_name}')
# Скрипт PowerShell для получения списка процессов и сохранения в файл со случайным именем

# Генерация случайного имени файла
$randomName = -join ((65..90) + (97..122) | Get-Random -Count 8 | ForEach-Object {[char]$_})
$fileName = "processes_$randomName.txt"

# Получение списка процессов и сохранение в файл
Get-Process | Select-Object Name, Id, CPU, WorkingSet, StartTime | Out-File -FilePath $fileName -Encoding UTF8

# Вывод имени созданного файла
Write-Host "Список процессов сохранен в файл: $fileName"

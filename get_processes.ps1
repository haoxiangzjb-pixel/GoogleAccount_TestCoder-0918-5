# PowerShell скрипт для получения списка процессов и сохранения в файл со случайным именем

# Генерация случайного имени файла
$randomFileName = "processes_" + (Get-Random -Maximum 10000) + ".txt"
$outputPath = Join-Path $PSScriptRoot $randomFileName

# Получение списка процессов и сохранение в файл
Get-Process | Out-File -FilePath $outputPath -Encoding UTF8

Write-Host "Список процессов сохранен в файл: $outputPath"
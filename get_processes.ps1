# Получаем список процессов и сохраняем в файл со случайным именем
$processes = Get-Process
$randomFileName = "processes_" + (Get-Random -Maximum 10000) + ".txt"
$processes | Out-File -FilePath $randomFileName
Write-Output "Список процессов сохранен в файл: $randomFileName"
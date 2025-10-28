# Получить список процессов и сохранить в файл со случайным именем
$processes = Get-Process
$randomFileName = "processes_$(Get-Random).csv"
$processes | Export-Csv -Path $randomFileName -NoTypeInformation
Write-Host "Список процессов сохранен в файл: $randomFileName"
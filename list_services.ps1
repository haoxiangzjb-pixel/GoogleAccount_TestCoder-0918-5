# PowerShell script to list running services and save to a file with random name
$services = Get-Service | Where-Object {$_.Status -eq "Running"}
$randomName = [System.IO.Path]::GetRandomFileName() -replace '\..*'
$filename = "${randomName}.txt"
$services | Out-File -FilePath $filename
Write-Host "Running services saved to: $filename"
# PowerShell script to get list of processes and save to a file with random name

# Generate a random filename
$randomName = [System.IO.Path]::GetRandomFileName()
$fileName = "$randomName.csv"

# Get the list of processes and export to CSV file
Get-Process | Export-Csv -Path $fileName -NoTypeInformation

Write-Output "Process list saved to $fileName"
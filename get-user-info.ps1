# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$currentUserInfo = Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, CsUserName, CsDomain
$userDetails = "Current User Info:`n"
$userDetails += "Username: $($env:USERNAME)`n"
$userDetails += "User Domain: $($env:USERDOMAIN)`n"
$userDetails += "Computer Name: $($env:COMPUTERNAME)`n"
$userDetails += "User Profile Path: $($env:USERPROFILE)`n"
$userDetails += "Current Date/Time: $(Get-Date)`n"

# Generate a random filename
$randomFileName = "UserInfo_" + (Get-Random -Maximum 10000) + ".ps1"

# Save the user information to the randomly named file
$userDetails | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "Current user information has been saved to: $randomFileName"
Write-Host $userDetails
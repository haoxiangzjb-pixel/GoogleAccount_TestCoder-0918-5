# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$currentUserInfo = Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, CurrentTimeZone, NumberOfLogicalProcessors
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent().Name
$currentUserDetails = @{
    "Username" = $currentUser
    "UserPrincipalName" = (Get-WmiObject -Class Win32_ComputerSystem).UserName
    "ComputerName" = $env:COMPUTERNAME
    "UserDomain" = $env:USERDOMAIN
}

# Combine the information
$userInfo = @{
    "SystemInfo" = $currentUserInfo
    "UserInfo" = $currentUserDetails
}

# Convert to string for saving
$userInfoString = $userInfo | Out-String

# Generate a random filename
$randomFileName = "UserInfo_" + (Get-Date -Format "yyyyMMdd_HHmmss") + "_" + (Get-Random -Maximum 10000) + ".ps1"

# Save to the randomly named file
$userInfoString | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Output "Current user information saved to: $randomFileName"
Write-Output $userInfoString
# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$currentUserInfo = @{
    "UserName" = $env:USERNAME
    "UserDomain" = $env:USERDOMAIN
    "ComputerName" = $env:COMPUTERNAME
    "UserProfile" = $env:USERPROFILE
    "FullName" = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME'").FullName
    "SID" = (New-Object System.Security.Principal.NTAccount($env:USERNAME)).Translate([System.Security.Principal.SecurityIdentifier]).Value
    "LogonServer" = $env:LOGONSERVER
    "AllUsersProfile" = $env:ALLUSERSPROFILE
}

# Display user information
Write-Host "Current User Information:" -ForegroundColor Green
foreach ($key in $currentUserInfo.Keys) {
    Write-Host "$key : $($currentUserInfo[$key])"
}

# Generate a random filename
$randomFileName = "user_info_" + (Get-Random -Maximum 1000000) + ".ps1"

# Create content for the new PowerShell script
$newScriptContent = @"
# PowerShell script generated on $(Get-Date)
# Contains user information for $($currentUserInfo.UserName)

`$userInfo = @{
    "UserName" = "$($currentUserInfo.UserName)"
    "UserDomain" = "$($currentUserInfo.UserDomain)"
    "ComputerName" = "$($currentUserInfo.ComputerName)"
    "UserProfile" = "$($currentUserInfo.UserProfile)"
    "FullName" = "$($currentUserInfo.FullName)"
    "SID" = "$($currentUserInfo.SID)"
    "LogonServer" = "$($currentUserInfo.LogonServer)"
    "AllUsersProfile" = "$($currentUserInfo.AllUsersProfile)"
}

# Display user information
Write-Host "Stored User Information:" -ForegroundColor Green
foreach (`$key in `$userInfo.Keys) {
    Write-Host "`$key : `$(`$userInfo[`$key])"
}

# You can use `$userInfo variable in other scripts
"@

# Save the content to the randomly named file
$newScriptContent | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "User information has been saved to: $randomFileName" -ForegroundColor Yellow
Write-Host "File location: $(Get-Location)/$randomFileName" -ForegroundColor Yellow
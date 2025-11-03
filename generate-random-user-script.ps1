# Generate a random filename for the PowerShell script
$randomName = "user-info-" + (Get-Random -Maximum 10000).ToString() + ".ps1"
Write-Host "Generating user info script with random name: $randomName"

# PowerShell script content to get current user information
$userScriptContent = @'
# PowerShell script to get current user information
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$userInfo = @{
    Name = $currentUser.Name
    UserPrincipalName = $currentUser.UserPrincipalName
    AuthenticationType = $currentUser.AuthenticationType
    IsAuthenticated = $currentUser.IsAuthenticated
    Groups = $currentUser.Groups | ForEach-Object { $_.Value }
}

Write-Host "Current User Information:"
Write-Host "--------------------------"
Write-Host "Name: $($userInfo.Name)"
Write-Host "User Principal Name: $($userInfo.UserPrincipalName)"
Write-Host "Authentication Type: $($userInfo.AuthenticationType)"
Write-Host "Is Authenticated: $($userInfo.IsAuthenticated)"

# Output the user's group memberships
Write-Host "Groups:"
$userInfo.Groups | ForEach-Object { Write-Host "  - $_" }

# Return the user info as an object
return $userInfo
'@

# Save the script to the randomly named file
$userScriptContent | Out-File -FilePath $randomName -Encoding UTF8

Write-Host "User information script saved to: $randomName"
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

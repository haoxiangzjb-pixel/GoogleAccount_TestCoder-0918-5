# PowerShell script to get current user information
Write-Host "Getting current user information..."

# Get the current user
$current_user = $env:USERNAME
$user_domain = $env:USERDOMAIN
$user_sid = (Get-WmiObject -Class Win32_ComputerSystem).UserName
$user_details = Get-LocalUser -Name $current_user -ErrorAction SilentlyContinue

Write-Host "Username: $current_user"
Write-Host "Domain: $user_domain"
Write-Host "SID: $((New-Object System.Security.Principal.NTAccount($current_user)).Translate([System.Security.Principal.SecurityIdentifier]).Value)"

# For more detailed information
if ($user_details) {
    Write-Host "Full Name: $($user_details.FullName)"
    Write-Host "Description: $($user_details.Description)"
    Write-Host "Enabled: $($user_details.Enabled)"
    Write-Host "Password Last Set: $($user_details.PasswordLastSet)"
    Write-Host "Last Logon: $($user_details.LastLogon)"
}

# Alternative method using .NET
Write-Host "`nAlternative method using .NET:"
$current_identity = [System.Security.Principal.WindowsIdentity]::GetCurrent()
Write-Host "User Principal Name: $($current_identity.Name)"
Write-Host "Authentication Type: $($current_identity.AuthenticationType)"
Write-Host "Is Authenticated: $($current_identity.IsAuthenticated)"
Write-Host "User Groups:"
foreach ($group in $current_identity.Groups) {
    try {
        Write-Host "  - $($group.Translate([System.Security.Principal.NTAccount]).Value)"
    } catch {
        Write-Host "  - $($group.Value) (Could not translate)"
    }
}
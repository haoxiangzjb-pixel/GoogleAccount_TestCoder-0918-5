# 获取当前用户信息的PowerShell脚本

# 获取当前用户信息
$currentUserInfo = @{
    "UserName" = $env:USERNAME
    "UserDomain" = $env:USERDOMAIN
    "ComputerName" = $env:COMPUTERNAME
    "UserProfile" = $env:USERPROFILE
    "FullName" = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME'").FullName
    "SID" = (New-Object System.Security.Principal.NTAccount($env:USERNAME)).Translate([System.Security.Principal.SecurityIdentifier]).Value
}

# 输出用户信息
Write-Host "Current User Information:"
Write-Host "Username: $($currentUserInfo.UserName)"
Write-Host "User Domain: $($currentUserInfo.UserDomain)"
Write-Host "Computer Name: $($currentUserInfo.ComputerName)"
Write-Host "User Profile Path: $($currentUserInfo.UserProfile)"
Write-Host "Full Name: $($currentUserInfo.FullName)"
Write-Host "SID: $($currentUserInfo.SID)"

# 生成随机文件名
$randomFileName = "user_info_" + (Get-Random -Maximum 10000) + ".ps1"

# 将用户信息保存到新文件中
$content = @"
# Current User Information
`$userInfo = @{
    "UserName" = "$($currentUserInfo.UserName)"
    "UserDomain" = "$($currentUserInfo.UserDomain)"
    "ComputerName" = "$($currentUserInfo.ComputerName)"
    "UserProfile" = "$($currentUserInfo.UserProfile)"
    "FullName" = "$($currentUserInfo.FullName)"
    "SID" = "$($currentUserInfo.SID)"
}

# Output the user information
foreach (`$key in `$userInfo.Keys) {
    Write-Output "`$key : `$(`$userInfo[`$key])"
}
"@

# 保存到随机命名的.ps1文件
$content | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "User information has been saved to: $randomFileName"
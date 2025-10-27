# PowerShell脚本：获取当前用户信息并保存到随机命名的.ps1文件中

# 获取当前用户信息
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserPrincipalName = try { [System.Security.Principal.WindowsIdentity]::GetCurrent().Name } catch { "N/A" }
    HomeDirectory = $env:HOMEDRIVE + $env:HOMEPATH
    UserProfile = $env:USERPROFILE
    AllUsersProfile = $env:ALLUSERSPROFILE
    TimeStamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
}

# 显示当前用户信息
Write-Host "当前用户信息：" -ForegroundColor Green
foreach ($key in $currentUserInfo.Keys) {
    Write-Host "$key : $($currentUserInfo[$key])"
}

# 生成随机文件名
$randomFileName = "UserInfo_" + (Get-Random -Maximum 99999) + ".ps1"

# 创建包含用户信息的PowerShell脚本内容
$scriptContent = @"
# 生成于 $(Get-Date -Format "yyyy-MM-dd HH:mm:ss")
# 用户信息脚本

`$userInfo = @{
    UserName = "$($currentUserInfo.UserName)"
    UserDomain = "$($currentUserInfo.UserDomain)"
    ComputerName = "$($currentUserInfo.ComputerName)"
    UserPrincipalName = "$($currentUserInfo.UserPrincipalName)"
    HomeDirectory = "$($currentUserInfo.HomeDirectory)"
    UserProfile = "$($currentUserInfo.UserProfile)"
    AllUsersProfile = "$($currentUserInfo.AllUsersProfile)"
    TimeStamp = "$($currentUserInfo.TimeStamp)"
}

# 输出用户信息
Write-Host "保存的用户信息：" -ForegroundColor Green
foreach (`$key in `$userInfo.Keys) {
    Write-Host "`$key : `$userInfo[`$key]"
}
"@

# 保存到随机命名的.ps1文件
$scriptContent | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "用户信息已保存到文件: $randomFileName" -ForegroundColor Yellow